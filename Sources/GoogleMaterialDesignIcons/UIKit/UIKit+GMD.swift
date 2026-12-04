#if canImport(UIKit)
import UIKit

// MARK: - Font and image

extension UIFont {
    /// A Material Symbols font. Registers the style's font first.
    public static func materialSymbols(size: CGFloat, variant: GMD.Variant = .default) -> UIFont {
        GMD.registerFonts(variant.style)
        guard let font = UIFont(name: variant.fontName, size: size) else {
            assertionFailure("Google-Material-Design-Icons-Swift: font \(variant.fontName) is not available.")
            return .systemFont(ofSize: size)
        }
        return font
    }

    /// Whether this is a Material Symbols font.
    var isMaterialSymbols: Bool { fontName.hasPrefix("MaterialSymbols") }
}

extension UIImage {

    /// An image of the icon, centered and as large as fits in `size`.
    ///
    /// For an image that follows `tintColor`, call `.withRenderingMode(.alwaysTemplate)` on the result,
    /// or use ``gmd(_:size:variant:)``.
    public convenience init(
        gmd icon: GMD.Icon,
        size: CGSize,
        variant: GMD.Variant = .default,
        color: UIColor = .black,
        backgroundColor: UIColor = .clear
    ) {
        let format = UIGraphicsImageRendererFormat.preferred()
        format.opaque = false
        let image = UIGraphicsImageRenderer(size: size, format: format).image { context in
            if backgroundColor != .clear {
                backgroundColor.setFill()
                context.fill(CGRect(origin: .zero, size: size))
            }
            icon.draw(in: context.cgContext, rect: CGRect(origin: .zero, size: size), variant: variant,
                      color: color.cgColor, flipped: true)
        }
        if let cgImage = image.cgImage {
            self.init(cgImage: cgImage, scale: image.scale, orientation: .up)
        } else {
            self.init()
        }
    }

    /// A square template image of the icon that takes the tint color, for buttons, bars and image views.
    public static func gmd(_ icon: GMD.Icon, size: CGFloat = 24, variant: GMD.Variant = .default) -> UIImage {
        UIImage(gmd: icon, size: CGSize(width: size, height: size), variant: variant).withRenderingMode(.alwaysTemplate)
    }
}

extension NSAttributedString {

    /// Text with an icon in the middle: `prefix`, icon, `postfix`.
    ///
    /// - Parameters:
    ///   - textFont: font of the prefix and postfix.
    ///   - iconSize: point size of the icon, `textFont.pointSize` when `nil`.
    ///   - color: color of the whole string, unchanged when `nil`.
    ///   - iconColor: color of the icon, `color` when `nil`.
    ///
    /// When there is text, the icon is centered vertically on the text's capital letters.
    public static func gmd(
        prefix: String = "",
        icon: GMD.Icon?,
        postfix: String = "",
        textFont: UIFont,
        iconSize: CGFloat? = nil,
        variant: GMD.Variant = .default,
        color: UIColor? = nil,
        iconColor: UIColor? = nil
    ) -> NSAttributedString {
        var textAttributes: [NSAttributedString.Key: Any] = [.font: textFont]
        if let color { textAttributes[.foregroundColor] = color }
        let result = NSMutableAttributedString(string: prefix, attributes: textAttributes)
        if let icon {
            var iconAttributes = textAttributes
            let iconFont = UIFont.materialSymbols(size: iconSize ?? textFont.pointSize, variant: variant)
            iconAttributes[.font] = iconFont
            if let iconColor = iconColor ?? color { iconAttributes[.foregroundColor] = iconColor }
            if !(prefix + postfix).isEmpty {
                let iconCenter = (iconFont.ascender + iconFont.descender) / 2
                iconAttributes[.baselineOffset] = textFont.capHeight / 2 - iconCenter
            }
            result.append(NSAttributedString(string: icon.text, attributes: iconAttributes))
        }
        result.append(NSAttributedString(string: postfix, attributes: textAttributes))
        return result
    }
}

/// The text font of an existing attributed string, ignoring Material Symbols fonts.
private func textFont(of text: NSAttributedString?, fallback: UIFont) -> UIFont {
    guard let text, text.length > 0 else { return fallback }
    for index in [0, text.length - 1] {
        if let font = text.attribute(.font, at: index, effectiveRange: nil) as? UIFont, !font.isMaterialSymbols {
            return font
        }
    }
    return fallback
}

// MARK: - UILabel

extension UILabel {

    /// The icon shown by the label. Setting it keeps the current point size and, if the label already
    /// shows an icon, its variant. `nil` removes it.
    public var gmdIcon: GMD.Icon? {
        get { GMD.Icon(text: text, fontName: font?.fontName) }
        set {
            guard let newValue else { text = nil; accessibilityLabel = nil; return }
            if font?.isMaterialSymbols != true {
                font = .materialSymbols(size: font?.pointSize ?? UIFont.labelFontSize)
            }
            text = newValue.text
            accessibilityLabel = newValue.label
        }
    }

    /// Shows the icon in the given size and variant.
    public func setGMDIcon(_ icon: GMD.Icon, size: CGFloat, variant: GMD.Variant = .default) {
        font = .materialSymbols(size: size, variant: variant)
        text = icon.text
        accessibilityLabel = icon.label
    }

    /// Text with an icon: `prefixText`, icon, `postfixText`.
    ///
    /// - Parameters:
    ///   - size: point size of the text, the current size when `nil`.
    ///   - iconSize: point size of the icon, `size` when `nil`.
    ///   - iconColor: color of the icon, `textColor` when `nil`.
    public func setGMDText(prefixText: String, icon: GMD.Icon?, postfixText: String, size: CGFloat? = nil,
                           iconSize: CGFloat? = nil, variant: GMD.Variant = .default, iconColor: UIColor? = nil) {
        var base = textFont(of: attributedText, fallback: font ?? .systemFont(ofSize: UIFont.labelFontSize))
        if let size { base = base.withSize(size) }
        attributedText = .gmd(prefix: prefixText, icon: icon, postfix: postfixText, textFont: base,
                              iconSize: iconSize ?? size, variant: variant, iconColor: iconColor)
    }
}

// MARK: - UIButton

extension UIButton {

    /// Shows the icon as the button's image for a state; it takes the button's tint color. `nil` removes it.
    ///
    /// The image works with every button type, including buttons with a `UIButton.Configuration`.
    public func setGMDIcon(_ icon: GMD.Icon?, size: CGFloat = 24, variant: GMD.Variant = .default,
                           for state: UIControl.State = .normal) {
        if var configuration, state == .normal {
            configuration.image = icon.map { .gmd($0, size: size, variant: variant) }
            self.configuration = configuration
        } else {
            setImage(icon.map { .gmd($0, size: size, variant: variant) }, for: state)
        }
        if state == .normal {
            accessibilityLabel = icon?.label
        }
    }

    /// Title with an icon: `prefixText`, icon, `postfixText`.
    public func setGMDText(prefixText: String, icon: GMD.Icon?, postfixText: String, size: CGFloat? = nil,
                           iconSize: CGFloat? = nil, variant: GMD.Variant = .default, iconColor: UIColor? = nil,
                           for state: UIControl.State = .normal) {
        var base = textFont(of: attributedTitle(for: state),
                            fallback: titleLabel?.font ?? .systemFont(ofSize: UIFont.buttonFontSize))
        if let size { base = base.withSize(size) }
        setAttributedTitle(.gmd(prefix: prefixText, icon: icon, postfix: postfixText, textFont: base,
                                iconSize: iconSize ?? size, variant: variant, color: titleColor(for: state),
                                iconColor: iconColor), for: state)
    }
}

// MARK: - Bars and image views

extension UIBarItem {

    /// Sets a template image of the icon that follows the bar's tint color. `nil` removes it.
    ///
    /// Works for `UIBarButtonItem` and `UITabBarItem` (#3). A tab bar item also gets the filled icon as its
    /// `selectedImage`, the way Material marks the selected tab, unless `filledWhenSelected` is `false`.
    public func setGMDIcon(_ icon: GMD.Icon?, size: CGFloat = 24, variant: GMD.Variant = .default,
                           filledWhenSelected: Bool = true) {
        image = icon.map { .gmd($0, size: size, variant: variant) }
        if let tabBarItem = self as? UITabBarItem {
            tabBarItem.selectedImage = icon.map { .gmd($0, size: size, variant: filledWhenSelected ? variant.fill() : variant) }
        }
        accessibilityLabel = icon?.label
    }
}

extension UIBarButtonItem {

    /// A bar button item with a template image of the icon.
    public convenience init(gmd icon: GMD.Icon, variant: GMD.Variant = .default, style: UIBarButtonItem.Style = .plain,
                            target: Any?, action: Selector?) {
        self.init(image: .gmd(icon, variant: variant), style: style, target: target, action: action)
        accessibilityLabel = icon.label
    }

    /// A bar button item with a template image of the icon and an action.
    public convenience init(gmd icon: GMD.Icon, variant: GMD.Variant = .default, primaryAction: UIAction?) {
        self.init(image: .gmd(icon, variant: variant), primaryAction: primaryAction)
        accessibilityLabel = icon.label
    }
}

extension UITabBarItem {

    /// A tab bar item with the icon, filled when selected.
    public convenience init(title: String?, gmd icon: GMD.Icon, variant: GMD.Variant = .default, tag: Int = 0) {
        self.init(title: title, image: .gmd(icon, size: 25, variant: variant),
                  selectedImage: .gmd(icon, size: 25, variant: variant.fill()))
        self.tag = tag
    }
}

extension UIImageView {

    /// Shows a template image of the icon that takes the view's tint color. `nil` removes it.
    public func setGMDIcon(_ icon: GMD.Icon?, size: CGFloat = 24, variant: GMD.Variant = .default) {
        image = icon.map { .gmd($0, size: size, variant: variant) }
        accessibilityLabel = icon?.label
        isAccessibilityElement = icon != nil
    }
}
#endif
