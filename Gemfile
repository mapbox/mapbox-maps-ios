source "https://rubygems.org"
# Requires `force_legacy_encryption` flag support
gem "fastlane", "~> 2.242" # Xcode 27.2 altool upload fix (fastlane/fastlane#30586)
gem 'faraday', '~> 2.14', '>= 2.14.3' # Fix https://nvd.nist.gov/vuln/detail/CVE-2026-54297
gem 'excon', '>= 1.13.0' # Security fixes after 1.5.0 (header redaction on redirects, request injection checks)
gem 'json', '>= 2.19.2' # Fix https://nvd.nist.gov/vuln/detail/CVE-2026-33210
gem "addressable", ">= 2.9.0" # Fix https://nvd.nist.gov/vuln/detail/CVE-2026-35611

plugins_path = File.join(File.dirname(__FILE__), '.fastlane', 'Pluginfile')
eval_gemfile(plugins_path) if File.exist?(plugins_path)
