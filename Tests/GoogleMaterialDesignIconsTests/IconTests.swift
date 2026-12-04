import CoreGraphics
import CoreText
import Foundation
import Testing
@testable import GoogleMaterialDesignIcons
import GoogleMaterialDesignIconsRounded
import GoogleMaterialDesignIconsSharp

let allStyles: [GMD.Style] = [.outlined, .rounded, .sharp]

@Suite("Icons and fonts")
struct IconTests {

    @Test("Every style and variant resolves to its own font instance",
          arguments: allStyles, GMD.Weight.allCases)
    func fontInstances(style: GMD.Style, weight: GMD.Weight) {
        for fill in [false, true] {
            let variant = GMD.Variant(style: style, fill: fill, weight: weight)
            let font = GMD.ctFont(size: 20, variant: variant)
            // CoreText silently falls back to another font for an unknown name.
            #expect(CTFontCopyPostScriptName(font) as String == variant.fontName)
        }
    }

    @Test("Every icon has a glyph in every style", arguments: allStyles)
    func everyIconHasGlyph(style: GMD.Style) {
        let font = GMD.ctFont(size: 24, variant: .init(style: style))
        let missing = GMD.Icon.allCases.filter { $0.shapedGlyph(in: font) == nil }.map(\.name)
        #expect(missing.isEmpty, "No glyph for: \(missing.prefix(20))")
    }

    @Test("Fill switches to the filled glyph", arguments: allStyles)
    func fillSwitchesGlyph(style: GMD.Style) throws {
        let outline = try #require(GMD.Icon.favorite.shapedGlyph(in: GMD.ctFont(size: 24, variant: .init(style: style))))
        let filled = try #require(GMD.Icon.favorite.shapedGlyph(in: GMD.ctFont(size: 24, variant: .init(style: style, fill: true))))
        #expect(outline.glyph != filled.glyph)
        #expect(CTFontCopyNameForGlyph(filled.font, filled.glyph) as String? == "favorite.fill")
    }

    @Test func weightChangesTheOutline() {
        func inkWidth(_ weight: GMD.Weight) -> CGFloat {
            let font = GMD.ctFont(size: 100, variant: .init(weight: weight))
            var glyph = GMD.Icon.favorite.shapedGlyph(in: font)!.glyph
            return CTFontGetBoundingRectsForGlyphs(font, .horizontal, &glyph, nil, 1).width
        }
        #expect(inkWidth(.thin) < inkWidth(.regular))
        #expect(inkWidth(.regular) < inkWidth(.bold))
    }

    @Test func caseNamesFollowMaterialNames() {
        #expect(GMD.Icon.allCases.count > 4_000)
        #expect(GMD.Icon.arrowBack.rawValue == "arrow_back")
        #expect(GMD.Icon._3dRotation.rawValue == "3d_rotation")
        #expect(GMD.Icon._10k.name == "10k")
        #expect(GMD.Icon.public.rawValue == "public")
        #expect(GMD.Icon.home.codepoint == 0xE9B2)
        #expect(GMD.Icon.favoriteBorder.codepoint == GMD.Icon.favorite.codepoint)
    }

    @Test func iconValue() {
        let icon: GMD.Icon = .arrowBack
        #expect(icon.label == "Arrow back")
        #expect(GMD.Icon._3dRotation.label == "3d rotation")
        #expect(icon.text.unicodeScalars.first?.value == icon.codepoint)
        #expect(GMD.Icon(name: "arrow_back") == .arrowBack)
        #expect(GMD.Icon(name: "arrow-back") == nil)
        #expect(GMD.Icon(codepoint: GMD.Icon.favorite.codepoint) == .favorite)
        #expect(GMD.Icon(codepoint: 0x41) == nil)
        #expect(GMD.Icon(text: GMD.Icon.home.text, fontName: "MaterialSymbolsRounded-BoldFill") == .home)
        #expect(GMD.Icon(text: GMD.Icon.home.text, fontName: "Helvetica") == nil)
        #expect(GMD.Icon(text: "ab", fontName: "MaterialSymbolsOutlined-Regular") == nil)
    }

    @Test func variants() {
        #expect(GMD.Variant.default.fontName == "MaterialSymbolsOutlined-Regular")
        #expect(GMD.Variant.filled.fontName == "MaterialSymbolsOutlined-RegularFill")
        #expect(GMD.Variant.filled.weight(.semibold).style(.rounded).fontName == "MaterialSymbolsRounded-SemiBoldFill")
        #expect(GMD.Variant(style: .sharp, weight: .thin).fontName == "MaterialSymbolsSharp-Thin")
        #expect(GMD.Variant.filled.fill(false) == .default)
        #expect(GMD.Variant(style: .rounded).description == "rounded 400")
        #expect(GMD.Style.rounded != .outlined)
    }

    @Test func commitIsSet() {
        #expect(GMD.materialSymbolsCommit.count == 40)
    }
}

@Suite("Rendering")
struct RenderingTests {

    /// Share of pixels with ink.
    func coverage(_ icon: GMD.Icon, variant: GMD.Variant) throws -> Double {
        let image = try #require(icon.cgImage(size: CGSize(width: 32, height: 32), variant: variant,
                                              color: CGColor(gray: 0, alpha: 1), scale: 1))
        let data = try #require(image.dataProvider?.data as Data?)
        let pixels = data.count / 4
        let inked = stride(from: 3, to: data.count, by: 4).filter { data[$0] > 0 }.count
        return Double(inked) / Double(pixels)
    }

    @Test func rendersAndFillAddsInk() throws {
        let outline = try coverage(.favorite, variant: .default)
        let filled = try coverage(.favorite, variant: .filled)
        #expect(outline > 0.05)
        #expect(filled > outline * 1.3)
    }

    @Test func rendersTheOtherStyles() throws {
        #expect(try coverage(.home, variant: .init(style: .rounded)) > 0.05)
        #expect(try coverage(.home, variant: .init(style: .sharp)) > 0.05)
    }

    @Test func iconIsCentered() throws {
        let size = 40
        let image = try #require(GMD.Icon.circle.cgImage(size: CGSize(width: size, height: size), variant: .filled,
                                                       color: CGColor(gray: 0, alpha: 1), scale: 1))
        let data = try #require(image.dataProvider?.data as Data?)
        let row = image.bytesPerRow
        var minX = size, maxX = 0, minY = size, maxY = 0
        for y in 0..<size {
            for x in 0..<size where data[y * row + x * 4 + 3] > 128 {
                minX = min(minX, x); maxX = max(maxX, x); minY = min(minY, y); maxY = max(maxY, y)
            }
        }
        #expect(abs((minX + maxX) - (size - 1)) <= 2)
        #expect(abs((minY + maxY) - (size - 1)) <= 2)
    }

    @Test func backgroundFillsTheImage() throws {
        let image = try #require(GMD.Icon.home.cgImage(size: CGSize(width: 8, height: 8), color: CGColor(gray: 0, alpha: 1),
                                                       backgroundColor: CGColor(gray: 1, alpha: 1), scale: 1))
        let data = try #require(image.dataProvider?.data as Data?)
        #expect(data[3] == 255)
    }
}

@Suite("1.x compatibility")
struct LegacyTests {

    @available(*, deprecated)
    @Test func legacyCasesMapToMaterialSymbols() {
        #expect(GMDType.count == 794)
        #expect(GMDType.GMDPublic.icon == .public)
        #expect(GMDType.GMD3DRotation.icon == ._3dRotation)
        #expect(GMDType.GMDFavorite.icon == .favorite)
        #expect(GMDType.GMDFavorite.fill)
        #expect(GMDType.GMDFavoriteBorder.icon == .favoriteBorder)
        #expect(!GMDType.GMDFavoriteBorder.fill)
        #expect(GMDType.GMDInfoOutline.icon == .info)
        #expect(!GMDType.GMDInfoOutline.fill)
        #expect(GMDType.GMDPlayCircleFilled.variant == .filled)
        #expect(GMDType.GMDHome.text == GMD.Icon.home.text)
    }
}
