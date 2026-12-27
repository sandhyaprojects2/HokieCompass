import SwiftUI
import CoreLocation

struct HomeView: View {
    @EnvironmentObject private var navigation: AppNavigation
    @EnvironmentObject private var location: LocationManager
    @EnvironmentObject private var favorites: FavoritesManager
    @AppStorage("distanceUnits") private var units = DistanceUnits.imperial.rawValue

    private var nearby: [Building] {
        guard let position = location.location else { return [] }
        return Array(BuildingData.all.filter(\.coordinatesVerified).sorted {
            position.distance(from: $0.location) < position.distance(from: $1.location)
        }.prefix(4))
    }

    private var featured: [Building] {
        ["burruss", "torgersen", "newman", "lane"].compactMap { BuildingData.building(withID: $0) }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    hero
                    Button {
                        navigation.tab = .explore
                    } label: {
                        HStack(spacing: 12) {
                            Image(systemName: "magnifyingglass")
                            Text("Find a campus building")
                            Spacer()
                            Image(systemName: "chevron.right").font(.caption.weight(.semibold))
                        }
                        .font(.body.weight(.medium))
                        .foregroundStyle(VT.primaryText)
                        .padding(16)
                        .cardStyle()
                    }
                    .buttonStyle(.plain)
                    if !navigation.recentBuildings.isEmpty {
                        section("Recently viewed", buildings: Array(navigation.recentBuildings.prefix(3)))
                    }
                    if !favorites.favoriteBuildings.isEmpty {
                        section("Your favorites", buildings: Array(favorites.favoriteBuildings.prefix(3)), action: {
                            navigation.tab = .favorites
                        })
                    }
                    if nearby.isEmpty {
                        section("Explore campus", buildings: featured, action: { navigation.tab = .explore })
                    } else {
                        section("Closest to you", buildings: nearby, action: { navigation.tab = .map })
                    }
                    if !location.isAuthorized && !location.isDenied {
                        Button {
                            location.requestPermission()
                        } label: {
                            Label("Enable location for nearby buildings", systemImage: "location")
                                .font(.subheadline.weight(.semibold))
                                .frame(maxWidth: .infinity, minHeight: 44)
                        }
                        .buttonStyle(.bordered)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 16)
                .frame(maxWidth: 650)
                .frame(maxWidth: .infinity)
            }
            .background(VT.background)
            .navigationTitle("HokieCompass")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Label("Virginia Tech", systemImage: "location.circle.fill")
                    .font(.subheadline.weight(.semibold))
                Spacer()
                Image(systemName: "location.north.line.fill")
                    .font(.title2)
                    .accessibilityHidden(true)
            }
            Text("Find your way\naround campus.")
                .font(.largeTitle.weight(.bold))
                .fixedSize(horizontal: false, vertical: true)
            Text("Explore buildings or pick a destination on the campus map.")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.88))
            Button {
                navigation.tab = .map
            } label: {
                Label("Open campus map", systemImage: "map")
                    .font(.subheadline.weight(.semibold))
                    .padding(.horizontal, 16)
                    .frame(minHeight: 44)
                    .foregroundStyle(Color(red: 0.42, green: 0.08, blue: 0.20))
                    .background(.white, in: Capsule())
            }
            .buttonStyle(.plain)
        }
        .foregroundStyle(.white)
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            LinearGradient(colors: [Color(red: 0.35, green: 0.06, blue: 0.15), Color(red: 0.55, green: 0.13, blue: 0.25)],
                           startPoint: .topLeading, endPoint: .bottomTrailing),
            in: RoundedRectangle(cornerRadius: 24)
        )
    }

    private func section(_ title: String, buildings: [Building], action: (() -> Void)? = nil) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(title).font(.title3.weight(.bold))
                Spacer()
                if let action {
                    Button("View all", action: action)
                        .font(.subheadline.weight(.semibold))
                        .frame(minHeight: 44)
                }
            }
            VStack(spacing: 0) {
                ForEach(buildings) { building in
                    NavigationLink {
                        BuildingDetailView(building: building)
                    } label: {
                        HStack(spacing: 12) {
                            BuildingThumbnail(building: building, width: 64, height: 54, cornerRadius: 10)
                            VStack(alignment: .leading, spacing: 4) {
                                Text(building.name).font(.subheadline.weight(.semibold)).foregroundStyle(VT.primaryText)
                                Text(building.descriptor).font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer(minLength: 4)
                            if let fix = location.location {
                                Text(LocationMath.distanceString(meters: fix.distance(from: building.location), units: DistanceUnits(rawValue: units) ?? .imperial))
                                    .font(.caption.monospacedDigit())
                                    .foregroundStyle(.secondary)
                            }
                            Image(systemName: "chevron.right").font(.caption).foregroundStyle(.tertiary)
                        }
                        .padding(12)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    if building.id != buildings.last?.id { Divider().padding(.leading, 88) }
                }
            }
            .cardStyle()
        }
    }
}
