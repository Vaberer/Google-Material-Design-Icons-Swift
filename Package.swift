// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Google-Material-Design-Icons-Swift",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
        .tvOS(.v15),
        .visionOS(.v1),
    ],
    products: [
        // Outlined style, icons, UIKit and SwiftUI API.
        .library(name: "GoogleMaterialDesignIcons", targets: ["GoogleMaterialDesignIcons"]),
        // Optional styles: each adds one font (3 to 4 MB) to the app.
        .library(name: "GoogleMaterialDesignIconsRounded", targets: ["GoogleMaterialDesignIconsRounded"]),
        .library(name: "GoogleMaterialDesignIconsSharp", targets: ["GoogleMaterialDesignIconsSharp"]),
    ],
    targets: [
        .target(
            name: "GoogleMaterialDesignIcons",
            resources: [
                .copy("Resources/MaterialSymbolsOutlined.ttf"),
                .copy("Resources/LICENSE-MaterialSymbols.txt"),
            ]
        ),
        .target(
            name: "GoogleMaterialDesignIconsRounded",
            dependencies: ["GoogleMaterialDesignIcons"],
            resources: [
                .copy("Resources/MaterialSymbolsRounded.ttf"),
                .copy("Resources/LICENSE-MaterialSymbols.txt"),
            ]
        ),
        .target(
            name: "GoogleMaterialDesignIconsSharp",
            dependencies: ["GoogleMaterialDesignIcons"],
            resources: [
                .copy("Resources/MaterialSymbolsSharp.ttf"),
                .copy("Resources/LICENSE-MaterialSymbols.txt"),
            ]
        ),
        .testTarget(
            name: "GoogleMaterialDesignIconsTests",
            dependencies: [
                "GoogleMaterialDesignIcons",
                "GoogleMaterialDesignIconsRounded",
                "GoogleMaterialDesignIconsSharp",
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)
