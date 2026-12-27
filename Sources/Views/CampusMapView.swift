import SwiftUI
import MapKit
import CoreLocation

@MainActor
struct CampusMapView: View {
    @EnvironmentObject private var navigation: AppNavigation
    @EnvironmentObject private var location: LocationManager
    @AppStorage("distanceUnits") private var units = DistanceUnits.imperial.rawValue
    @StateObject private var planner = RoutePlanner()
    @State private var camera: MapCameraPosition = .region(CampusMapView.campusRegion)
    @State private var selectedID: String?
    @State private var search = ""
    @State private var showSteps = false
    @State private var showDetail: Building?
    @FocusState private var searchFocused: Bool

    static let campusRegion = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.2275, longitude: -80.423),
        span: MKCoordinateSpan(latitudeDelta: 0.022, longitudeDelta: 0.022)
    )

    private var selected: Building? {
        selectedID.flatMap { BuildingData.building(withID: $0) }
    }
    private var filtered: [Building] {
        let list = BuildingData.search(search)
        if let selected, !list.contains(where: { $0.id == selected.id }) {
            return [selected] + list
        }
        return list
    }
    private var formatUnits: DistanceUnits { DistanceUnits(rawValue: units) ?? .imperial }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                searchBar
                if searchFocused && !search.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    ScrollView {
                        LazyVStack(spacing: 0) {
                            ForEach(BuildingData.search(search)) { building in
                                Button {
                                    select(building)
                                    searchFocused = false
                                    search = ""
                                } label: {
                                    HStack {
                                        BuildingThumbnail(building: building)
                                        VStack(alignment: .leading) {
                                            Text(building.name).foregroundStyle(.primary)
                                            Text(building.descriptor).font(.caption).foregroundStyle(.secondary)
                                        }
                                        Spacer()
                                        Image(systemName: "mappin").foregroundStyle(VT.maroon)
                                    }
                                    .padding(8)
                                    .contentShape(Rectangle())
                                }
                                .buttonStyle(.plain)
                                Divider()
                            }
                            if BuildingData.search(search).isEmpty {
                                Text("No matching destinations").foregroundStyle(.secondary).padding()
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                    .frame(maxHeight: 220)
                }
                Map(position: $camera, selection: $selectedID) {
                    if location.isAuthorized { UserAnnotation() }
                    ForEach(filtered) { building in
                        Marker(building.name, systemImage: building.symbolName, coordinate: building.coordinate)
                            .tint(building.coordinatesVerified ? VT.maroon : .orange)
                            .tag(building.id)
                    }
                    if let route = planner.route {
                        MapPolyline(route.polyline)
                            .stroke(.blue, style: StrokeStyle(lineWidth: 6, lineCap: .round, lineJoin: .round))
                    }
                }
                .mapStyle(.standard(elevation: .flat))
                .mapControls {
                    MapCompass()
                    MapScaleView()
                }
                .overlay(alignment: .topTrailing) {
                    VStack(spacing: 8) {
                        mapButton("Reset campus map", icon: "map") {
                            camera = .region(Self.campusRegion)
                        }
                        mapButton("Current location", icon: "location.fill") {
                            if let fix = location.location, location.isAuthorized {
                                camera = .region(MKCoordinateRegion(center: fix.coordinate, latitudinalMeters: 650, longitudinalMeters: 650))
                            } else { 
                                location.requestPermission()
                                location.startLocation()
                            }
                        }
                        .disabled(location.isDenied)
                    }
                    .padding(12)
                }
                if let building = selected {
                    destinationCard(building)
                } else {
                    HStack(spacing: 8) {
                        Image(systemName: "mappin.and.ellipse")
                        Text("Select a pin or search for a destination.")
                    }
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .padding(14)
                    .frame(maxWidth: .infinity)
                    .background(.regularMaterial)
                }
            }
            .navigationTitle("Campus map")
            .navigationBarTitleDisplayMode(.inline)
        }
        .onAppear {
            location.startLocation()
            applyNavigationRequest()
        }
        .onChange(of: navigation.mapRequestNumber) { _, _ in applyNavigationRequest() }
        .onChange(of: selectedID) { _, _ in
            planner.cancel()
            showSteps = false
        }
        .onChange(of: planner.route?.distance) { _, _ in
            if let route = planner.route {
                camera = .rect(route.polyline.boundingMapRect)
            }
        }
        .sheet(item: $showDetail) { building in
            NavigationStack {
                BuildingDetailView(building: building)
                    .toolbar {
                        ToolbarItem(placement: .topBarLeading) {
                            Button("Done") { showDetail = nil }
                        }
                    }
            }
        }
        .sheet(isPresented: $showSteps) {
            NavigationStack {
                List {
                    if let route = planner.route {
                        Section {
                            ForEach(Array(route.steps.enumerated()), id: \.offset) { _, step in
                                if !step.instructions.isEmpty {
                                    VStack(alignment: .leading, spacing: 5) {
                                        Text(step.instructions).font(.body)
                                        Text(LocationMath.distanceString(meters: step.distance, units: formatUnits))
                                            .font(.caption).foregroundStyle(.secondary)
                                    }
                                }
                            }
                        } header: {
                            Text("Route preview • follow local signs and sidewalks")
                        }
                    }
                }
                .navigationTitle("Walking directions")
                .toolbar { ToolbarItem(placement: .confirmationAction) { Button("Done") { showSteps = false } } }
            }
        }
    }

    private var searchBar: some View {
        HStack {
            Image(systemName: "magnifyingglass").foregroundStyle(.secondary)
            TextField("Search campus buildings", text: $search)
                .focused($searchFocused)
                .autocorrectionDisabled()
                .submitLabel(.search)
            if !search.isEmpty {
                Button { search = "" } label: {
                    Image(systemName: "xmark.circle.fill").foregroundStyle(.secondary)
                        .frame(width: 44, height: 44)
                }
                .accessibilityLabel("Clear map search")
            }
        }
        .padding(.leading, 12)
        .frame(minHeight: 48)
        .background(VT.card, in: RoundedRectangle(cornerRadius: 14))
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .background(VT.background)
    }

    private func select(_ building: Building) {
        selectedID = building.id
        camera = .region(MKCoordinateRegion(center: building.coordinate, latitudinalMeters: 500, longitudinalMeters: 500))
    }

    private func applyNavigationRequest() {
        if let id = navigation.mapDestinationID, let building = BuildingData.building(withID: id) {
            select(building)
            navigation.mapDestinationID = nil
            showDetail = nil
        }
    }

    private func mapButton(_ label: String, icon: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: icon).font(.body.weight(.semibold))
                .frame(width: 48, height: 48)
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
    }

    private func destinationCard(_ building: Building) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                HStack(alignment: .center, spacing: 10) {
                    BuildingThumbnail(building: building, width: 56, height: 48)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(building.name).font(.headline)
                        Text(building.descriptor).font(.caption).foregroundStyle(.secondary)
                    }
                    Spacer()
                    FavoriteButton(building: building)
                    Button {
                        selectedID = nil
                    } label: {
                        Image(systemName: "xmark").font(.subheadline.weight(.semibold))
                            .frame(width: 44, height: 44)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Close destination")
                }
                if !building.coordinatesVerified {
                    Label("Approximate location — route unavailable", systemImage: "exclamationmark.triangle")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                if let route = planner.route {
                    HStack {
                        Label(LocationMath.distanceString(meters: route.distance, units: formatUnits), systemImage: "figure.walk")
                        Spacer()
                        Text("\(max(1, Int(ceil(route.expectedTravelTime / 60)))) min")
                        Button("Steps") { showSteps = true }
                            .frame(minHeight: 44)
                    }
                    .font(.subheadline.weight(.semibold))
                }
                if let error = planner.errorMessage {
                    Text(error).font(.footnote).foregroundStyle(.secondary)
                }
                if location.isDenied {
                    Text("Enable location in iOS Settings to calculate a walking route.").font(.footnote).foregroundStyle(.secondary)
                }
                HStack {
                    Button {
                        showDetail = building
                    } label: {
                        Label("Compass", systemImage: "location.north")
                            .frame(maxWidth: .infinity, minHeight: 36)
                    }
                    .buttonStyle(.bordered)
                    Button {
                        if let origin = location.location {
                            planner.calculate(from: origin, to: building)
                        } else {
                            location.requestPermission()
                            location.startLocation()
                        }
                    } label: {
                        Group {
                            if planner.isLoading {
                                HStack { ProgressView().tint(.white); Text("Routing…") }
                            } else {
                                Text(location.isAuthorized ? (location.location == nil ? "Waiting for GPS" : planner.route == nil ? "Walking route" : "Refresh route") : "Enable location")
                            }
                        }
                        .frame(maxWidth: .infinity, minHeight: 36)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(VT.action)
                    .disabled(location.isDenied || !building.coordinatesVerified || planner.isLoading || (location.isAuthorized && location.location == nil))
                }
            }
            .padding(16)
        }
        .frame(maxHeight: 240)
        .fixedSize(horizontal: false, vertical: true)
        .background(.regularMaterial)
    }
}
