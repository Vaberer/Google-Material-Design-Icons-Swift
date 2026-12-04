# Google Material Design Icons Swift

[![CI](https://github.com/Vaberer/Google-Material-Design-Icons-Swift/actions/workflows/ci.yml/badge.svg)](https://github.com/Vaberer/Google-Material-Design-Icons-Swift/actions/workflows/ci.yml)
![Swift 6](https://img.shields.io/badge/Swift-6-orange.svg)
![Platforms](https://img.shields.io/badge/platforms-iOS%2015%20%7C%20macOS%2012%20%7C%20tvOS%2015%20%7C%20visionOS-blue.svg)
![SPM](https://img.shields.io/badge/SPM-compatible-brightgreen.svg)
![CocoaPods](https://img.shields.io/badge/CocoaPods-2.0.0-brightgreen.svg)

Google's [Material Symbols](https://fonts.google.com/icons) for SwiftUI and UIKit: 4,300+ icons in three styles
(outlined, rounded, sharp), filled or not, in seven weights. Type-safe and autocompleted, in Swift 6 with strict
concurrency.

```swift
Text(gmd: .home)
Text(gmd: .favorite, variant: .filled)
Label("Settings", gmd: .settings)
Text("Tap \(gmd: .add) to add a note")
```

## What's new in 2.0

- **Material Symbols** instead of the 2015 Material Icons font: 4,304 names instead of 794, the icons Google
  updates today.
- **Fill and weight**: `.filled`, `.weight(.bold)`, from thin (100) to bold (700), like SF Symbols. Material uses the
  filled icon for a selected state, and a tab bar item does that for you.
- **Three styles**: outlined in the main product, rounded and sharp as optional products, so your app ships only
  the fonts it uses.
- **SwiftUI**: `Text(gmd:)`, `Image(gmd:)`, `Label(_:gmd:)`, `GMDIconView` with environment modifiers, and icons
  inside localized text. Icons scale with **Dynamic Type**.
- **Swift 6**, strict concurrency, iOS 15+, also macOS 12+, tvOS 15+ and visionOS.
- **Swift Package Manager**, and still CocoaPods.
- **Generated, never edited by hand**: the icon list and the fonts come from the official
  [google/material-design-icons](https://github.com/google/material-design-icons) repository through
  [`tools/generate.py`](tools/generate.py), and CI checks that they are up to date.
- **UIKit extensions** for `UILabel`, `UIButton` (also with `UIButton.Configuration`), `UIBarButtonItem`,
  `UITabBarItem` and `UIImageView`. The 1.x `GMDType` names still compile with deprecation warnings that point to
  the new names. See [MIGRATION.md](MIGRATION.md).
- Icons have **accessibility labels** and follow `tintColor` / `foregroundStyle`.

## Requirements

- Xcode 16 or newer (Swift 6). Tested with Xcode 27.2.
- iOS 15, macOS 12, tvOS 15 or visionOS 1. The UIKit extensions are available where UIKit is.

## Installation

### Swift Package Manager

In Xcode: **File › Add Package Dependencies…**, enter `https://github.com/Vaberer/Google-Material-Design-Icons-Swift`
and add the `GoogleMaterialDesignIcons` product to your target.

Or in `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/Vaberer/Google-Material-Design-Icons-Swift.git", from: "2.0.0"),
],
targets: [
    .target(name: "MyApp", dependencies: [
        .product(name: "GoogleMaterialDesignIcons", package: "Google-Material-Design-Icons-Swift"),
        // Optional, only if you use them:
        .product(name: "GoogleMaterialDesignIconsRounded", package: "Google-Material-Design-Icons-Swift"),
        .product(name: "GoogleMaterialDesignIconsSharp", package: "Google-Material-Design-Icons-Swift"),
    ]),
]
```

```swift
import GoogleMaterialDesignIcons
import GoogleMaterialDesignIconsRounded   // adds GMD.Style.rounded
```

| Product | Adds | App size |
|---|---|---|
| `GoogleMaterialDesignIcons` | icons, SwiftUI and UIKit API, outlined style | about 3.1 MB |
| `GoogleMaterialDesignIconsRounded` | `GMD.Style.rounded` | about 4.2 MB |
| `GoogleMaterialDesignIconsSharp` | `GMD.Style.sharp` | about 2.6 MB |

### CocoaPods

```ruby
pod 'Google-Material-Design-Icons-Swift', '~> 2.0'                  # outlined
pod 'Google-Material-Design-Icons-Swift/Rounded', '~> 2.0'          # optional
pod 'Google-Material-Design-Icons-Swift/Sharp', '~> 2.0'            # optional
```

```swift
import Google_Material_Design_Icons_Swift
```

The CocoaPods trunk announced that it will
[stop accepting new versions](https://blog.cocoapods.org/CocoaPods-Specs-Repo/). Until it does, new versions are
published there too. After that, Swift Package Manager is the way to get updates, or point CocoaPods to the
repository: `pod 'Google-Material-Design-Icons-Swift', :git => 'https://github.com/Vaberer/Google-Material-Design-Icons-Swift.git', :tag => '2.0.0'`.

The fonts are registered automatically the first time you use an icon. There is nothing to add to `Info.plist`.

## Icons

Every icon is a constant of `GMD.Icon`, named like on [fonts.google.com/icons](https://fonts.google.com/icons)
in camelCase:

```swift
let icon: GMD.Icon = .arrowBack          // "arrow_back"
GMD.Icon._3dRotation                     // names that start with a digit get an underscore
GMD.Icon(name: "arrow_back")             // lookup by name, nil if unknown
GMD.Icon.allCases.count                  // 4304
icon.label                               // "Arrow back", the accessibility label
```

### Style, fill and weight

`GMD.Variant` says how an icon is drawn. Every API takes one and defaults to outlined, not filled, regular:

```swift
GMD.Variant()                                    // outlined, regular
GMD.Variant.filled                               // outlined, filled
GMD.Variant.filled.weight(.bold)                 // outlined, filled, bold
GMD.Variant(style: .rounded, weight: .light)     // needs GoogleMaterialDesignIconsRounded
```

Some names are aliases of one glyph: `favorite_border` draws the same heart as `favorite`. Use `fill` to get the
filled heart.

## SwiftUI

```swift
Text(gmd: .home)                                         // 24 pt, scales with Dynamic Type
Text(gmd: .favorite, size: 28, variant: .filled)
    .foregroundStyle(.pink)
Text("Tap \(gmd: .add) to add a note")                   // inside localized text
Label("Settings", gmd: .settings)
Image(gmd: .photoCamera, size: 28)                       // where an Image is required, for example tabItem

HStack {
    GMDIconView(.bolt)
    GMDIconView(.eco)
}
.gmdIcon(size: 30, relativeTo: .title, color: .green)    // size and color of all GMDIconViews inside
.gmdIconFill()                                           // fill, weight or the whole variant
.gmdIconWeight(.semibold)
```

`Font.materialSymbols(size:relativeTo:variant:)` is the font itself, for your own `Text`.

## UIKit

### UIImage

```swift
let image = UIImage(gmd: .home, size: CGSize(width: 30, height: 30), color: .systemBlue)
let template = UIImage.gmd(.settings, size: 24, variant: .filled)   // follows tintColor
```

### UILabel

```swift
label.gmdIcon = .home                                   // keeps the label's point size
label.setGMDIcon(.home, size: 30, variant: .filled)
label.textColor = .systemRed

label.setGMDText(prefixText: "Made with ", icon: .favorite, postfixText: " in Swift",
                 size: 17, variant: .filled, iconColor: .systemRed)
```

### UIButton

```swift
button.setGMDIcon(.send, size: 20, variant: .filled)   // image, also for buttons with a configuration
button.setGMDText(prefixText: "", icon: .send, postfixText: " Send", size: 17)
```

### UIBarButtonItem, UITabBarItem, UIImageView

```swift
navigationItem.rightBarButtonItem = UIBarButtonItem(gmd: .add, primaryAction: UIAction { _ in })
barButtonItem.setGMDIcon(.menu)                         // template image, follows tintColor

tabBarItem = UITabBarItem(title: "Home", gmd: .home)    // filled when selected
tabBarItem.setGMDIcon(.home, filledWhenSelected: true)

imageView.setGMDIcon(.cloudDone, size: 48, variant: .init(style: .rounded, fill: true))
```

## Example app

[`Example/`](Example) is a SwiftUI app with a searchable gallery of all icons, with a picker for style, fill and
weight (tap an icon for the code), and the examples above. Open `Example/MaterialIconsExample.xcodeproj` and run it.
The project is generated with [XcodeGen](https://github.com/yonaskolb/XcodeGen) from `Example/project.yml`.

## Updating Material Symbols

The icon list and the fonts are generated, never edited by hand:

```bash
tools/update-material-symbols.sh            # latest commit of google/material-design-icons
tools/update-material-symbols.sh 10ecc14…   # a given commit
```

Google does not tag releases of Material Symbols, so the generated code records the commit it comes from. The
script downloads the variable fonts and their `.codepoints` files at that commit and runs
[`tools/generate.py`](tools/generate.py) with the pinned [fontTools](https://github.com/fonttools/fonttools). The
generator:

1. reads the icon names and code points from the official `.codepoints` files,
2. makes each font about 70 % smaller by pinning the grade and optical size axes (fill and weight stay),
3. adds a named font instance for every weight with and without fill (`MaterialSymbolsOutlined-BoldFill`), so the
   fonts work with `UIFont(name:size:)` and SwiftUI's `Font.custom(_:size:relativeTo:)`, Dynamic Type included,
4. writes `Sources/GoogleMaterialDesignIcons/Generated`.

CI runs it again and fails if the result differs from the repository.

## Migrating from 1.x

1.x was written in Swift 2 and does not compile with a current Xcode. 2.0 keeps the 1.x names: `GMDType` and the
old methods are still there, deprecated, and map the 794 icons of 1.x to Material Symbols, filled like 1.x drew
them (`.GMDPublic` → `.public`, `.GMDStarBorder` → `.starBorder`). Fix the warnings one by one, or read
[MIGRATION.md](MIGRATION.md).

## Licenses

- **Google-Material-Design-Icons-Swift** (the Swift code): [MIT](LICENSE), © 2015–2026 Patrik Vaberer.
- **Material Symbols** by Google: [Apache License 2.0](Sources/GoogleMaterialDesignIcons/Resources/LICENSE-MaterialSymbols.txt),
  also included in the package and the pod. The bundled fonts are modified as described in
  [Updating Material Symbols](#updating-material-symbols) (axes pinned, named instances added).

This project is not affiliated with or endorsed by Google.

## Author

Patrik Vaberer · [LinkedIn](https://www.linkedin.com/in/vaberer) · [GitHub](https://github.com/Vaberer)

Version 2.0 was modernized with the help of [Claude Code](https://claude.com/claude-code).
