import CoreGraphics
import CoreText
import Foundation

/// Namespace for Google Material Symbols: icons, styles, weights and fonts.
///
/// ```swift
/// let icon: GMD.Icon = .home
/// let variant: GMD.Variant = .filled.weight(.bold)
/// ```
public enum GMD {

    /// A Material Symbols style. Each style is a separate font.
    ///
    /// ``outlined`` is in this module. Add the `GoogleMaterialDesignIconsRounded` or
    /// `GoogleMaterialDesignIconsSharp` product for `.rounded` and `.sharp`: each font adds 3 to 4 MB
    /// to the app, so you only ship the styles you use.
    public struct Style: Hashable, Sendable, CustomStringConvertible {
        /// Short name, for example `"outlined"`.
        public let name: String
        /// Font family and PostScript prefix, for example `"MaterialSymbolsOutlined"`.
        public let fontFamily: String
        /// The font file, registered on first use.
        public let fontURL: URL?

        /// A style backed by a Material Symbols font file built by `tools/generate.py`.
        ///
        /// The font must have the named instances `<fontFamily>-<Weight>` and `<fontFamily>-<Weight>Fill`.
        public init(name: String, fontFamily: String, fontURL: URL?) {
            self.name = name
            self.fontFamily = fontFamily
            self.fontURL = fontURL
        }

        /// Material Symbols Outlined, the default style.
        public static let outlined = Style(
            name: "outlined",
            fontFamily: "MaterialSymbolsOutlined",
            fontURL: FontBundle.url(forResource: "MaterialSymbolsOutlined", withExtension: "ttf")
        )

        public var description: String { name }

        public static func == (lhs: Style, rhs: Style) -> Bool { lhs.fontFamily == rhs.fontFamily }
        public func hash(into hasher: inout Hasher) { hasher.combine(fontFamily) }
    }

    /// Stroke weight of the icons, the `wght` axis of the font.
    public enum Weight: Int, CaseIterable, Sendable {
        case thin = 100
        case extraLight = 200
        case light = 300
        case regular = 400
        case medium = 500
        case semibold = 600
        case bold = 700

        /// The part of the PostScript name, for example `"SemiBold"`.
        var instanceName: String {
            switch self {
            case .thin: "Thin"
            case .extraLight: "ExtraLight"
            case .light: "Light"
            case .regular: "Regular"
            case .medium: "Medium"
            case .semibold: "SemiBold"
            case .bold: "Bold"
            }
        }
    }

    /// How an icon is drawn: style, fill and weight.
    ///
    /// ```swift
    /// GMD.Variant()                     // outlined, not filled, regular
    /// GMD.Variant.filled                // outlined, filled
    /// GMD.Variant.filled.weight(.bold)  // outlined, filled, bold
    /// GMD.Variant(style: .rounded)      // needs GoogleMaterialDesignIconsRounded
    /// ```
    public struct Variant: Hashable, Sendable, CustomStringConvertible {
        public var style: Style
        /// Filled shapes (the `FILL` axis). Material uses filled icons for a selected state.
        public var fill: Bool
        public var weight: Weight

        public init(style: Style = .outlined, fill: Bool = false, weight: Weight = .regular) {
            self.style = style
            self.fill = fill
            self.weight = weight
        }

        /// Outlined, not filled, regular weight.
        public static let `default` = Variant()
        /// Outlined, filled, regular weight.
        public static let filled = Variant(fill: true)

        /// A copy with another style.
        public func style(_ style: Style) -> Variant { with { $0.style = style } }
        /// A copy with or without fill.
        public func fill(_ fill: Bool = true) -> Variant { with { $0.fill = fill } }
        /// A copy with another weight.
        public func weight(_ weight: Weight) -> Variant { with { $0.weight = weight } }

        /// PostScript name of the font instance, for example `"MaterialSymbolsOutlined-BoldFill"`.
        /// Use it with `UIFont(name:size:)` or SwiftUI's `Font.custom(_:size:)` after ``GMD/registerFonts(_:)``.
        public var fontName: String {
            "\(style.fontFamily)-\(weight.instanceName)\(fill ? "Fill" : "")"
        }

        public var description: String {
            "\(style.name)\(fill ? " fill" : "") \(weight.rawValue)"
        }

        private func with(_ change: (inout Variant) -> Void) -> Variant {
            var copy = self
            change(&copy)
            return copy
        }
    }

    /// Registers the font of a style for this process. Safe to call many times and from any thread.
    ///
    /// Every API of this package calls it for you. Call it yourself only if you use the fonts by name,
    /// for example with `UIFont(name: GMD.Variant.default.fontName, size: 24)`.
    public static func registerFonts(_ style: Style = .outlined) {
        FontRegistry.shared.register(style)
    }

    /// A CoreText font of the given variant. Registers the font first.
    public static func ctFont(size: CGFloat, variant: Variant = .default) -> CTFont {
        registerFonts(variant.style)
        return CTFontCreateWithName(variant.fontName as CFString, size, nil)
    }
}

extension GMD {
    /// One Material Symbols icon: `.home`, `.arrowBack`, `._3dRotation`.
    ///
    /// The constants are named like the Material Symbols name in camelCase (`arrow_back` is `.arrowBack`;
    /// a name that starts with a digit gets an underscore). ``allCases`` lists all of them. Some names are
    /// aliases of the same glyph, for example `favorite_border` draws `favorite`: use ``GMD/Variant/fill``.
    public struct Icon: Hashable, Sendable, RawRepresentable, CaseIterable, CustomStringConvertible {
        /// The Material Symbols name, for example `"arrow_back"`.
        public let rawValue: String
        /// The code point of the glyph in the Material Symbols fonts.
        public let codepoint: UInt32

        init(uncheckedName name: String, codepoint: UInt32) {
            rawValue = name
            self.codepoint = codepoint
        }

        /// Looks an icon up by its Material Symbols name, for example `"arrow_back"`.
        public init?(rawValue: String) {
            guard let icon = Icon.byName[rawValue] else { return nil }
            self = icon
        }

        /// Looks an icon up by its Material Symbols name, for example `"arrow_back"`.
        public init?(name: String) {
            self.init(rawValue: name)
        }

        /// The first icon (in alphabetical order) with this code point.
        public init?(codepoint: UInt32) {
            guard let icon = Icon.byCodepoint[codepoint] else { return nil }
            self = icon
        }

        /// The Material Symbols name, for example `"arrow_back"`.
        public var name: String { rawValue }

        /// An English label made from the name (`"Arrow back"`), used as the accessibility label.
        public var label: String {
            let words = rawValue.split(separator: "_")
            guard let first = words.first else { return rawValue }
            return ([first.prefix(1).uppercased() + first.dropFirst()] + words.dropFirst().map(String.init))
                .joined(separator: " ")
        }

        /// The glyph as a one character string. Draw it with a Material Symbols font.
        public var text: String { String(Character(Unicode.Scalar(codepoint)!)) }

        public var description: String { rawValue }

        public static func == (lhs: Icon, rhs: Icon) -> Bool { lhs.rawValue == rhs.rawValue }
        public func hash(into hasher: inout Hasher) { hasher.combine(rawValue) }

        private static let byName: [String: Icon] = Dictionary(uniqueKeysWithValues: allCases.map { ($0.rawValue, $0) })

        private static let byCodepoint: [UInt32: Icon] = {
            var result: [UInt32: Icon] = [:]
            for icon in allCases where result[icon.codepoint] == nil {
                result[icon.codepoint] = icon
            }
            return result
        }()
    }
}

/// Registers each style's font once.
private final class FontRegistry: @unchecked Sendable {
    static let shared = FontRegistry()

    private let lock = NSLock()
    private var registered: Set<String> = []

    func register(_ style: GMD.Style) {
        lock.lock()
        defer { lock.unlock() }
        guard !registered.contains(style.fontFamily) else { return }
        registered.insert(style.fontFamily)
        guard let url = style.fontURL else {
            assertionFailure("Google-Material-Design-Icons-Swift: the font of the \(style.name) style is missing from the bundle.")
            return
        }
        var error: Unmanaged<CFError>?
        if !CTFontManagerRegisterFontsForURL(url as CFURL, .process, &error) {
            // Already registered (for example by the app's Info.plist) is fine.
            let code = error.map { CFErrorGetCode($0.takeRetainedValue()) }
            if code != CTFontManagerError.alreadyRegistered.rawValue {
                assertionFailure("Google-Material-Design-Icons-Swift: cannot register \(url.lastPathComponent) (error \(code ?? 0)).")
            }
        }
    }
}

enum FontBundle {
    static func url(forResource name: String, withExtension ext: String) -> URL? {
        #if SWIFT_PACKAGE
        return Bundle.module.url(forResource: name, withExtension: ext)
        #else
        // CocoaPods puts each font in a resource bundle named like the font, next to the framework.
        let framework = Bundle(for: Token.self)
        if let bundleURL = framework.url(forResource: name, withExtension: "bundle"),
           let bundle = Bundle(url: bundleURL),
           let url = bundle.url(forResource: name, withExtension: ext) {
            return url
        }
        return framework.url(forResource: name, withExtension: ext)
        #endif
    }

    #if !SWIFT_PACKAGE
    private final class Token {}
    #endif
}
