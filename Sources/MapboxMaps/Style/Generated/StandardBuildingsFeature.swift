// This file is generated.

/// Featureset describing the buildings.
///
/// Use ``FeaturesetDescriptor/standardBuildings`` descriptor to handle interactions on Buildings features:
///
/// ```swift
/// mapboxMap.addInteraction(TapInteraction(.standardBuildings) { feature, ctx in
///     // Handle the tapped feature here
/// })
/// ```
public final class StandardBuildingsFeature: FeaturesetFeatureType {
    /// The state that can be set for the feature.
    ///
    /// Each feature of this class can receive the following states: `highlight`, `select`.
    /// Use ``FeatureState`` (SwiftUI) or ``MapboxMap/setFeatureState(_:state:callback:)`` (UIKit) to set the states:
    ///
    /// ```swift
    /// // SwiftUI
    /// Map {
    ///     FeatureState(aBuildingsFeature, state: .init(highlight: true))
    /// }
    ///
    /// // UIKit:
    /// mapboxMap.setFeatureState(aBuildingsFeature, state: .init(highlight: true))
    /// ```
    ///
    /// To configure appearance of the states use the following configuration options: `colorBuildingHighlight`, `colorBuildingSelect`.
    /// For more information see ``MapStyle/standard(theme:lightPreset:font:showPointOfInterestLabels:showTransitLabels:showPlaceLabels:showRoadLabels:showPedestrianRoads:show3dObjects:backgroundPointOfInterestLabels:color3dLandmarkRoofs:color3dLandmarkWalls:color3dLandmarkWindows:colorAdminBoundaries:colorBuildingHighlight:colorBuildings:colorBuildingSelect:colorCommercial:colorEducation:colorGreenspace:colorHdRoads:colorIndoorLabelHighlight:colorIndoorLabelSelect:colorIndustrial:colorLand:colorMedical:colorMix3dLandmarks:colorMode3dLandmarks:colorModePointOfInterestLabels:colorMotorways:colorPlaceLabelHighlight:colorPlaceLabels:colorPlaceLabelSelect:colorPointOfInterestLabels:colorRoadLabels:colorRoads:colorTrunks:colorWater:densityArtsPointOfInterestLabels:densityAutomotivePointOfInterestLabels:densityEducationPointOfInterestLabels:densityFoodPointOfInterestLabels:densityLodgingPointOfInterestLabels:densityMedicalPointOfInterestLabels:densityModePointOfInterestLabels:densityOtherPointOfInterestLabels:densityParkPointOfInterestLabels:densityPointOfInterestLabels:densityServicePointOfInterestLabels:densityShopPointOfInterestLabels:densitySportPointOfInterestLabels:fuelingStationModePointOfInterestLabels:roadsBrightness:show3dBuildings:show3dFacades:show3dLandmarks:show3dTrees:showAdminBoundaries:showHdRoads:showIndoor:showIndoorLabels:showLandmarkIconLabels:showLandmarkIcons:themeData:)``.
    public struct State: Codable, Equatable {
        /// When `true`, the building is highlighted. Use this state to create a temporary effect (e.g. hover).
        public var highlight: Bool?

        /// When `true`, the building is selected. Use this state to create a permanent effect. Note: the `select` state has a higher priority than `highlight`.
        public var select: Bool?

        /// Creates the state.
        ///
        /// - Parameters:
        ///   - highlight: When `true`, the building is highlighted. Use this state to create a temporary effect (e.g. hover).
        ///   - select: When `true`, the building is selected. Use this state to create a permanent effect. Note: the `select` state has a higher priority than `highlight`.
        public init(highlight: Bool? = nil, select: Bool? = nil) {
            self.highlight = highlight
            self.select = select
        }
    }

    public struct StateKey: CustomStringConvertible {
        public let description: String

        /// When `true`, the building is highlighted. Use this state to create a temporary effect (e.g. hover).
        public static let highlight: StateKey = .init(description: "highlight")

        /// When `true`, the building is selected. Use this state to create a permanent effect. Note: the `select` state has a higher priority than `highlight`.
        public static let select: StateKey = .init(description: "select")
    }

    /// A high-level building group like building-2d, building-3d, etc.
    public var group: String? { impl.properties["group"]??.string }

    /// The height in meters of a building or building part (rounded to the nearest integer). 
    public var height: Double? { impl.properties["height"]??.number }

    /// The height in meters from the ground to the bottom of a building part, for cases where the bottom of the part is not on the ground.
    public var minHeight: Double? { impl.properties["min_height"]??.number }

    private let impl: FeaturesetFeature

    /// An identifier of the feature.
    ///
    /// The identifier can be `nil` if the underlying source doesn't have identifiers for features.
    /// In this case it's impossible to set a feature state for an individual feature.
    public var id: FeaturesetFeatureId? { impl.id }

    /// A featureset descriptor denoting a featureset this feature belongs to.
    public var featureset: FeaturesetDescriptor<StandardBuildingsFeature> { impl.featureset.converted() }

    /// A feature state.
    ///
    /// This is a **snapshot** of the state that the feature had when it was interacted with.
    /// To update and read the original state, use ``MapboxMap/setFeatureState(_:state:callback:)`` and ``MapboxMap/getFeatureState(_:callback:)``.
    private(set) public lazy var state: State = { impl.typedState(default: State()) }()

    /// A feature geometry.
    public var geometry: Geometry { impl.geometry }

    /// Feature properties in JSON format.
    public var properties: JSONObject { impl.properties }

    /// Converts a generic feature to the typed one.
    ///
    /// - Parameters:
    ///    - other: A generic feature.
    public init?(from other: FeaturesetFeature) {
        self.impl = other
    }
}

extension FeaturesetDescriptor where FeatureType == StandardBuildingsFeature {
    /// Featureset describing the buildings.
    public static var standardBuildings: FeaturesetDescriptor {
       FeaturesetDescriptor<FeaturesetFeature>.featureset("buildings").converted()
    }

    /// Featureset describing the buildings.
    ///
    /// Use this function if you import the style instead of loading it directly. See ``StyleImport`` for more information.
    ///
    ///
    /// - Parameters:
    ///   - importId: The import identifier of the imported style that defines the featureset.
    public static func standardBuildings(importId: String) -> FeaturesetDescriptor {
        FeaturesetDescriptor<FeaturesetFeature>.featureset("buildings", importId: importId).converted()
    }
}
