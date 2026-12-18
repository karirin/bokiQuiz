import SwiftUI

enum OtomoArtwork {
    static func imageName(for name: String) -> String { name }
}
extension Image {
    init(otomo name: String) { self.init(OtomoArtwork.imageName(for: name)) }
}
