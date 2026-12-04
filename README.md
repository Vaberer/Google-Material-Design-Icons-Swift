<picture>
  <source media="(prefers-color-scheme: dark)" srcset="resources/banner-dark.png">
  <img alt="Material Design Icons Swift: Google Material Symbols for SwiftUI and UIKit" src="resources/banner-light.png" width="100%">
</picture>

<p align="center">
  <a href="https://github.com/Vaberer/Google-Material-Design-Icons-Swift/actions/workflows/ci.yml"><img alt="CI" src="https://github.com/Vaberer/Google-Material-Design-Icons-Swift/actions/workflows/ci.yml/badge.svg"></a>
  <img alt="Swift 6" src="https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white">
  <img alt="Platforms" src="https://img.shields.io/badge/iOS%2015%20%7C%20macOS%2012%20%7C%20tvOS%2015%20%7C%20visionOS-blue">
  <img alt="Material Symbols" src="https://img.shields.io/badge/Material%20Symbols-4%2C304%20icons-4285F4">
  <a href="LICENSE"><img alt="MIT License" src="https://img.shields.io/badge/license-MIT-lightgrey"></a>
</p>

<p align="center">
  <a href="#installation">Installation</a> ·
  <a href="#swiftui">SwiftUI</a> ·
  <a href="#uikit">UIKit</a> ·
  <a href="#example-app">Example app</a> ·
  <a href="MIGRATION.md">Migrating from 1.x</a>
</p>

All 4,304 [Google Material Symbols](https://fonts.google.com/icons) as type-safe Swift constants, in three styles,
filled or outlined, in seven weights, with SwiftUI views and UIKit extensions. Autocomplete finds every icon,
the compiler catches typos, and the fonts register themselves.

```swift
import GoogleMaterialDesignIcons

Text(gmd: .home)
Text(gmd: .favorite, variant: .filled)
Label("Settings", gmd: .settings)
Text("Tap \(gmd: .add) to add a note")
```

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="resources/swiftui-dark.png">
  <img alt="SwiftUI code next to the icons it renders" src="resources/swiftui-light.png" width="100%">
</picture>

## Features

- **Every Material Symbol, type-safe**: `GMD.Icon`, named like on fonts.google.com/icons.
- **Style, fill and weight**: outlined, rounded or sharp, filled or not, thin (100) to bold (700), like SF Symbols.
- **SwiftUI**: `Text(gmd:)`, `Image(gmd:)`, `Label(_:gmd:)`, `GMDIconView`, icons inside localized text.
- **UIKit**: images, labels, buttons (also with `UIButton.Configuration`), bar and tab bar items, image views.
- **Accessible**: every icon has a VoiceOver label and scales with Dynamic Type.
- **Swift 6** with strict concurrency, no dependencies, no `Info.plist` setup.
- **Always current**: the icon list and the fonts are generated from Google's repository, and CI checks them.

## Installation

### Swift Package Manager

In Xcode choose **File › Add Package Dependencies…** and enter:

```
https://github.com/Vaberer/Google-Material-Design-Icons-Swift
```

Or add it to `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/Vaberer/Google-Material-Design-Icons-Swift.git", from: "2.0.0"),
],
targets: [
    .target(name: "MyApp", dependencies: [
        .product(name: "GoogleMaterialDesignIcons", package: "Google-Material-Design-Icons-Swift"),
    ]),
]
```

Each style is one font. Outlined comes with the main product; add rounded or sharp only if you use them:

| Product | Adds | App size |
|---|---|---|
| `GoogleMaterialDesignIcons` | icons, SwiftUI and UIKit API, `.outlined` | 3.1 MB |
| `GoogleMaterialDesignIconsRounded` | `GMD.Style.rounded` | 4.2 MB |
| `GoogleMaterialDesignIconsSharp` | `GMD.Style.sharp` | 2.6 MB |

| Requirement | Version |
|---|---|
| Xcode | 16 or newer (Swift 6), tested with 27.2 |
| iOS / iPadOS | 15+ |
| macOS | 12+ (SwiftUI) |
| tvOS | 15+ |
| visionOS | 1+ |

### CocoaPods

> [!NOTE]
> The CocoaPods trunk became [read-only on December 2, 2026](https://blog.cocoapods.org/CocoaPods-Specs-Repo/)
> and ends at 1.0.1. Install 2.x from the Git tag, or switch to Swift Package Manager.

```ruby
pod 'Google-Material-Design-Icons-Swift',
    :git => 'https://github.com/Vaberer/Google-Material-Design-Icons-Swift.git',
    :tag => '2.0.0'
```

Rounded and sharp are the subspecs `Google-Material-Design-Icons-Swift/Rounded` and `/Sharp`.
With CocoaPods the module is `Google_Material_Design_Icons_Swift`.

## Icons

An icon is a constant of `GMD.Icon`: the Material Symbols name in camelCase. A `GMD.Variant` says how it is
drawn, and every API takes both.

| Material Symbols | Swift |
|---|---|
| `home` | `.home` |
| `arrow_back` | `.arrowBack` |
| `3d_rotation` | `._3dRotation` (names that start with a digit get an underscore) |
| `favorite`, filled | `.favorite` with `variant: .filled` |
| `settings`, rounded, bold | `.settings` with `variant: .init(style: .rounded, weight: .bold)` |

```swift
let icon: GMD.Icon = .arrowBack
icon.label                                     // "Arrow back", the VoiceOver label
GMD.Icon(name: "arrow_back")                   // from a string
GMD.Icon.allCases                              // all 4,304

GMD.Variant.filled.weight(.semibold)           // outlined, filled, semibold
GMD.Variant(style: .rounded, fill: true)       // needs GoogleMaterialDesignIconsRounded
```

Some names are aliases of one glyph: `favorite_border` draws the same heart as `favorite`. Use `fill` for the
filled one. Find icons on [fonts.google.com/icons](https://fonts.google.com/icons) or in the [example app](#example-app).

## SwiftUI

An icon is text, so it takes the foreground style and scales with Dynamic Type.

```swift
Text(gmd: .home)
Text(gmd: .favorite, size: 28, variant: .filled)
    .foregroundStyle(.pink)

// Inside text, also localized
Text("Tap \(gmd: .add) to add a note")

Label("Settings", gmd: .settings)

// Size, color, fill and weight for a group of icons
HStack {
    GMDIconView(.bolt)
    GMDIconView(.eco)
}
.gmdIcon(size: 30, relativeTo: .title, color: .green)
.gmdIconFill()
.gmdIconWeight(.semibold)

// Where an Image is required, for example a tab item: a template image
Image(gmd: .photoCamera, size: 28)

// The font itself
Font.materialSymbols(size: 20, variant: .filled)
```

## UIKit

```swift
imageView.image = .gmd(.notifications, size: 24)        // template image, follows tintColor

label.gmdIcon = .home
label.setGMDText(prefixText: "Made with ", icon: .favorite, postfixText: " in Swift", size: 17, variant: .filled)

button.setGMDIcon(.send, size: 20, variant: .filled)
navigationItem.rightBarButtonItem = UIBarButtonItem(gmd: .add, primaryAction: UIAction { _ in })
tabBarItem = UITabBarItem(title: "Home", gmd: .home)    // filled when selected
```

<details>
<summary><b>UIImage</b>: size, colors, template</summary>

```swift
UIImage(gmd: .home, size: CGSize(width: 30, height: 30), color: .systemBlue)
UIImage(gmd: .home, size: CGSize(width: 30, height: 30), variant: .filled, color: .white, backgroundColor: .black)

// Square template image that follows tintColor
UIImage.gmd(.settings, size: 24, variant: .init(style: .rounded))
```
</details>

<details>
<summary><b>UILabel</b> and <b>UIButton</b>: icon, text with icon, colors</summary>

```swift
label.gmdIcon = .home                                   // keeps the label's point size
label.gmdIcon = nil                                     // remove the icon
label.setGMDIcon(.home, size: 30, variant: .filled)

// Text with an icon. The icon is centered on the text, and it can have its own color.
label.setGMDText(prefixText: "Made with ", icon: .favorite, postfixText: " in Swift",
                 size: 17, iconSize: 22, variant: .filled, iconColor: .systemRed)

button.setGMDIcon(.send)                                // image, also with UIButton.Configuration
button.setGMDIcon(.send, size: 28, variant: .filled, for: .normal)
button.setGMDIcon(nil)                                  // remove the icon
button.setGMDText(prefixText: "", icon: .send, postfixText: " Send", size: 17)
```
</details>

<details>
<summary><b>Bars and image views</b>: UIBarButtonItem, UITabBarItem, UIImageView</summary>

```swift
UIBarButtonItem(gmd: .menu, target: self, action: #selector(openMenu))
barButtonItem.setGMDIcon(.menu)                         // template image, follows tintColor

UITabBarItem(title: "Home", gmd: .home)                 // outlined, filled when selected
tabBarItem.setGMDIcon(.home, filledWhenSelected: true)  // works on any UIBarItem

imageView.setGMDIcon(.cloudDone, size: 48, variant: .init(style: .rounded, fill: true))
```
</details>

## Example app

[`Example/`](Example) is a SwiftUI app with a searchable gallery of every icon, with pickers for style, fill
and weight (tap an icon for its code), and the examples from this README.
Open `Example/MaterialIconsExample.xcodeproj` and run it.

## Migrating from 1.x

> [!TIP]
> 1.x code compiles again once the Swift 2 syntax is fixed. Each deprecation warning names the replacement.

<details>
<summary><b>The most common changes</b></summary>

| 1.x | 2.0 |
|---|---|
| `GMDType.GMDPublic` | `.public` |
| `GMDType.GMD3DRotation` | `._3dRotation` |
| `GMDType.GMDFavorite` (filled) | `.favorite` with `variant: .filled` |
| `label.GMDIcon = …` | `label.gmdIcon = …` |
| `button.setGMDIcon(.GMDPublic, forState: .Normal)` | `button.setGMDIcon(.public)` |
| `pod 'Google-Material-Design-Icons-Swift', '~> 1.0'` | Swift Package Manager, or CocoaPods from the Git tag |

1.x drew filled icons, Material Symbols are outlined by default: pass `variant: .filled` to keep the old look.
All 794 icons of 1.x are mapped. Full guide: [MIGRATION.md](MIGRATION.md).
</details>

## Updating Material Symbols

The icon list and the fonts are generated, never edited by hand:

```bash
tools/update-material-symbols.sh            # latest commit of google/material-design-icons
tools/update-material-symbols.sh 10ecc14…   # a given commit
```

Google does not tag Material Symbols releases, so the generated code records the commit it comes from. The script
downloads the variable fonts and their `.codepoints` files and runs [`tools/generate.py`](tools/generate.py) with a
pinned [fontTools](https://github.com/fonttools/fonttools), which:

1. reads the icon names and code points from the official `.codepoints` files,
2. makes each font about 70 % smaller by pinning the grade and optical size axes (fill and weight stay),
3. adds a named instance for every weight with and without fill (`MaterialSymbolsOutlined-BoldFill`), so the fonts
   work with `UIFont(name:size:)` and `Font.custom(_:size:relativeTo:)`, Dynamic Type included,
4. writes [`Sources/GoogleMaterialDesignIcons/Generated`](Sources/GoogleMaterialDesignIcons/Generated).

CI runs it again and fails if anything differs.

## Contributing

Issues and pull requests are welcome. Run the tests with `swift test` (macOS) or
`xcodebuild test -scheme Google-Material-Design-Icons-Swift-Package -destination 'platform=iOS Simulator,name=iPhone 17'`.
Changes to the icon list go into [`tools/generate.py`](tools/generate.py), not into the generated files.
The README images are rendered with SwiftUI by [`tools/ReadmeImages`](tools/ReadmeImages):
`swift run --package-path tools/ReadmeImages ReadmeImages resources`.
See [CHANGELOG.md](CHANGELOG.md) for the release history.

## License

- **Google-Material-Design-Icons-Swift** (the Swift code): [MIT](LICENSE), © 2015–2026 Patrik Vaberer.
- **Material Symbols** by Google: [Apache License 2.0](Sources/GoogleMaterialDesignIcons/Resources/LICENSE-MaterialSymbols.txt),
  shipped with each font. The bundled fonts are modified as described in
  [Updating Material Symbols](#updating-material-symbols), and the fonts say so in their name table.

Material Symbols and Material Design are by Google. This project is not affiliated with or endorsed by Google.

## Author

Made by [Patrik Vaberer](https://www.linkedin.com/in/vaberer). Version 2.0 was modernized with
[Claude Code](https://claude.com/claude-code).
