#if canImport(UIKit)
import SwiftUI
import Testing
import UIKit
@testable import GoogleMaterialDesignIcons
import GoogleMaterialDesignIconsRounded

/// The code from README.md and MIGRATION.md, so the documentation keeps compiling.
@MainActor
@Suite("README examples")
struct ReadmeExamplesTests {

    @Test func swiftUIExamples() {
        let views: [any View] = [
            Text(gmd: .home),
            Text(gmd: .favorite, variant: .filled),
            Label("Settings", gmd: .settings),
            Text("Tap \(gmd: .add) to add a note"),
            Text(gmd: .favorite, size: 28, variant: .filled).foregroundStyle(.pink),
            Image(gmd: .photoCamera, size: 28),
            HStack {
                GMDIconView(.bolt)
                GMDIconView(.eco)
            }
            .gmdIcon(size: 30, relativeTo: .title, color: .green)
            .gmdIconFill()
            .gmdIconWeight(.semibold),
            GMDIconView(.bolt).gmdIcon(size: 30, color: .green).gmdIconFill(),
            Text(GMD.Icon.home.text).font(.materialSymbols(size: 20, relativeTo: .body, variant: .default)),
            Text(GMD.Icon.home.text).font(Font.materialSymbols(size: 20, variant: .filled)),
        ]
        #expect(views.count == 10)
    }

    @Test func iconExamples() {
        let icon: GMD.Icon = .arrowBack
        #expect(icon.name == "arrow_back")
        #expect(GMD.Icon._3dRotation.name == "3d_rotation")
        #expect(GMD.Icon(name: "arrow_back") == icon)
        #expect(GMD.Icon.allCases.count == 4304)
        #expect(icon.label == "Arrow back")

        let variants: [GMD.Variant] = [
            GMD.Variant(),
            GMD.Variant.filled,
            GMD.Variant.filled.weight(.bold),
            GMD.Variant(style: .rounded, weight: .light),
            GMD.Variant(style: .rounded, fill: true, weight: .bold),
        ]
        #expect(Set(variants).count == 5)
    }

    @Test func uiKitExamples() {
        _ = UIImage(gmd: .home, size: CGSize(width: 30, height: 30), color: .systemBlue)
        _ = UIImage.gmd(.settings, size: 24, variant: .filled)
        _ = UIImage(gmd: .home, size: CGSize(width: 30, height: 30), variant: .filled, color: .white, backgroundColor: .black)
        _ = UIImage.gmd(.settings, size: 24, variant: .init(style: .rounded))
        let headerImageView = UIImageView()
        headerImageView.image = .gmd(.notifications, size: 24)

        let label = UILabel()
        label.gmdIcon = .home
        label.setGMDIcon(.home, size: 30, variant: .filled)
        label.textColor = .systemRed
        label.setGMDText(prefixText: "Made with ", icon: .favorite, postfixText: " in Swift",
                         size: 17, variant: .filled, iconColor: .systemRed)
        label.setGMDText(prefixText: "Made with ", icon: .favorite, postfixText: " in Swift",
                         size: 17, iconSize: 22, variant: .filled, iconColor: .systemRed)
        label.setGMDText(prefixText: "Made with ", icon: .favorite, postfixText: " in Swift", size: 17, variant: .filled)
        label.gmdIcon = nil

        let button = UIButton()
        button.setGMDIcon(.send, size: 20, variant: .filled)
        button.setGMDText(prefixText: "", icon: .send, postfixText: " Send", size: 17)
        button.setGMDIcon(.public)
        button.setGMDIcon(.public, size: 35, for: .normal)
        button.setGMDIcon(.send)
        button.setGMDIcon(.send, size: 28, variant: .filled, for: .normal)
        button.setGMDIcon(nil)

        let navigationItem = UINavigationItem()
        navigationItem.rightBarButtonItem = UIBarButtonItem(gmd: .add, primaryAction: UIAction { _ in })
        let barButtonItem = UIBarButtonItem()
        barButtonItem.setGMDIcon(.menu)
        barButtonItem.setGMDIcon(.public, size: 35)
        _ = UIBarButtonItem(gmd: .menu, target: nil, action: #selector(UIResponder.becomeFirstResponder))

        var tabBarItem = UITabBarItem(title: "Home", gmd: .home)
        tabBarItem = UITabBarItem()
        tabBarItem.setGMDIcon(.home, filledWhenSelected: true)

        let imageView = UIImageView()
        imageView.setGMDIcon(.cloudDone, size: 48, variant: .init(style: .rounded, fill: true))
        #expect(imageView.image != nil)
    }
}
#endif
