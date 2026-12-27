import SwiftUI
import UIKit

struct SettingsView: View {
    @EnvironmentObject private var location: LocationManager
    @EnvironmentObject private var navigation: AppNavigation
    @AppStorage("distanceUnits") private var units = DistanceUnits.imperial.rawValue
    @AppStorage("appAppearance") private var appearance = AppAppearance.system.rawValue
    @State private var confirmClear = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Display") {
                    Picker("Distance units", selection: $units) {
                        ForEach(DistanceUnits.allCases) { unit in
                            Text(unit.description).tag(unit.rawValue)
                        }
                    }
                    Picker("Appearance", selection: $appearance) {
                        ForEach(AppAppearance.allCases) { appearance in
                            Text(appearance.rawValue).tag(appearance.rawValue)
                        }
                    }
                }
                Section {
                    LabeledContent("Location access", value: location.isAuthorized ? "Enabled" : location.isDenied ? "Off" : "Not requested")
                    Button {
                        if location.isDenied, let url = URL(string: UIApplication.openSettingsURLString) {
                            UIApplication.shared.open(url)
                        } else {
                            location.requestPermission()
                        }
                    } label: { Label(location.isDenied ? "Open iOS Settings" : "Enable location", systemImage: "location") }
                    .disabled(location.isAuthorized)
                } header: { Text("Location") } footer: {
                    Text("Location and device heading are used for navigation while the app is active. Apple Maps handles route requests; campus browsing and favorites work without location access.")
                }
                Section("History") {
                    Button("Clear recently viewed buildings", role: .destructive) { confirmClear = true }
                        .disabled(navigation.recentIDs.isEmpty)
                }
                Section("About") {
                    LabeledContent("Version", value: Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "2.0")
                    LabeledContent("Campus destinations", value: String(BuildingData.all.count))
                    Link("Official Virginia Tech building directory", destination: URL(string: "https://www.vt.edu/about/locations/buildings.html")!)
                    NavigationLink("Photo credits") { PhotoCreditsView() }
                }
            }
            .navigationTitle("Settings")
            .confirmationDialog("Clear recently viewed buildings?", isPresented: $confirmClear, titleVisibility: .visible) {
                Button("Clear history", role: .destructive) { navigation.clearHistory() }
                Button("Cancel", role: .cancel) {}
            }
        }
    }
}
