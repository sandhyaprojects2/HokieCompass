import SwiftUI
import UIKit

struct BuildingThumbnail: View {
    let building: Building
    var width: CGFloat = 58
    var height: CGFloat = 44
    var cornerRadius: CGFloat = 7

    var body: some View {
        BuildingImage(imageName: building.imageName)
        .frame(width: width, height: height)
        .clipped()
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
    }

}
