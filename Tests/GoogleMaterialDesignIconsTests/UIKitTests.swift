#if canImport(UIKit)
import Testing
import UIKit
@testable import GoogleMaterialDesignIcons
import GoogleMaterialDesignIconsRounded

@MainActor
@Suite("UIKit")
struct UIKitTests {

    @Test func fontAndImage() {
        let font = UIFont.materialSymbols(size: 20, variant: .filled.weight(.bold))
        #expect(font.fontName == "MaterialSymbolsOutlined-BoldFill")
        #expect(font.pointSize == 20)

        let image = UIImage(gmd: .home, size: CGSize(width: 30, height: 20), color: .red)
        #expect(image.size == CGSize(width: 30, height: 20))
        #expect(UIImage.gmd(.home).renderingMode == .alwaysTemplate)
        #expect(UIImage.gmd(.home, size: 28).size == CGSize(width: 28, height: 28))
    }

    @Test func label() {
        let label = UILabel()
        label.font = .systemFont(ofSize: 30)
        label.gmdIcon = .home
        #expect(label.gmdIcon == .home)
        #expect(label.font.pointSize == 30)
        #expect(label.font.fontName == "MaterialSymbolsOutlined-Regular")
        #expect(label.accessibilityLabel == "Home")

        label.setGMDIcon(.favorite, size: 40, variant: .filled.style(.rounded))
        #expect(label.font.fontName == "MaterialSymbolsRounded-RegularFill")
        label.gmdIcon = .star // keeps the variant
        #expect(label.font.fontName == "MaterialSymbolsRounded-RegularFill")
        #expect(label.font.pointSize == 40)

        label.gmdIcon = nil
        #expect(label.text == nil)
        #expect(label.gmdIcon == nil)
    }

    @Test func labelText() throws {
        let label = UILabel()
        label.font = .systemFont(ofSize: 17)
        label.setGMDText(prefixText: "Go ", icon: .arrowForward, postfixText: " now", iconSize: 24, iconColor: .blue)
        let text = try #require(label.attributedText)
        #expect(text.string == "Go \(GMD.Icon.arrowForward.text) now")
        let iconFont = text.attribute(.font, at: 3, effectiveRange: nil) as? UIFont
        #expect(iconFont?.pointSize == 24)
        #expect(text.attribute(.foregroundColor, at: 3, effectiveRange: nil) as? UIColor == .blue)
        #expect((text.attribute(.font, at: 0, effectiveRange: nil) as? UIFont)?.pointSize == 17)
        #expect(text.attribute(.baselineOffset, at: 3, effectiveRange: nil) != nil)

        // Setting the text again keeps the text font, not the icon font.
        label.setGMDText(prefixText: "", icon: .add, postfixText: " Add")
        #expect((label.attributedText?.attribute(.font, at: 2, effectiveRange: nil) as? UIFont)?.pointSize == 17)
    }

    @Test func button() {
        let button = UIButton(type: .system)
        button.setGMDIcon(.add, size: 28)
        #expect(button.image(for: .normal)?.size == CGSize(width: 28, height: 28))
        #expect(button.accessibilityLabel == "Add")
        button.setGMDIcon(nil)
        #expect(button.image(for: .normal) == nil)

        let configured = UIButton(configuration: .filled())
        configured.setGMDIcon(.send, variant: .filled)
        #expect(configured.configuration?.image != nil)

        button.setGMDText(prefixText: "", icon: .send, postfixText: " Send", size: 15)
        #expect(button.attributedTitle(for: .normal)?.string == "\(GMD.Icon.send.text) Send")
    }

    @Test func barItems() {
        let item = UIBarButtonItem(gmd: .menu, target: nil, action: nil)
        #expect(item.image?.renderingMode == .alwaysTemplate)
        #expect(item.accessibilityLabel == "Menu")
        item.setGMDIcon(nil)
        #expect(item.image == nil)

        // UIBarItem, so tab bar items work too (#3); selected is filled.
        let tab = UITabBarItem()
        tab.setGMDIcon(.home)
        #expect(tab.image != nil)
        #expect(tab.selectedImage != nil)
        #expect(tab.image?.pngData() != tab.selectedImage?.pngData())

        let tab2 = UITabBarItem(title: "Home", gmd: .home)
        #expect(tab2.title == "Home")
        #expect(tab2.selectedImage != nil)
    }

    @Test func imageView() {
        let view = UIImageView()
        view.setGMDIcon(.photo, size: 48)
        #expect(view.image?.size == CGSize(width: 48, height: 48))
        #expect(view.isAccessibilityElement)
        view.setGMDIcon(nil)
        #expect(view.image == nil)
    }

    @available(*, deprecated)
    @Test func legacyAPI() {
        let label = UILabel()
        label.font = .systemFont(ofSize: 22)
        label.GMDIcon = .GMDFavorite
        #expect(label.gmdIcon == .favorite)
        #expect(label.font.fontName == "MaterialSymbolsOutlined-RegularFill")
        label.setGMDIcon(icon: .GMDStarBorder, iconSize: 30)
        #expect(label.font.fontName == "MaterialSymbolsOutlined-Regular")

        let button = UIButton()
        button.setGMDIcon(icon: .GMDPublic, forState: .normal)
        button.setGMDIcon(icon: .GMDPublic, iconSize: 35, forState: .normal)
        #expect(button.image(for: .normal)?.size == CGSize(width: 35, height: 35))

        let bar = UIBarButtonItem()
        bar.GMDIcon = .GMDPublic
        bar.setGMDIcon(icon: .GMDPublic, iconSize: 35)
        #expect(bar.image != nil)
    }
}
#endif
