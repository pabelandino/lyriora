//
//  DefaultBackgroundPreset.swift
//  Lyriora
//

import Foundation
import SwiftUI
#if os(macOS)
import AppKit
#elseif os(iOS)
import UIKit
#endif

enum DefaultBackgroundPreset: String, Codable, CaseIterable, Identifiable, Sendable {
    case meshWaves
    case twilightWaves
    case daylightWaves
    case violetDusk
    case morningHaze

    var id: String { rawValue }

    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        let raw = try container.decode(String.self)

        switch raw {
        case "meshWaves", "twilightWaves", "daylightWaves", "violetDusk", "morningHaze":
            guard let preset = DefaultBackgroundPreset(rawValue: raw) else {
                self = .meshWaves
                return
            }
            self = preset
        case "oceanBlue", "midnightBlue", "cobaltFade", "arcticGlow", "deepNavy":
            self = .meshWaves
        default:
            self = .meshWaves
        }
    }

    var label: String {
        switch self {
        case .meshWaves: AppLocalization.text("Mesh Waves")
        case .twilightWaves: AppLocalization.text("Twilight Waves")
        case .daylightWaves: AppLocalization.text("Daylight Waves")
        case .violetDusk: AppLocalization.text("Violet Dusk")
        case .morningHaze: AppLocalization.text("Morning Haze")
        }
    }

    var isAdaptive: Bool {
        self == .meshWaves
    }

    /// The same bundled photo is used in light and dark mode.
    func imageName(for scheme: ColorScheme) -> String {
        _ = scheme
        return "DefaultBackgroundLight"
    }

    func resolvedStyle(for colorScheme: ColorScheme) -> DefaultBackgroundMeshStyle {
        switch self {
        case .meshWaves:
            colorScheme == .dark ? .twilightWaves : .daylightWaves
        case .twilightWaves:
            .twilightWaves
        case .daylightWaves:
            .daylightWaves
        case .violetDusk:
            .violetDusk
        case .morningHaze:
            .morningHaze
        }
    }
}

enum DefaultBackgroundMeshStyle: Sendable {
    case twilightWaves
    case daylightWaves
    case violetDusk
    case morningHaze

    var wavePoints: [SIMD2<Float>] {
        [
            SIMD2(0.00, 0.00), SIMD2(0.50, 0.04), SIMD2(1.00, 0.00),
            SIMD2(0.02, 0.48), SIMD2(0.58, 0.42), SIMD2(0.98, 0.54),
            SIMD2(0.00, 1.00), SIMD2(0.44, 0.96), SIMD2(1.00, 1.00)
        ]
    }

    var colors: [Color] {
        switch self {
        case .twilightWaves:
            [
                Color(red: 0.11, green: 0.03, blue: 0.24),
                Color(red: 0.05, green: 0.04, blue: 0.18),
                Color(red: 0.03, green: 0.03, blue: 0.13),
                Color(red: 0.03, green: 0.06, blue: 0.22),
                Color(red: 0.20, green: 0.06, blue: 0.30),
                Color(red: 0.32, green: 0.05, blue: 0.22),
                Color(red: 0.02, green: 0.04, blue: 0.15),
                Color(red: 0.12, green: 0.07, blue: 0.30),
                Color(red: 0.26, green: 0.04, blue: 0.18)
            ]
        case .violetDusk:
            [
                Color(red: 0.13, green: 0.03, blue: 0.26),
                Color(red: 0.06, green: 0.03, blue: 0.16),
                Color(red: 0.03, green: 0.02, blue: 0.11),
                Color(red: 0.05, green: 0.05, blue: 0.20),
                Color(red: 0.28, green: 0.06, blue: 0.36),
                Color(red: 0.40, green: 0.04, blue: 0.26),
                Color(red: 0.02, green: 0.03, blue: 0.14),
                Color(red: 0.16, green: 0.06, blue: 0.38),
                Color(red: 0.32, green: 0.03, blue: 0.22)
            ]
        case .daylightWaves:
            [
                Color(red: 0.30, green: 0.66, blue: 0.97),
                Color(red: 1.00, green: 1.00, blue: 1.00),
                Color(red: 0.40, green: 0.74, blue: 0.99),
                Color(red: 0.88, green: 0.96, blue: 1.00),
                Color(red: 1.00, green: 1.00, blue: 1.00),
                Color(red: 0.46, green: 0.78, blue: 1.00),
                Color(red: 0.36, green: 0.70, blue: 0.98),
                Color(red: 1.00, green: 1.00, blue: 1.00),
                Color(red: 0.44, green: 0.76, blue: 0.99)
            ]
        case .morningHaze:
            [
                Color(red: 0.38, green: 0.72, blue: 0.99),
                Color(red: 1.00, green: 1.00, blue: 1.00),
                Color(red: 0.48, green: 0.78, blue: 1.00),
                Color(red: 0.92, green: 0.98, blue: 1.00),
                Color(red: 1.00, green: 1.00, blue: 1.00),
                Color(red: 0.52, green: 0.82, blue: 1.00),
                Color(red: 0.42, green: 0.74, blue: 0.99),
                Color(red: 1.00, green: 1.00, blue: 1.00),
                Color(red: 0.50, green: 0.80, blue: 1.00)
            ]
        }
    }
}

struct DefaultBackgroundSettings: Codable, Equatable, Sendable {
    var preset: DefaultBackgroundPreset
    var blurRadius: Double
    var overlayOpacity: Double
    /// Library image chosen in Settings. Nil keeps the bundled Pexels photo.
    var customImageAssetID: UUID?
    var customImageFileName: String?

    static let `default` = DefaultBackgroundSettings(
        preset: .meshWaves,
        blurRadius: 0,
        overlayOpacity: 0.50
    )

    /// Public Pexels page for the bundled photo. The credit link opens this URL.
    static let bundledPhotoPageURL = URL(
        string: "https://www.pexels.com/photo/blurry-image-of-a-brownish-background-1242348/"
    )

    /// Old installs stored the previous default blur. Keep a custom choice, but
    /// show the new photo clearly when the saved values were only the old defaults.
    private static let legacyDefaultBlurRadius = 72.0
    private static let legacyDefaultOverlayOpacity = 0.32
    /// The photo shipped with a light overlay that left the bright side hard to read.
    private static let previousPhotoOverlayOpacity = 0.10

    var usesBundledPhoto: Bool {
        customImageAssetID == nil || customImageFileName == nil
    }

    var showsPhotoCredit: Bool {
        guard let customImageURL else { return true }
        return !FileManager.default.fileExists(atPath: customImageURL.path)
    }

    var customImageURL: URL? {
        guard let customImageFileName, !customImageFileName.isEmpty else { return nil }
        let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first
        return documents?
            .appendingPathComponent("Media", isDirectory: true)
            .appendingPathComponent(MediaAssetKind.image.rawValue, isDirectory: true)
            .appendingPathComponent(customImageFileName)
    }

    init(
        preset: DefaultBackgroundPreset,
        blurRadius: Double,
        overlayOpacity: Double,
        customImageAssetID: UUID? = nil,
        customImageFileName: String? = nil
    ) {
        self.preset = preset
        self.blurRadius = blurRadius
        self.overlayOpacity = overlayOpacity
        self.customImageAssetID = customImageAssetID
        self.customImageFileName = customImageFileName
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        preset = try container.decodeIfPresent(DefaultBackgroundPreset.self, forKey: .preset) ?? .meshWaves
        blurRadius = try container.decodeIfPresent(Double.self, forKey: .blurRadius) ?? Self.default.blurRadius
        overlayOpacity = try container.decodeIfPresent(Double.self, forKey: .overlayOpacity) ?? Self.default.overlayOpacity
        customImageAssetID = try container.decodeIfPresent(UUID.self, forKey: .customImageAssetID)
        customImageFileName = try container.decodeIfPresent(String.self, forKey: .customImageFileName)
        if usesBundledPhoto,
           blurRadius == Self.legacyDefaultBlurRadius,
           abs(overlayOpacity - Self.legacyDefaultOverlayOpacity) < 0.001 {
            blurRadius = Self.default.blurRadius
            overlayOpacity = Self.default.overlayOpacity
        } else if usesBundledPhoto,
                  blurRadius == Self.default.blurRadius,
                  abs(overlayOpacity - Self.previousPhotoOverlayOpacity) < 0.001 {
            overlayOpacity = Self.default.overlayOpacity
        }
    }

    private enum CodingKeys: String, CodingKey {
        case preset, blurRadius, overlayOpacity, customImageAssetID, customImageFileName
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(preset, forKey: .preset)
        try container.encode(blurRadius, forKey: .blurRadius)
        try container.encode(overlayOpacity, forKey: .overlayOpacity)
        try container.encodeIfPresent(customImageAssetID, forKey: .customImageAssetID)
        try container.encodeIfPresent(customImageFileName, forKey: .customImageFileName)
    }

    mutating func useBundledPhoto() {
        customImageAssetID = nil
        customImageFileName = nil
    }

    mutating func useLibraryImage(_ asset: MediaAsset) {
        customImageAssetID = asset.id
        customImageFileName = asset.fileName
    }
}

struct ConfigurableDefaultGradientView: View {
    let settings: DefaultBackgroundSettings
    @Environment(\.colorScheme) private var colorScheme
    /// The window trait. SwiftUI's color scheme inside this layer can stay dark
    /// after the window is already light, which kept the dark photo on screen.
    @State private var windowScheme: ColorScheme?

    private var scheme: ColorScheme {
        windowScheme ?? colorScheme
    }

    var body: some View {
        DefaultBackgroundMeshView(settings: settings, scheme: scheme)
            .background {
                WindowAppearanceProbe { reported in
                    if windowScheme != reported {
                        windowScheme = reported
                    }
                }
            }
    }
}

struct DefaultBackgroundMeshView: View {
    var settings: DefaultBackgroundSettings = .default
    var preset: DefaultBackgroundPreset = .meshWaves
    let scheme: ColorScheme

    init(settings: DefaultBackgroundSettings, scheme: ColorScheme) {
        self.settings = settings
        self.preset = settings.preset
        self.scheme = scheme
    }

    init(preset: DefaultBackgroundPreset, scheme: ColorScheme) {
        self.settings = DefaultBackgroundSettings(
            preset: preset,
            blurRadius: DefaultBackgroundSettings.default.blurRadius,
            overlayOpacity: DefaultBackgroundSettings.default.overlayOpacity
        )
        self.preset = preset
        self.scheme = scheme
    }

    var body: some View {
        if let url = settings.customImageURL,
           FileManager.default.fileExists(atPath: url.path) {
            DefaultBackgroundFilePhoto(url: url)
        } else {
            // Light and dark share the same bundled photo.
            DefaultBackgroundPhoto(name: preset.imageName(for: scheme))
        }
    }
}

/// Fills the proposed size so a missing layout pass cannot leave the previous art visible.
private struct DefaultBackgroundPhoto: View {
    let name: String

    var body: some View {
        Color.clear
            .overlay {
                Image(name)
                    .resizable()
                    .renderingMode(.original)
                    .scaledToFill()
            }
            .clipped()
    }
}

private struct DefaultBackgroundFilePhoto: View {
    let url: URL
    @State private var image: Image?

    var body: some View {
        Color.clear
            .overlay {
                if let image {
                    image
                        .resizable()
                        .scaledToFill()
                } else {
                    DefaultBackgroundPhoto(name: "DefaultBackgroundLight")
                }
            }
            .clipped()
            .task(id: url) {
                image = LocalFileImageBackground.loadImage(from: url)
            }
    }
}

/// Reads the hosting window's appearance so the default photo follows light and dark
/// even when SwiftUI's `colorScheme` environment does not.
private struct WindowAppearanceProbe: View {
    var onChange: (ColorScheme) -> Void

    var body: some View {
        #if os(macOS)
        MacWindowAppearanceProbe(onChange: onChange)
        #elseif os(iOS)
        IOSWindowAppearanceProbe(onChange: onChange)
        #else
        Color.clear
            .onAppear { onChange(.light) }
        #endif
    }
}

#if os(macOS)
private struct MacWindowAppearanceProbe: NSViewRepresentable {
    var onChange: (ColorScheme) -> Void

    func makeNSView(context: Context) -> ProbeView {
        let view = ProbeView()
        view.onChange = onChange
        return view
    }

    func updateNSView(_ nsView: ProbeView, context: Context) {
        nsView.onChange = onChange
        DispatchQueue.main.async { nsView.publish() }
    }

    final class ProbeView: NSView {
        var onChange: ((ColorScheme) -> Void)?

        override func viewDidMoveToWindow() {
            super.viewDidMoveToWindow()
            publish()
        }

        override func viewDidChangeEffectiveAppearance() {
            super.viewDidChangeEffectiveAppearance()
            publish()
        }

        func publish() {
            let appearance = window?.effectiveAppearance ?? effectiveAppearance
            guard let match = appearance.bestMatch(from: [.darkAqua, .aqua]) else { return }
            onChange?(match == .darkAqua ? .dark : .light)
        }
    }
}
#endif

#if os(iOS)
private struct IOSWindowAppearanceProbe: UIViewRepresentable {
    var onChange: (ColorScheme) -> Void

    func makeUIView(context: Context) -> ProbeView {
        let view = ProbeView()
        view.onChange = onChange
        view.isUserInteractionEnabled = false
        view.backgroundColor = .clear
        return view
    }

    func updateUIView(_ uiView: ProbeView, context: Context) {
        uiView.onChange = onChange
        DispatchQueue.main.async { uiView.publish() }
    }

    final class ProbeView: UIView {
        var onChange: ((ColorScheme) -> Void)?

        override func didMoveToWindow() {
            super.didMoveToWindow()
            publish()
        }

        override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
            super.traitCollectionDidChange(previousTraitCollection)
            publish()
        }

        func publish() {
            let style = window?.traitCollection.userInterfaceStyle
                ?? window?.windowScene?.traitCollection.userInterfaceStyle
                ?? traitCollection.userInterfaceStyle
            guard style != .unspecified else { return }
            onChange?(style == .dark ? .dark : .light)
        }
    }
}
#endif

#if DEBUG
#Preview("Twilight Waves") {
    DefaultBackgroundMeshView(preset: .twilightWaves, scheme: .dark)
        .ignoresSafeArea()
}

#Preview("Daylight Waves") {
    DefaultBackgroundMeshView(preset: .daylightWaves, scheme: .light)
        .ignoresSafeArea()
}
#endif
