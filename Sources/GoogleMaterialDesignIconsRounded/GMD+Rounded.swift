import Foundation
#if SWIFT_PACKAGE
import GoogleMaterialDesignIcons
#endif

extension GMD.Style {
    /// Material Symbols Rounded.
    ///
    /// ```swift
    /// Text(gmd: .home, variant: .init(style: .rounded))
    /// GMDIconView(.home).gmdIconVariant(.init(style: .rounded, fill: true))
    /// ```
    public static let rounded = GMD.Style(
        name: "rounded",
        fontFamily: "MaterialSymbolsRounded",
        fontURL: RoundedFont.url
    )
}

private enum RoundedFont {
    static var url: URL? {
        #if SWIFT_PACKAGE
        Bundle.module.url(forResource: "MaterialSymbolsRounded", withExtension: "ttf")
        #else
        FontBundle.url(forResource: "MaterialSymbolsRounded", withExtension: "ttf")
        #endif
    }
}
