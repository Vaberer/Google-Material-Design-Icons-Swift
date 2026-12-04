import CoreGraphics
import CoreText
import Foundation

extension GMD.Icon {

    /// The glyph CoreText draws for the icon, after the font's substitutions (the filled shape is a
    /// separate glyph that the `FILL` axis switches to), or `nil` if the font does not contain the icon.
    func shapedGlyph(in font: CTFont) -> (glyph: CGGlyph, font: CTFont)? {
        let attributes = [kCTFontAttributeName as NSAttributedString.Key: font]
        let line = CTLineCreateWithAttributedString(NSAttributedString(string: text, attributes: attributes))
        guard let run = (CTLineGetGlyphRuns(line) as? [CTRun])?.first, CTRunGetGlyphCount(run) == 1 else { return nil }
        var glyph = CGGlyph(0)
        CTRunGetGlyphs(run, CFRange(location: 0, length: 1), &glyph)
        let runAttributes = CTRunGetAttributes(run) as NSDictionary
        let runFont = runAttributes[kCTFontAttributeName] as! CTFont // swiftlint:disable:this force_cast
        // CoreText falls back to another font when the glyph is missing.
        guard glyph != 0, CTFontCopyPostScriptName(runFont) == CTFontCopyPostScriptName(font) else { return nil }
        return (glyph, runFont)
    }

    /// Whether the bundled font of the style has a glyph for this icon.
    public func hasGlyph(variant: GMD.Variant = .default) -> Bool {
        shapedGlyph(in: GMD.ctFont(size: 24, variant: variant)) != nil
    }

    /// Draws the icon centered in `rect`, as large as fits. Material Symbols are square, so the icon fills
    /// a square `rect` like it does on the web.
    ///
    /// - Parameter flipped: pass `true` for a top-left origin context (UIKit), `false` for CoreGraphics.
    public func draw(in context: CGContext, rect: CGRect, variant: GMD.Variant = .default, color: CGColor, flipped: Bool) {
        let side = min(rect.width, rect.height)
        guard side > 0, let (glyph, font) = shapedGlyph(in: GMD.ctFont(size: side, variant: variant)) else { return }
        var glyphs = [glyph]
        var advance = CGSize.zero
        CTFontGetAdvancesForGlyphs(font, .horizontal, &glyphs, &advance, 1)
        let ascent = CTFontGetAscent(font)
        let descent = CTFontGetDescent(font)
        let x = rect.minX + (rect.width - advance.width) / 2
        let bottom = (rect.height - (ascent + descent)) / 2 + descent

        context.saveGState()
        if flipped {
            context.translateBy(x: 0, y: rect.maxY)
            context.scaleBy(x: 1, y: -1)
            context.translateBy(x: 0, y: -rect.minY)
        }
        context.setFillColor(color)
        var position = CGPoint(x: x, y: rect.minY + bottom)
        CTFontDrawGlyphs(font, &glyphs, &position, 1, context)
        context.restoreGState()
    }

    /// Renders the icon to a bitmap.
    ///
    /// - Parameters:
    ///   - size: size in points; the bitmap is `size × scale` pixels.
    ///   - variant: style, fill and weight.
    ///   - color: glyph color.
    ///   - backgroundColor: fills the whole image when set.
    ///   - scale: pixels per point.
    public func cgImage(
        size: CGSize,
        variant: GMD.Variant = .default,
        color: CGColor,
        backgroundColor: CGColor? = nil,
        scale: CGFloat = 3
    ) -> CGImage? {
        let width = Int((size.width * scale).rounded(.up))
        let height = Int((size.height * scale).rounded(.up))
        guard width > 0, height > 0,
              let space = CGColorSpace(name: CGColorSpace.sRGB),
              let context = CGContext(data: nil, width: width, height: height, bitsPerComponent: 8, bytesPerRow: 0,
                                      space: space, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)
        else { return nil }
        context.scaleBy(x: scale, y: scale)
        let rect = CGRect(origin: .zero, size: size)
        if let backgroundColor {
            context.setFillColor(backgroundColor)
            context.fill(rect)
        }
        draw(in: context, rect: rect, variant: variant, color: color, flipped: false)
        return context.makeImage()
    }

    /// Finds the icon from a one glyph string and a font name, for example a label's text and font.
    init?(text: String?, fontName: String?) {
        guard let text, let fontName, fontName.hasPrefix("MaterialSymbols"),
              let scalar = text.unicodeScalars.first, text.unicodeScalars.count == 1 else { return nil }
        self.init(codepoint: scalar.value)
    }
}
