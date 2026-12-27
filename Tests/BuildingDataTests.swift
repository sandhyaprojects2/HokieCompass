import Foundation
import XCTest
import UIKit
@testable import HokieCompass

final class BuildingDataTests: XCTestCase {
    func testUniqueIDsAndCampusBounds() {
        let all = BuildingData.all
        XCTAssertEqual(Set(all.map(\.id)).count, all.count)
        XCTAssertGreaterThanOrEqual(all.count, 80)
        for building in all {
            XCTAssertTrue((37.20...37.25).contains(building.latitude), building.name)
            XCTAssertTrue((-80.45 ... -80.40).contains(building.longitude), building.name)
        }
    }

    func testAliasesAndMultipleTerms() {
        XCTAssertTrue(BuildingData.search("NCB").contains { $0.id == "new-classroom" })
        XCTAssertTrue(BuildingData.search("Moss Arts Center").contains { $0.id == "moss" })
        XCTAssertTrue(BuildingData.search("  newman library ").contains { $0.id == "newman" })
        XCTAssertTrue(BuildingData.search("CID").contains { $0.id == "cid-residence" })
        XCTAssertTrue(BuildingData.search("zzzz-no-campus-destination").isEmpty)
    }

    func testExpandedCategoriesAndApproximateDestinations() throws {
        XCTAssertTrue(try XCTUnwrap(BuildingData.building(withID: "newman")).belongs(to: .library))
        XCTAssertTrue(try XCTUnwrap(BuildingData.building(withID: "hahn-garden")).belongs(to: .recreation))
        XCTAssertFalse(try XCTUnwrap(BuildingData.building(withID: "cid-residence")).coordinatesVerified)
    }

    func testEveryDestinationHasABundledPhoto() throws {
        let buildings = BuildingData.all
        XCTAssertEqual(buildings.count, 88)
        XCTAssertEqual(Set(CampusPhotos.entries.keys), Set(buildings.map(\.imageName)))
        for building in buildings {
            let photo = try XCTUnwrap(CampusPhotos.entries[building.imageName], building.name)
            XCTAssertEqual(photo.sourceURL.scheme, "https", building.name)
            XCTAssertNotNil(UIImage(named: building.imageName, in: .main, compatibleWith: nil), building.name)
        }
    }

    func testFavoritesPersistenceInIsolatedDefaults() throws {
        let suite = "HokieCompassTests." + UUID().uuidString
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let building = try XCTUnwrap(BuildingData.building(withID: "burruss"))
        let store = FavoritesManager(defaults: defaults)
        store.toggle(building)
        XCTAssertTrue(FavoritesManager(defaults: defaults).isFavorite(building))
        store.toggle(building)
        XCTAssertFalse(FavoritesManager(defaults: defaults).isFavorite(building))
    }
}
