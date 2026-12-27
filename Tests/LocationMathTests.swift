import XCTest
import CoreLocation
@testable import HokieCompass

final class LocationMathTests: XCTestCase {
    func testAngleNormalizationAndShortestTurn() {
        XCTAssertEqual(LocationMath.normalizedDegrees(-20), 340, accuracy: 0.00001)
        XCTAssertEqual(LocationMath.normalizedDegrees(720), 0, accuracy: 0.00001)
        XCTAssertEqual(LocationMath.signedDelta(350), -10, accuracy: 0.00001)
        XCTAssertEqual(LocationMath.signedDelta(1 - 359), 2, accuracy: 0.00001)
        XCTAssertEqual(LocationMath.arrowRotation(bearing: 10, heading: 350), 20, accuracy: 0.00001)
    }

    func testCardinalBearings() {
        let origin = CLLocationCoordinate2D(latitude: 0, longitude: 0)
        XCTAssertEqual(LocationMath.bearing(from: origin, to: .init(latitude: 1, longitude: 0)), 0, accuracy: 0.001)
        XCTAssertEqual(LocationMath.bearing(from: origin, to: .init(latitude: 0, longitude: 1)), 90, accuracy: 0.001)
        XCTAssertEqual(LocationMath.bearing(from: origin, to: .init(latitude: -1, longitude: 0)), 180, accuracy: 0.001)
        XCTAssertEqual(LocationMath.bearing(from: origin, to: .init(latitude: 0, longitude: -1)), 270, accuracy: 0.001)
    }

    func testDistanceUnitsAndWalkingTime() {
        XCTAssertEqual(LocationMath.distanceString(meters: 100, units: .metric), "100 m")
        XCTAssertEqual(LocationMath.distanceString(meters: 1500, units: .metric), "1.5 km")
        XCTAssertEqual(LocationMath.distanceString(meters: 30.48, units: .imperial), "100 ft")
        XCTAssertEqual(LocationMath.distanceString(meters: 1609.344, units: .imperial), "1.0 mi")
        XCTAssertEqual(LocationMath.distanceString(meters: -1), "—")
        XCTAssertEqual(WalkingTime.minutes(forMeters: 1609.344), 20)
    }

    func testDistanceAtBuilding() throws {
        let building = try XCTUnwrap(BuildingData.building(withID: "burruss"))
        XCTAssertEqual(LocationMath.distance(from: building.location, to: building), 0, accuracy: 0.0001)
    }
}
