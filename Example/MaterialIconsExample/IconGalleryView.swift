import GoogleMaterialDesignIcons
import GoogleMaterialDesignIconsRounded
import GoogleMaterialDesignIconsSharp
import SwiftUI

/// All icons, searchable by name, in the style, fill and weight you pick.
struct IconGalleryView: View {
    @State private var style: GMD.Style = .outlined
    @State private var fill = false
    @State private var weight: GMD.Weight = .regular
    @State private var query = ""
    @State private var selected: GMD.Icon?

    private var variant: GMD.Variant { GMD.Variant(style: style, fill: fill, weight: weight) }

    private var icons: [GMD.Icon] {
        guard !query.isEmpty else { return GMD.Icon.allCases }
        let words = query.lowercased().replacingOccurrences(of: " ", with: "_")
        return GMD.Icon.allCases.filter { $0.name.contains(words) }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 12) {
                    Picker("Style", selection: $style) {
                        ForEach([GMD.Style.outlined, .rounded, .sharp], id: \.self) { Text($0.name.capitalized).tag($0) }
                    }
                    .pickerStyle(.segmented)
                    HStack {
                        Toggle("Fill", isOn: $fill).fixedSize()
                        Spacer()
                        Picker("Weight", selection: $weight) {
                            ForEach(GMD.Weight.allCases, id: \.self) { Text("\($0.rawValue)").tag($0) }
                        }
                    }
                }
                .padding(.horizontal)

                LazyVGrid(columns: [GridItem(.adaptive(minimum: 72), spacing: 12)], spacing: 16) {
                    ForEach(icons, id: \.self) { icon in
                        Button { selected = icon } label: {
                            VStack(spacing: 6) {
                                GMDIconView(icon)
                                    .frame(height: 32)
                                Text(icon.name)
                                    .font(.caption2)
                                    .lineLimit(2)
                                    .multilineTextAlignment(.center)
                                    .foregroundStyle(.secondary)
                            }
                            .frame(maxWidth: .infinity, minHeight: 72)
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel(icon.label)
                    }
                }
                .gmdIcon(size: 28, color: .primary)
                .gmdIconVariant(variant)
                .padding()
            }
            .navigationTitle("Material Symbols")
            .searchable(text: $query, prompt: "Search \(GMD.Icon.allCases.count) icons")
            .sheet(item: $selected) { icon in
                IconDetailView(icon: icon, variant: variant)
                    .presentationDetents([.medium])
            }
        }
    }
}

extension GMD.Icon: @retroactive Identifiable {
    public var id: String { rawValue }
}

private struct IconDetailView: View {
    let icon: GMD.Icon
    let variant: GMD.Variant

    private var swiftName: String {
        let parts = icon.name.split(separator: "_")
        let name = parts.enumerated().map { $0.offset == 0 ? String($0.element) : $0.element.prefix(1).uppercased() + $0.element.dropFirst() }.joined()
        return name.first!.isNumber ? "_" + name : name
    }

    private var variantCode: String {
        var parts: [String] = []
        if variant.style != .outlined { parts.append("style: .\(variant.style.name)") }
        if variant.fill { parts.append("fill: true") }
        if variant.weight != .regular { parts.append("weight: .\(variant.weight)") }
        return parts.isEmpty ? "" : ", variant: .init(\(parts.joined(separator: ", ")))"
    }

    var body: some View {
        VStack(spacing: 20) {
            Text(gmd: icon, size: 72, variant: variant)
                .foregroundStyle(.tint)
            Text(icon.label).font(.title2.bold())
            VStack(alignment: .leading, spacing: 8) {
                Text("Text(gmd: .\(swiftName)\(variantCode))")
                Text("UIImage.gmd(.\(swiftName)\(variantCode))")
                Text("GMD.Icon(name: \"\(icon.name)\")")
            }
            .font(.system(.footnote, design: .monospaced))
            .textSelection(.enabled)
            .padding()
            .background(.quaternary, in: RoundedRectangle(cornerRadius: 12))
            Text(String(format: "U+%04X", icon.codepoint))
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}
