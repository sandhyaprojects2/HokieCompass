# HokieCompass

HokieCompass is a native iOS campus navigation application built with Swift, SwiftUI, CoreLocation and MapKit for Virginia Tech students and visitors.

Search a campus destination, check distance, follow a live geographic compass, or preview an Apple Maps walking route. Save favorite buildings for quick access and customize your distance units and appearance.

## Demo

Watch a demonstration of HokieCompass, including campus
exploration, interactive map navigation, live compass guidance,
building information, and favorites.

[![HokieCompass Demo](https://img.youtube.com/vi/p4IFGus9Qao/hqdefault.jpg)](https://youtube.com/shorts/p4IFGus9Qao?feature=share)

[Watch the Demo on YouTube](https://youtube.com/shorts/p4IFGus9Qao?feature=share)

## Features

- **Home:** shortcuts, nearby destinations, favorites, and recently viewed buildings.
- **Explore:** categorized campus directory with multi-word searches, former names and aliases.
- **Map:** interactive building pins, user-location recentering, search, walking-route polylines, route distance, ETA, and route step previews.
- **Compass:** device heading, true-north destination bearing, straight-line distance, estimated walking time, and proximity guidance.
- **Favorites:** persistent local favorites via UserDefaults.
- **Settings:** imperial/metric distance units, system/light/dark appearance, location access, history controls, and photo credits.
- **Campus photography:** 88 full-color photographs covering every campus destination, bundled as local Xcode assets for offline browsing, with source links.
- **Privacy:** location updates stop when the application enters the background; Apple Maps receives a start and destination coordinate when a user requests a route. No account or custom backend is required.

## Run in Xcode

Requires macOS, Xcode 15 or later, and an iOS 17+ simulator or iPhone. A recent Xcode version is recommended.

1. Open `HokieCompass.xcodeproj`.
2. Select the shared **HokieCompass** scheme and an iOS 17+ simulator.
3. Press **Command-R** to run. Use Xcode's simulated location options to test distance and map functionality; the physical compass requires an iPhone.
4. For a physical iPhone, select an Apple development team under **Signing & Capabilities** and use a unique bundle identifier if Xcode requests one.

The target config includes a location usage description and a complete asset catalog. No CocoaPods, Swift packages, API key, or source-file import steps are required.

## Architecture

| Path | Responsibility |
| --- | --- |
| `Sources/App` | App lifecycle, five-tab navigation, shared environment objects |
| `Sources/Models` | Campus records, preferences, photos and search |
| `Sources/Services` | GPS, compass math, favorites, recent history, MapKit routing |
| `Sources/Views` | Home, Explore, Map, Favorites, Settings and building details |
| `Sources/Components` | Reusable building rows, photo views, compass and theme |
| `Resources` | Xcode asset catalog, 88 campus photographs and original app icon |
| `Tests` | XCTest cases for angle math, bearings, units, data, search and persistence |
| `Docs` | Photo credits and coordinate provenance |

## Testing

Select the **HokieCompass** scheme and an iOS simulator in Xcode, then press **Command-U**. The test suite covers compass angle wraparound, cardinal bearings, distance and walking-time formatting, destination identities, categories, aliases, bundled photo coverage, and isolated favorites persistence.

Manual verification:
- Search a building, change filters, add a favorite, and relaunch.
- Switch between metric and imperial units and between appearances.
- Select a map pin, request a walking route, and examine the route steps.
- Deny location permission and confirm browsing remains available.
- Navigate between details and Map; confirm location remains available and no stale route persists.
- On a physical iPhone, confirm live heading and proximity behavior as you rotate or walk.
- Test dynamic text sizes, VoiceOver, and reduced motion.

## Limitations

MapKit route previews require network coverage and a recent usable location. This app does not automatically reroute or provide live turn-by-turn instructions. The compass points in a straight line, not around obstructions; follow walkways and local signs. Approximate destinations are flagged and blocked from walking routing until their coordinates are confirmed. The directory is curated rather than exhaustive; supplied coordinates were not universally re-audited. Campus photographs are bundled with this educational project for offline browsing. Some photos may predate renovations; original source links are included in the photo credits. Photo redistribution rights have not been verified; obtain permission or substitute your own photographs before public distribution.

- [Campus coordinate sources and caveats](Docs/CAMPUS_DATA.md)
- [Photo credits and licenses](Docs/PHOTO_CREDITS.md)

## Project Disclaimer

HokieCompass was developed as an educational software engineering project and is intended for learning, demonstration, and portfolio purposes only. It is not an official Virginia Tech application and is not affiliated with, endorsed by, or maintained by Virginia Tech.

Campus photographs and other third-party materials belong to their respective copyright holders. Image sources are documented in the photo credits. No ownership or licensing rights over third-party materials are claimed.

The application is not intended for commercial distribution or release on the App Store.
