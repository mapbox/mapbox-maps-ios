#!/usr/bin/env bash

set -euo pipefail

#
# Usage:
#   ./scripts/release/create-github-binary-release.sh <version-without-v-prefix> <github-writer-token>
#

VERSION=$1
GITHUB_WRITER_TOKEN=$2

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
UTILS_PATH="$SCRIPT_DIR/../utils.sh"

# shellcheck source=../utils.sh
source "$UTILS_PATH"

# Prints "draft" or "published" for each release with the tag, nothing if none.
release_states() {
    GITHUB_TOKEN=$GITHUB_WRITER_TOKEN gh api "repos/$1/releases?per_page=100" --paginate \
        --jq ".[] | select(.tag_name == \"$VERSION\") | if .draft then \"draft\" else \"published\" end" || {
        error "Failed to list releases in $1"
        exit 1
    }
}

main() {
    if [[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+- ]]; then
        PRERELEASE_FLAG="--prerelease"
    else
        PRERELEASE_FLAG=""
    fi

    BINARY_STATES=$(release_states mapbox/mapbox-maps-ios-binary)
    if grep -qx draft <<< "$BINARY_STATES"; then
        error "Release $VERSION in mapbox/mapbox-maps-ios-binary is a draft, but this script publishes it. Publish or delete it and rerun."
        exit 1
    elif [[ -n "$BINARY_STATES" ]]; then
        warning "Release $VERSION is already published in mapbox/mapbox-maps-ios-binary, skipping"
    else
        BINARY_RELEASE_URL=$(GITHUB_TOKEN=$GITHUB_WRITER_TOKEN \
            gh release create "$VERSION" --repo mapbox/mapbox-maps-ios-binary \
                --verify-tag \
                $PRERELEASE_FLAG \
                --title "v$VERSION" \
                --notes "📖 For release notes and changelog, see: [mapbox-maps-ios v$VERSION](https://github.com/mapbox/mapbox-maps-ios/releases/tag/$VERSION)")

        info "Binary Release: $BINARY_RELEASE_URL"
    fi
}

main
