import SwiftUI

@main
struct VTCompassApp: App {
    @StateObject private var locationManager = LocationManager()
    @StateObject private var favorites = FavoritesManager()
    @StateObject private var navigation = AppNavigation()
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(locationManager)
                .environmentObject(favorites)
                .environmentObject(navigation)
                .onAppear { locationManager.startLocation() }
                .onChange(of: scenePhase) { _, phase in
                    if phase == .active { locationManager.startLocation() }
                    else if phase == .background { locationManager.stopAll() }
                }
        }
    }
}
