import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var navigation: AppNavigation
    @AppStorage("appAppearance") private var appearance = AppAppearance.system.rawValue

    var body: some View {
        TabView(selection: $navigation.tab) {
            HomeView()
                .tabItem { Label("Home", systemImage: "house") }
                .tag(AppTab.home)
            ExploreView()
                .tabItem { Label("Explore", systemImage: "magnifyingglass") }
                .tag(AppTab.explore)
            CampusMapView()
                .tabItem { Label("Map", systemImage: "map") }
                .tag(AppTab.map)
            FavoritesView()
                .tabItem { Label("Favorites", systemImage: "heart") }
                .tag(AppTab.favorites)
            SettingsView()
                .tabItem { Label("Settings", systemImage: "gearshape") }
                .tag(AppTab.settings)
        }
        .tint(VT.maroon)
        .preferredColorScheme(AppAppearance(rawValue: appearance)?.colorScheme)
    }
}
