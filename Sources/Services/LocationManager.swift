//
//  LocationManager.swift
//  VTCompass
//
//  Phase 4 — one CLLocationManager for the whole app, published into SwiftUI.
//
//  Requires NSLocationWhenInUseUsageDescription in Info.plist. Without it,
//  iOS silently refuses to show the permission prompt and you'll waste an hour
//  wondering why nothing happens.
//

import Foundation
import CoreLocation
import Combine

final class LocationManager: NSObject, ObservableObject {

    @Published private(set) var location: CLLocation?
    @Published private(set) var heading: CLHeading?
    @Published private(set) var authorizationStatus: CLAuthorizationStatus = .notDetermined

    /// Simulator and some iPads have no magnetometer.
    let headingIsAvailable: Bool = CLLocationManager.headingAvailable()

    private let manager = CLLocationManager()
    private var wantsHeading = false
    private var isForeground = true

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.distanceFilter = 5          // meters; don't spam updates
        manager.headingFilter = 1           // degrees; smooth but responsive
        authorizationStatus = manager.authorizationStatus
    }

    var isAuthorized: Bool {
        authorizationStatus == .authorizedWhenInUse || authorizationStatus == .authorizedAlways
    }

    var isDenied: Bool {
        authorizationStatus == .denied || authorizationStatus == .restricted
    }

    /// Current heading in degrees clockwise from north, or nil if we don't have
    /// a usable one yet.
    ///
    /// `trueHeading` is geographic north and is what we want, because our
    /// bearing math is also geographic. But it's only valid once location
    /// services have a fix — until then CoreLocation reports it as -1. In that
    /// case we fall back to `magneticHeading`, which is off by the local
    /// magnetic declination (a few degrees in Virginia) but is better than
    /// showing nothing.
    var headingDegrees: Double? {
        guard let heading else { return nil }
        if heading.trueHeading >= 0 { return heading.trueHeading }
        if heading.magneticHeading >= 0 { return heading.magneticHeading }
        return nil
    }

    /// True when iOS thinks the compass needs a figure-8 wave to recalibrate.
    var headingNeedsCalibration: Bool {
        guard let heading else { return false }
        return heading.headingAccuracy < 0 || heading.headingAccuracy > 25
    }

    func requestPermission() {
        manager.requestWhenInUseAuthorization()
    }

    /// Keep location available for the home and map screens while active.
    func startLocation() {
        isForeground = true
        guard isAuthorized else { return }
        manager.startUpdatingLocation()
        if wantsHeading && headingIsAvailable { manager.startUpdatingHeading() }
    }

    func start() {
        wantsHeading = true
        if authorizationStatus == .notDetermined { requestPermission() }
        startLocation()
    }

    /// Stop only heading when the compass closes; map/home still need GPS.
    func stop() {
        wantsHeading = false
        manager.stopUpdatingHeading()
        heading = nil
    }

    func stopAll() {
        isForeground = false
        manager.stopUpdatingLocation()
        manager.stopUpdatingHeading()
        location = nil
        heading = nil
    }

}

extension LocationManager: CLLocationManagerDelegate {

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        authorizationStatus = manager.authorizationStatus
        if isAuthorized && isForeground { startLocation() }
        else if !isAuthorized {
            manager.stopUpdatingLocation()
            manager.stopUpdatingHeading()
            location = nil
            heading = nil
        }
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let latest = locations.last else { return }
        // Ignore obviously bad fixes rather than letting them yank the arrow.
        guard isForeground, isAuthorized, latest.horizontalAccuracy >= 0,
              abs(latest.timestamp.timeIntervalSinceNow) < 60 else { return }
        location = latest
    }

    func locationManager(_ manager: CLLocationManager, didUpdateHeading newHeading: CLHeading) {
        // Negative accuracy means the reading is invalid; drop it.
        guard isForeground, wantsHeading, newHeading.headingAccuracy >= 0 else { return }
        heading = newHeading
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        // Keep the last known good values on screen rather than blanking the UI.
        // A CLError of .denied is already reflected in authorizationStatus.
        print("LocationManager error: \(error.localizedDescription)")
    }
}
