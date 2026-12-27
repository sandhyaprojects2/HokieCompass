import Foundation
import Combine
import CoreLocation
import MapKit

@MainActor
final class RoutePlanner: ObservableObject {
    @Published private(set) var route: MKRoute?
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?
    private var directions: MKDirections?
    private var task: Task<Void, Never>?
    private var requestID = UUID()

    func cancel() {
        requestID = UUID()
        task?.cancel()
        directions?.cancel()
        task = nil
        directions = nil
        isLoading = false
        route = nil
        errorMessage = nil
    }

    func calculate(from origin: CLLocation, to building: Building) {
        cancel()
        guard building.coordinatesVerified else {
            errorMessage = "This destination has approximate coordinates. Use the official directory to confirm the location before requesting a route."
            return
        }
        guard origin.horizontalAccuracy >= 0, origin.horizontalAccuracy <= 100,
              abs(origin.timestamp.timeIntervalSinceNow) < 60 else {
            errorMessage = "Waiting for a more recent, accurate location. Try again in a moment."
            return
        }
        let request = MKDirections.Request()
        request.source = MKMapItem(placemark: MKPlacemark(coordinate: origin.coordinate))
        request.destination = MKMapItem(placemark: MKPlacemark(coordinate: building.coordinate))
        request.transportType = .walking
        request.requestsAlternateRoutes = false

        let operation = MKDirections(request: request)
        directions = operation
        isLoading = true
        let id = requestID
        task = Task { [weak self] in
            do {
                let response = try await operation.calculate()
                guard let self, self.requestID == id, !Task.isCancelled else { return }
                self.isLoading = false
                self.route = response.routes.first
                if self.route == nil {
                    self.errorMessage = "A walking route is not available. Try another destination."
                }
            } catch {
                guard let self, self.requestID == id, !Task.isCancelled else { return }
                self.isLoading = false
                self.errorMessage = "Unable to calculate a walking route. Check your connection and try again."
            }
        }
    }
}
