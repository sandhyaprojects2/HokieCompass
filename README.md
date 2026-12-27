# HokieCompass

A native iOS campus navigation app for Virginia Tech, built with SwiftUI and CoreLocation. HokieCompass helps students and visitors find campus buildings, see how far away they are, and orient themselves using a live directional compass.

## Features

- **Explore:** Search and filter campus destinations by name, category, and aliases.
- **Live compass:** Use the device's location and heading to point toward a selected destination, with directional feedback and nearby-arrival detection.
- **Distance and walking time:** Calculate straight-line distance and estimate walking time based on an average walking speed.
- **Building details:** Display destination information, coordinates, and building photos when available.
- **Favorites:** Save frequently visited destinations locally and retain them across app launches.
- **Location handling:** Handle denied location permissions, unavailable heading data, missing images, and approximate destination coordinates.

## Technology stack

| Technology | Purpose |
| --- | --- |
| Swift | Application logic and data models |
| SwiftUI | Native interfaces and reusable views |
| CoreLocation | Location updates, device heading, and GPS permissions |
| UIKit | Supporting iOS integrations |
| UserDefaults | Local persistence of favorite destinations |
| Xcode | Development and device testing |

The application runs locally without a backend, external accounts, or third-party dependencies.

## How navigation works

1. A user selects a destination from the campus directory.
2. CoreLocation provides the current location and available device heading.
3. The navigation logic calculates distance and geographic bearing to the destination.
4. The difference between the bearing and device heading determines the compass arrow's rotation.
5. The compass updates as the user moves or rotates the device; angle wraparound is handled to avoid unnecessary full-circle rotations.

Walking time is an estimate, not a route calculation. The compass points directly toward a destination rather than providing turn-by-turn pedestrian directions.

## Architecture

| Component | Responsibility |
| --- | --- |
| `Building.swift`, `BuildingData.swift` | Destination model, categories, coordinates, aliases, and search data |
| `LocationManager.swift` | Location authorization, position, and heading updates |
| `LocationMath.swift` | Distance, bearing, angle normalization, and walking-time calculations |
| `FavoritesManager.swift` | Persistent storage of saved destinations |
| `ExploreView.swift`, `FavoritesView.swift` | Campus browsing and favorite destinations |
| `BuildingDetailView.swift`, `CompassView.swift` | Destination information and directional navigation |
| `BuildingRow.swift`, `BuildingThumbnail.swift`, `Theme.swift` | Reusable interface components and styling |
| `ContentView.swift`, `VTCompassApp.swift` | App navigation and entry point |

## Getting started

### Requirements

- macOS and Xcode
- iOS 16 or later
- An iOS Simulator or physical iPhone (recommended for compass testing)

### Setup

This repository currently contains the Swift source files rather than a complete Xcode project.

1. Clone the repository:

   ```bash
   git clone https://github.com/sandhyaprojects2/HokieCompass.git
   ```

2. Create an iOS App project in Xcode using Swift and SwiftUI.
3. Import the Swift files from this repository. Use `VTCompassApp.swift` as the sole `@main` entry point and remove the generated duplicate app entry point and views as needed.
4. Under the app target's Info settings, add `NSLocationWhenInUseUsageDescription` with a message explaining why location access is needed.
5. Optionally add matching building images to `Assets.xcassets`. If an image is missing, the app uses a fallback icon.
6. Select an iPhone or simulator, configure signing if necessary, and build and run.

### Manual testing

- Search for a building and filter by category.
- Add a favorite, relaunch the app, and verify it remains saved.
- Deny location access and confirm the app still displays its browsing interface.
- On a physical iPhone, select a destination and rotate the device to check compass behavior.
- Verify approximate coordinate warnings and missing-image fallbacks.

## Current limitations and roadmap

Some coordinates are approximate, and building photos are not bundled in this source-only repository. Straight-line walking-time estimates do not account for sidewalks or obstacles. Live device heading requires a compatible physical device; the simulator does not replicate all magnetometer behavior.

Planned improvements include a complete Xcode project, automated navigation tests, a MapKit campus map, pedestrian routing, verified coordinates, and expanded accessibility support.

## Project background

Originally developed as an academic team project at Virginia Tech with Sandhya Bontu, Henry Doan, and TyKhori Cabiness. This repository is Sandhya Bontu's portfolio edition; the application code was implemented by Sandhya.
