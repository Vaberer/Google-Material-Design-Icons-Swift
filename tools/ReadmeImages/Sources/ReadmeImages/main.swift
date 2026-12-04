// Renders resources/banner-{light,dark}.png (1280×640, also the social preview) and resources/swiftui-{light,dark}.png.

import AppKit
import GoogleMaterialDesignIcons
import GoogleMaterialDesignIconsRounded
import GoogleMaterialDesignIconsSharp
import SwiftUI

struct Palette {
    let dark: Bool
    var bg: Color { dark ? Color(red: 0.05, green: 0.07, blue: 0.09) : Color(red: 0.97, green: 0.97, blue: 0.98) }
    var card: Color { dark ? Color(red: 0.09, green: 0.11, blue: 0.14) : .white }
    var stroke: Color { dark ? Color.white.opacity(0.08) : Color.black.opacity(0.07) }
    var text: Color { dark ? Color(white: 0.94) : Color(white: 0.1) }
    var secondary: Color { dark ? Color(white: 0.62) : Color(white: 0.4) }
    var icon: Color { dark ? Color(white: 0.85) : Color(white: 0.18) }
    // Google colors
    let blue = Color(red: 0.26, green: 0.52, blue: 0.96)
    let red = Color(red: 0.92, green: 0.26, blue: 0.21)
    let yellow = Color(red: 0.98, green: 0.74, blue: 0.02)
    let green = Color(red: 0.20, green: 0.66, blue: 0.33)
}

/// Icon, variant, color index (0 plain, 1 blue, 2 red, 3 yellow, 4 green).
let gridIcons: [(GMD.Icon, GMD.Variant, Int)] = [
    (.home, .default, 0), (.search, .default, 0), (.favorite, .filled, 2), (.star, .filled, 3), (.notifications, .default, 0), (.settings, .default, 0),
    (.code, .default, 1), (.photoCamera, .init(style: .rounded), 0), (.cloud, .default, 0), (.bolt, .filled, 3), (.send, .default, 0), (.eco, .filled, 4),
    (.coffee, .init(style: .rounded), 0), (.rocketLaunch, .default, 1), (.palette, .default, 0), (.musicNote, .default, 0), (.lock, .init(style: .sharp), 0), (.calendarMonth, .default, 0),
    (.map, .default, 0), (.chat, .init(style: .rounded), 0), (.shoppingCart, .default, 0), (.autoAwesome, .filled, 1), (.person, .default, 0), (.check, .default, 4),
]

struct Banner: View {
    let p: Palette
    func color(_ index: Int) -> Color { [p.icon, p.blue, p.red, p.yellow, p.green][index] }
    var body: some View {
        HStack(spacing: 56) {
            VStack(alignment: .leading, spacing: 22) {
                Text(gmd: .interests, size: 44, variant: .filled)
                    .foregroundStyle(.white)
                    .frame(width: 76, height: 76)
                    .background(LinearGradient(colors: [p.blue, Color(red: 0.4, green: 0.3, blue: 0.95)],
                                               startPoint: .topLeading, endPoint: .bottomTrailing),
                                in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                Text("Material Design\nIcons Swift")
                    .font(.system(size: 56, weight: .bold, design: .rounded))
                    .foregroundStyle(p.text)
                    .lineSpacing(-4)
                Text("Google Material Symbols for SwiftUI and UIKit.\nType-safe, generated, Swift 6.")
                    .font(.system(size: 26, weight: .regular))
                    .foregroundStyle(p.secondary)
                    .lineSpacing(6)
                HStack(spacing: 10) {
                    chip("4,304 icons"); chip("3 styles · fill · 7 weights"); chip("Swift 6")
                }
                .padding(.top, 6)
            }
            .frame(width: 600, alignment: .leading)

            let columns = Array(repeating: GridItem(.fixed(64), spacing: 14), count: 6)
            LazyVGrid(columns: columns, spacing: 14) {
                ForEach(Array(gridIcons.enumerated()), id: \.offset) { _, item in
                    Text(gmd: item.0, size: 32, variant: item.1)
                        .foregroundStyle(color(item.2))
                        .frame(width: 64, height: 64)
                        .background(p.card, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                        .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(p.stroke))
                }
            }
            .frame(width: 470)
        }
        .padding(.horizontal, 70)
        .frame(width: 1280, height: 640)
        .background(p.bg)
    }
    func chip(_ s: String) -> some View {
        Text(s).font(.system(size: 17, weight: .medium)).foregroundStyle(p.text)
            .padding(.horizontal, 14).padding(.vertical, 8)
            .background(p.card, in: Capsule()).overlay(Capsule().stroke(p.stroke))
    }
}

struct CodeLine: View {
    let p: Palette; let parts: [(String, Color)]
    var body: some View {
        parts.reduce(Text("")) { $0 + Text($1.0).foregroundColor($1.1) }
            .font(.system(size: 19, design: .monospaced))
    }
}

struct Showcase: View {
    let p: Palette
    var kw: Color { p.dark ? Color(red: 0.99, green: 0.47, blue: 0.66) : Color(red: 0.66, green: 0.05, blue: 0.57) }
    var ty: Color { p.dark ? Color(red: 0.55, green: 0.8, blue: 1) : Color(red: 0.11, green: 0.36, blue: 0.62) }
    var st: Color { p.dark ? Color(red: 0.99, green: 0.55, blue: 0.4) : Color(red: 0.77, green: 0.1, blue: 0.09) }
    var body: some View {
        let rows: [([(String, Color)], AnyView)] = [
            ([("Text", ty), ("(gmd: .home)", p.text)],
             AnyView(Text(gmd: .home, size: 30).foregroundStyle(p.text))),
            ([("Text", ty), ("(gmd: .favorite, variant: .", p.text), ("filled", kw), (")", p.text)],
             AnyView(Text(gmd: .favorite, size: 30, variant: .filled).foregroundStyle(p.red))),
            ([("Label", ty), ("(", p.text), ("\"Settings\"", st), (", gmd: .settings)", p.text)],
             AnyView(Label("Settings", gmd: .settings).font(.system(size: 22)).foregroundStyle(p.text))),
            ([("Text", ty), ("(", p.text), ("\"Tap \\(gmd: .add) to add a note\"", st), (")", p.text)],
             AnyView(Text("Tap \(gmd: .add, size: 22) to add a note").font(.system(size: 22)).foregroundStyle(p.text))),
            ([("GMDIconView", ty), ("(.bolt).", p.text), ("gmdIconWeight", ty), ("(.", p.text), ("thin", kw), ("…", p.text), ("bold", kw), (")", p.text)],
             AnyView(HStack(spacing: 10) {
                 ForEach([GMD.Weight.thin, .light, .regular, .semibold, .bold], id: \.self) { weight in
                     GMDIconView(.bolt).gmdIconWeight(weight)
                 }
             }.gmdIcon(size: 30, color: p.yellow))),
            ([("GMDIconView", ty), ("(.eco).", p.text), ("gmdIconVariant", ty), ("(.init(style: .", p.text), ("rounded", kw), ("))", p.text)],
             AnyView(HStack(spacing: 14) {
                 GMDIconView(.eco).gmdIconVariant(.init(style: .outlined))
                 GMDIconView(.eco).gmdIconVariant(.init(style: .rounded))
                 GMDIconView(.eco).gmdIconVariant(.init(style: .sharp))
                 GMDIconView(.eco).gmdIconVariant(.init(style: .rounded, fill: true))
             }.gmdIcon(size: 30, color: p.green))),
        ]
        VStack(spacing: 0) {
            ForEach(Array(rows.enumerated()), id: \.offset) { i, row in
                HStack {
                    CodeLine(p: p, parts: row.0).frame(width: 760, alignment: .leading)
                    Spacer()
                    row.1.frame(width: 300, alignment: .leading)
                }
                .padding(.horizontal, 32).frame(height: 76)
                if i < rows.count - 1 { Rectangle().fill(p.stroke).frame(height: 1) }
            }
        }
        .background(p.card, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(p.stroke))
        .padding(4)
        .frame(width: 1152)
    }
}

@MainActor func save(_ view: some View, _ name: String) {
    let r = ImageRenderer(content: view); r.scale = 2
    let rep = NSBitmapImageRep(cgImage: r.cgImage!)
    try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: CommandLine.arguments[1] + "/" + name))
}
await MainActor.run {
    for dark in [false, true] {
        let p = Palette(dark: dark)
        save(Banner(p: p), "banner-\(dark ? "dark" : "light").png")
        save(Showcase(p: p), "swiftui-\(dark ? "dark" : "light").png")
    }
}
