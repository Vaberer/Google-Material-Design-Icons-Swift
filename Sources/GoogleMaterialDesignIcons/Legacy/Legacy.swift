// The 1.x API with GMDType, kept so that existing code compiles after fixing the Swift 2 syntax.
// Every declaration is deprecated and forwards to the GMD.Icon API. 1.x drew the filled icons, so the
// forwarded calls use `GMDType.fill`. See MIGRATION.md.

@available(*, deprecated, message: "Use GMD.Icon")
extension GMDType {
    /// The glyph of the mapped Material Symbols icon.
    public var text: String? { icon.text }

    /// The number of 1.x icons.
    public static var count: Int { allCases.count }

    /// The variant that draws the icon like 1.x: filled, except the outline variants.
    public var variant: GMD.Variant { GMD.Variant(fill: fill) }
}

#if canImport(UIKit)
import UIKit

extension UILabel {
    @available(*, deprecated, message: "Use gmdIcon: GMD.Icon? and a GMD.Variant.")
    public var GMDIcon: GMDType? {
        get { nil }
        set {
            guard let newValue else { text = nil; return }
            setGMDIcon(newValue.icon, size: font?.pointSize ?? UIFont.labelFontSize, variant: newValue.variant)
        }
    }

    @available(*, deprecated, message: "Use setGMDIcon(_: GMD.Icon, size:variant:)")
    public func setGMDIcon(icon: GMDType, iconSize: CGFloat) {
        setGMDIcon(icon.icon, size: iconSize, variant: icon.variant)
    }
}

extension UIButton {
    @available(*, deprecated, message: "Use setGMDIcon(_: GMD.Icon?, size:variant:for:)")
    public func setGMDIcon(icon: GMDType, forState state: UIControl.State) {
        setGMDIcon(icon: icon, iconSize: titleLabel?.font.pointSize ?? UIFont.buttonFontSize, forState: state)
    }

    @available(*, deprecated, message: "Use setGMDIcon(_: GMD.Icon?, size:variant:for:)")
    public func setGMDIcon(icon: GMDType, iconSize: CGFloat, forState state: UIControl.State) {
        setGMDIcon(icon.icon, size: iconSize, variant: icon.variant, for: state)
    }
}

extension UIBarButtonItem {
    @available(*, deprecated, message: "Use setGMDIcon(_: GMD.Icon?, size:variant:)")
    public var GMDIcon: GMDType? {
        get { nil }
        set { setGMDIcon(newValue?.icon, size: 24, variant: newValue?.variant ?? .default) }
    }

    @available(*, deprecated, message: "Use setGMDIcon(_: GMD.Icon?, size:variant:)")
    public func setGMDIcon(icon: GMDType, iconSize: CGFloat) {
        setGMDIcon(icon.icon, size: iconSize, variant: icon.variant)
    }
}
#endif
