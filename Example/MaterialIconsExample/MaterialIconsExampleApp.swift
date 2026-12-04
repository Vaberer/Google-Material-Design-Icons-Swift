import GoogleMaterialDesignIcons
import SwiftUI

@main
struct MaterialIconsExampleApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                IconGalleryView()
                    .tabItem { Label { Text("Icons") } icon: { Image(gmd: .apps) } }
                ExamplesView()
                    .tabItem { Label { Text("Examples") } icon: { Image(gmd: .code) } }
            }
        }
    }
}
