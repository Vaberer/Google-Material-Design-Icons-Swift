# Migrating from 1.x to 2.0

1.x was written in Swift 2 for iOS 8 and does not compile with a current Xcode. 2.0 replaces the 2015 Material Icons
font with Google's Material Symbols and the `GMDType` enum with `GMD.Icon`. The 1.x names are still there,
deprecated, so after you fix the Swift 2 syntax your code compiles again and the warnings point to the new API.

## 1. Install

- **Swift Package Manager**: add `https://github.com/Vaberer/Google-Material-Design-Icons-Swift` from `2.0.0` and
  `import GoogleMaterialDesignIcons`.
- **CocoaPods**: the trunk is read-only since December 2, 2026, so install 2.x from the Git tag:
  `pod 'Google-Material-Design-Icons-Swift', :git => 'https://github.com/Vaberer/Google-Material-Design-Icons-Swift.git', :tag => '2.0.0'`.
  The import stays `import Google_Material_Design_Icons_Swift`.
- Remove `GMDIcons.ttf` from your target and from `UIAppFonts` in `Info.plist` if you installed 1.x by hand.
  2.0 registers its fonts itself.
- Minimum versions: iOS 15 and Swift 6 (Xcode 16).

## 2. Icons: `GMDType` → `GMD.Icon`

| 1.x | 2.0 |
|---|---|
| `GMDType.GMDPublic` | `.public` |
| `GMDType.GMD3DRotation` | `._3dRotation` |
| `GMDType.GMDFavorite` (filled) | `.favorite` with `variant: .filled` |
| `GMDType.GMDFavoriteBorder` | `.favorite` (or `.favoriteBorder`, the same glyph) |
| `GMDType.GMDInfoOutline` | `.info` |
| `GMDType.GMDPlayCircleFilled` | `.playCircle` with `variant: .filled` |
| `icon.text` | `icon.text` (not optional any more) |
| `GMDType.count` | `GMD.Icon.allCases.count` |

- Names follow Material Symbols in camelCase: `arrow_back` is `.arrowBack`. Search them on
  [fonts.google.com/icons](https://fonts.google.com/icons) or in the example app.
- **1.x drew filled icons**, Material Symbols are outlined by default. To keep the 1.x look, pass
  `variant: .filled`. The deprecated `GMDType` knows which icons were filled: `GMDType.GMDHome.variant`.
- All 794 icons of 1.x exist in Material Symbols. A few glyphs were redrawn by Google, so some icons look a bit
  different.

## 3. Renamed members

| 1.x | 2.0 |
|---|---|
| `label.GMDIcon = .GMDPublic` | `label.gmdIcon = .public` |
| `label.setGMDIcon(.GMDPublic, iconSize: 30)` | `label.setGMDIcon(.public, size: 30)` |
| `button.setGMDIcon(.GMDPublic, forState: .Normal)` | `button.setGMDIcon(.public)` |
| `button.setGMDIcon(.GMDPublic, iconSize: 35, forState: .Normal)` | `button.setGMDIcon(.public, size: 35, for: .normal)` |
| `barButtonItem.GMDIcon = .GMDPublic` | `barButtonItem.setGMDIcon(.public)` |
| `barButtonItem.setGMDIcon(.GMDPublic, iconSize: 35)` | `barButtonItem.setGMDIcon(.public, size: 35)` |

## 4. Changed behavior

- **`UIButton.setGMDIcon`** sets the button's image (a template that follows `tintColor`) instead of the title in the
  icon font, so it also works with `UIButton.Configuration` and next to a title. For an icon inside the title use
  `setGMDText(prefixText:icon:postfixText:)`.
- **Bar button items** get a template image instead of a title in the icon font. This fixes the vertical offset of
  1.x (#6). The setter is on `UIBarItem`, so it works for tab bar items too (#3); a tab bar item gets the filled icon
  as its selected image.
- **`UILabel.setGMDIcon(_:size:)`** exists now. The 1.x README showed it, but 1.x did not have it (#5).
- `gmdIcon = nil` and `setGMDIcon(nil)` remove the icon. Icons get an accessibility label (`"Arrow back"`).

## 5. New

```swift
Text(gmd: .home)
Text("Tap \(gmd: .add) to add a note")
Label("Settings", gmd: .settings)
Image(gmd: .photoCamera, size: 28)
GMDIconView(.bolt).gmdIcon(size: 30, color: .green).gmdIconFill()
GMD.Variant(style: .rounded, fill: true, weight: .bold)
```

See the [README](README.md#swiftui) for more.
