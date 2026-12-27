import SwiftUI

final class AppNavigation: ObservableObject {
    @Published var tab: AppTab = .home
    @Published var mapDestinationID: String?
    @Published var mapRequestNumber = 0
    @Published private(set) var recentIDs: [String]
    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        recentIDs = defaults.stringArray(forKey: "recentDestinationIDs") ?? []
    }

    var recentBuildings: [Building] {
        recentIDs.compactMap { BuildingData.building(withID: $0) }
    }

    func recordVisit(_ building: Building) {
        recentIDs.removeAll { $0 == building.id }
        recentIDs.insert(building.id, at: 0)
        recentIDs = Array(recentIDs.prefix(8))
        defaults.set(recentIDs, forKey: "recentDestinationIDs")
    }

    func showOnMap(_ building: Building) {
        mapDestinationID = building.id
        mapRequestNumber += 1
        tab = .map
    }

    func clearHistory() {
        recentIDs = []
        defaults.removeObject(forKey: "recentDestinationIDs")
    }
}
