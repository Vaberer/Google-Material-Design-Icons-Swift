import GoogleMaterialDesignIcons
import GoogleMaterialDesignIconsRounded
import SwiftUI
import UIKit

/// SwiftUI and UIKit examples, the same ones as in the README.
struct ExamplesView: View {
    @State private var liked = false

    var body: some View {
        NavigationStack {
            List {
                Section("SwiftUI") {
                    HStack(spacing: 16) {
                        Text(gmd: .home)
                        Text(gmd: .favorite, variant: .filled)
                            .foregroundStyle(.pink)
                        Text(gmd: .settings, size: 28, variant: .init(style: .rounded, weight: .light))
                        Image(gmd: .photoCamera, size: 28)
                            .foregroundStyle(.orange)
                    }

                    Text("Tap \(gmd: .add) to add a note")

                    Label("Settings", gmd: .settings)

                    HStack(spacing: 16) {
                        GMDIconView(.bolt)
                        GMDIconView(.eco)
                        GMDIconView(.localFireDepartment)
                    }
                    .gmdIcon(size: 30, relativeTo: .title, color: .green)
                    .gmdIconFill()

                    Button {
                        liked.toggle()
                    } label: {
                        Label(liked ? "Liked" : "Like", gmd: .favorite, variant: .init(fill: liked))
                    }
                    .foregroundStyle(.pink)
                }

                Section("UIKit") {
                    UIKitExample()
                        .frame(height: 140)
                }
            }
            .navigationTitle("Examples")
        }
    }
}

/// UILabel, UIButton and UIImageView from the UIKit extensions.
private struct UIKitExample: UIViewRepresentable {
    func makeUIView(context: Context) -> UIStackView {
        let label = UILabel()
        label.setGMDText(prefixText: "Made with ", icon: .favorite, postfixText: " in Swift", size: 17,
                         variant: .filled, iconColor: .systemRed)

        let button = UIButton(configuration: .tinted())
        button.configuration?.title = "Send"
        button.configuration?.imagePadding = 6
        button.setGMDIcon(.send, size: 20, variant: .filled)

        let image = UIImageView()
        image.setGMDIcon(.cloudDone, size: 32, variant: .init(style: .rounded, fill: true))
        image.tintColor = .systemBlue

        let stack = UIStackView(arrangedSubviews: [label, button, image])
        stack.axis = .vertical
        stack.alignment = .leading
        stack.spacing = 8
        return stack
    }

    func updateUIView(_ uiView: UIStackView, context: Context) {}
}
