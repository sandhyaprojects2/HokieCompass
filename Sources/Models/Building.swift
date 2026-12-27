import Foundation
import CoreLocation

/// The only filter categories that appear in the UI.
enum BuildingCategory: String, CaseIterable, Hashable, Identifiable {
    case academic = "Academic"
    case residential = "Residential"
    case dining = "Dining"
    case athletics = "Athletics"
    case landmark = "Landmark"
    case administration = "Administration"
    case studentLife = "Student Life"
    case recreation = "Recreation"
    case arts = "Arts"
    case library = "Library"
    case hotelConference = "Hotel & Conference"

    var id: String { rawValue }
}

struct Building: Identifiable, Hashable {
    let id: String
    let name: String

    /// Gray subtitle under the name in every row.
    let descriptor: String

    /// Filter membership. Never shown directly.
    let categories: Set<BuildingCategory>

    let latitude: Double
    let longitude: Double
    let imageName: String

    /// true  = coordinate came from Virginia Tech's official building feed
    ///         (vt.edu/about/locations/buildings).
    /// false = still an estimate; the detail screen shows a warning badge.
    let coordinatesVerified: Bool

    /// Kept so BuildingDetailView keeps compiling unchanged — it reads
    /// `building.category` for the subtitle under the header photo.
    var category: String { descriptor }

    var symbolName: String {
        if categories.contains(.dining) { return "fork.knife" }
        if categories.contains(.residential) { return "bed.double.fill" }
        if categories.contains(.library) { return "books.vertical.fill" }
        if categories.contains(.arts) { return "theatermasks.fill" }
        if categories.contains(.recreation) { return "figure.run" }
        if categories.contains(.athletics) { return "sportscourt.fill" }
        if categories.contains(.landmark) { return "mappin.and.ellipse" }
        if categories.contains(.hotelConference) { return "building.2.fill" }
        if categories.contains(.studentLife) { return "person.2.fill" }
        if categories.contains(.administration) { return "building.columns.fill" }
        return "graduationcap.fill"
    }

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

    var location: CLLocation {
        CLLocation(latitude: latitude, longitude: longitude)
    }

    func belongs(to category: BuildingCategory) -> Bool {
        categories.contains(category)
    }

    /// Everything search should match: the name, the visible descriptor, and
    /// the filter category names. Typing "residential" or "student life" both
    /// work now; previously neither did.
    var searchableText: String {
        ([name, descriptor] + categories.map(\.rawValue)).joined(separator: " ")
    }
}
