# Changelog

All notable changes to this project are documented here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and versions follow [Semantic Versioning](https://semver.org).

## [2.0.0] - 2026-12-04

The first release since 2015. See [MIGRATION.md](MIGRATION.md) to upgrade from 1.x.

### Added
- Google Material Symbols: 4,304 icons in `GMD.Icon` (#4), generated from the official code points of google/material-design-icons by `tools/generate.py`, with a CI check that the generated code and fonts are current.
- Styles outlined, rounded and sharp; rounded and sharp are optional products and subspecs.
- Fill and seven weights with `GMD.Variant`, through named instances added to the variable fonts.
- SwiftUI: `Text(gmd:)`, `Image(gmd:)`, `Label(_:gmd:)`, `GMDIconView`, `.gmdIcon(size:relativeTo:color:)`, `.gmdIconVariant(_:)`, `.gmdIconFill(_:)`, `.gmdIconWeight(_:)`, `Font.materialSymbols`, icons in localized text.
- UIKit: `UIImage(gmd:size:)`, `UIImage.gmd(_:)`, `NSAttributedString.gmd`, `UILabel.setGMDIcon(_:size:)` (#5), `setGMDText`, `UIButton.setGMDIcon` (also with `UIButton.Configuration`), `UIImageView.setGMDIcon`.
- `setGMDIcon` on `UIBarItem`, so tab bar items work too (#3); tab bar items get the filled icon when selected.
- VoiceOver labels, Dynamic Type in SwiftUI.
- Swift Package Manager, macOS, tvOS and visionOS.
- Tests with Swift Testing, GitHub Actions, SwiftUI example app.

### Changed
- Swift 6 with strict concurrency, iOS 15 minimum.
- Bar button items use a template image instead of a title in the icon font, which fixes the vertical offset (#6).
- `UIButton.setGMDIcon` sets the image instead of the title.
- The podspec declares its Swift version (#9).

### Deprecated
- `GMDType` and the 1.x members that take it. They map all 794 icons of 1.x to Material Symbols, filled like 1.x drew them.

### Removed
- The 2015 Material Icons font `GMDIcons.ttf`.
- New versions on the CocoaPods trunk, which is read-only since December 2, 2026. Use the Git tag (see README).

## [1.0.1] - 2015-09-30

Last 1.x release: Swift 2, Material Icons, CocoaPods.

[2.0.0]: https://github.com/Vaberer/Google-Material-Design-Icons-Swift/releases/tag/2.0.0
[1.0.1]: https://github.com/Vaberer/Google-Material-Design-Icons-Swift/releases/tag/1.0.1
