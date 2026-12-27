import SwiftUI

enum DistanceUnits: String, CaseIterable, Identifiable {
    case imperial = "Imperial"
    case metric = "Metric"
    var id: String { rawValue }
    var description: String { self == .imperial ? "Feet and miles" : "Meters and kilometers" }
}

enum AppAppearance: String, CaseIterable, Identifiable {
    case system = "System"
    case light = "Light"
    case dark = "Dark"
    var id: String { rawValue }
    var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }
}

enum AppTab: Hashable {
    case home, explore, map, favorites, settings
}
