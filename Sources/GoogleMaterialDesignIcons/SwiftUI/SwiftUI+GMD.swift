#if canImport(SwiftUI)
import SwiftUI

extension Font {
    /// A Material Symbols font. It scales with Dynamic Type relative to `textStyle`.
    public static func materialSymbols(size: CGFloat, relativeTo textStyle: Font.TextStyle = .body,
                                       variant: GMD.Variant = .default) -> Font {
        GMD.registerFonts(variant.style)
        return .custom(variant.fontName, size: size, relativeTo: textStyle)
    }
}

extension Text {
    /// The icon as text. It takes the foreground style and scales with Dynamic Type.
    ///
    /// ```swift
    /// Text(gmd: .home)
    ///     .foregroundStyle(.tint)
    /// Text(gmd: .favorite, variant: .filled)
    /// ```
    ///
    /// - Parameters:
    ///   - size: point size at the default Dynamic Type size.
    ///   - textStyle: the text style the size scales with.
    ///   - variant: style, fill and weight.
    public init(gmd icon: GMD.Icon, size: CGFloat = 24, relativeTo textStyle: Font.TextStyle = .body,
                variant: GMD.Variant = .default) {
        self = Text(verbatim: icon.text)
            .font(.materialSymbols(size: size, relativeTo: textStyle, variant: variant))
            .accessibilityLabel(Text(verbatim: icon.label))
    }
}

extension LocalizedStringKey.StringInterpolation {
    /// An icon inside localized text: `Text("Tap \(gmd: .add) to add a note")`.
    ///
    /// The icon is centered on the capital letters of the text around it.
    ///
    /// - Parameter size: point size of the icon; 17 pt (body) when `nil`.
    public mutating func appendInterpolation(gmd icon: GMD.Icon, size: CGFloat? = nil, variant: GMD.Variant = .default) {
        let size = size ?? 17
        // The glyphs are centered at half the em above the baseline, capital letters at about 0.35 em.
        appendInterpolation(Text(gmd: icon, size: size, variant: variant).baselineOffset(-0.15 * size))
    }
}

extension Image {
    /// The icon as a template image of `size` points. Color it with `.foregroundStyle(_:)`.
    ///
    /// Prefer ``SwiftUI/Text/init(gmd:size:relativeTo:variant:)`` or ``GMDIconView`` next to text:
    /// they follow Dynamic Type. Use the image where an `Image` is required, for example in a `TabView`.
    public init(gmd icon: GMD.Icon, size: CGFloat = 24, variant: GMD.Variant = .default, scale: CGFloat = 3) {
        let points = CGSize(width: size, height: size)
        if let cgImage = icon.cgImage(size: points, variant: variant, color: CGColor(gray: 0, alpha: 1), scale: scale) {
            self = Image(decorative: cgImage, scale: scale).renderingMode(.template)
        } else {
            self = Image(systemName: "questionmark.square.dashed")
        }
    }
}

extension Label where Title == Text, Icon == Text {
    /// A label with a Material Symbols icon: `Label("Home", gmd: .home)`.
    public init(_ title: LocalizedStringKey, gmd icon: GMD.Icon, variant: GMD.Variant = .default) {
        self.init { Text(title) } icon: { Text(gmd: icon, size: 17, variant: variant) }
    }

    /// A label with a Material Symbols icon and a title that is not localized.
    @_disfavoredOverload
    public init<S: StringProtocol>(_ title: S, gmd icon: GMD.Icon, variant: GMD.Variant = .default) {
        self.init { Text(title) } icon: { Text(gmd: icon, size: 17, variant: variant) }
    }
}

/// A Material Symbols icon that takes its size, variant and color from the environment.
///
/// ```swift
/// HStack {
///     GMDIconView(.home)
///     GMDIconView(.favorite)
/// }
/// .gmdIcon(size: 28, color: .pink)
/// .gmdIconVariant(.filled)
/// ```
public struct GMDIconView: View {
    private let icon: GMD.Icon
    @Environment(\.gmdIconSize) private var size
    @Environment(\.gmdIconTextStyle) private var textStyle
    @Environment(\.gmdIconVariant) private var variant

    public init(_ icon: GMD.Icon) {
        self.icon = icon
    }

    public var body: some View {
        Text(gmd: icon, size: size, relativeTo: textStyle, variant: variant)
    }
}

extension View {
    /// Sets the size (and optionally the color) of ``GMDIconView``s inside this view.
    ///
    /// - Parameters:
    ///   - size: point size at the default Dynamic Type size.
    ///   - textStyle: the text style the size scales with.
    ///   - color: foreground style of the icons; unchanged when `nil`.
    public func gmdIcon(size: CGFloat, relativeTo textStyle: Font.TextStyle = .body, color: Color? = nil) -> some View {
        modifier(GMDIconModifier(size: size, textStyle: textStyle, color: color))
    }

    /// Sets the style, fill and weight of ``GMDIconView``s inside this view.
    public func gmdIconVariant(_ variant: GMD.Variant) -> some View {
        environment(\.gmdIconVariant, variant)
    }

    /// Fills the ``GMDIconView``s inside this view, or not, and keeps their style and weight.
    public func gmdIconFill(_ fill: Bool = true) -> some View {
        transformEnvironment(\.gmdIconVariant) { $0.fill = fill }
    }

    /// Sets the weight of the ``GMDIconView``s inside this view and keeps their style and fill.
    public func gmdIconWeight(_ weight: GMD.Weight) -> some View {
        transformEnvironment(\.gmdIconVariant) { $0.weight = weight }
    }
}

private struct GMDIconModifier: ViewModifier {
    let size: CGFloat
    let textStyle: Font.TextStyle
    let color: Color?

    func body(content: Content) -> some View {
        let sized = content
            .environment(\.gmdIconSize, size)
            .environment(\.gmdIconTextStyle, textStyle)
        if let color {
            sized.foregroundStyle(color)
        } else {
            sized
        }
    }
}

private struct GMDIconSizeKey: EnvironmentKey {
    static let defaultValue: CGFloat = 24
}

private struct GMDIconTextStyleKey: EnvironmentKey {
    static let defaultValue: Font.TextStyle = .body
}

private struct GMDIconVariantKey: EnvironmentKey {
    static let defaultValue: GMD.Variant = .default
}

extension EnvironmentValues {
    /// Point size of ``GMDIconView``s. Set it with ``SwiftUI/View/gmdIcon(size:relativeTo:color:)``.
    public var gmdIconSize: CGFloat {
        get { self[GMDIconSizeKey.self] }
        set { self[GMDIconSizeKey.self] = newValue }
    }

    /// Text style the ``GMDIconView`` size scales with.
    public var gmdIconTextStyle: Font.TextStyle {
        get { self[GMDIconTextStyleKey.self] }
        set { self[GMDIconTextStyleKey.self] = newValue }
    }

    /// Style, fill and weight of ``GMDIconView``s. Set it with ``SwiftUI/View/gmdIconVariant(_:)``.
    public var gmdIconVariant: GMD.Variant {
        get { self[GMDIconVariantKey.self] }
        set { self[GMDIconVariantKey.self] = newValue }
    }
}
#endif
