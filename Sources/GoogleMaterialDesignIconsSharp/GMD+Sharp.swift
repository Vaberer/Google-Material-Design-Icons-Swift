import Foundation
#if SWIFT_PACKAGE
import GoogleMaterialDesignIcons
#endif

extension GMD.Style {
    /// Material Symbols Sharp.
    ///
    /// ```swift
    /// Text(gmd: .home, variant: .init(style: .sharp))
    /// GMDIconView(.home).gmdIconVariant(.init(style: .sharp, fill: true))
    /// ```
    public static let sharp = GMD.Style(
        name: "sharp",
        fontFamily: "MaterialSymbolsSharp",
        fontURL: SharpFont.url
    )
}

private enum SharpFont {
    static var url: URL? {
        #if SWIFT_PACKAGE
        Bundle.module.url(forResource: "MaterialSymbolsSharp", withExtension: "ttf")
        #else
        FontBundle.url(forResource: "MaterialSymbolsSharp", withExtension: "ttf")
        #endif
    }
}
