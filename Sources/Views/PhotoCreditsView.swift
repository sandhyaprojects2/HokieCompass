import SwiftUI

struct PhotoCreditsView: View {
    var body: some View {
        List(CampusPhotos.entries.values.sorted { $0.title < $1.title }) { photo in
            VStack(alignment: .leading, spacing: 8) {
                Text(photo.title).font(.headline)
                Text(photo.creditLine).font(.subheadline)
                Link("View original source", destination: photo.sourceURL)
            }
            .padding(.vertical, 6)
        }
        .navigationTitle("Photo credits")
    }
}
