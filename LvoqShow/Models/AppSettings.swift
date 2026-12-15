//
//  AppSettings.swift
//  Lyriora
//

import Foundation

struct AppSettings: Codable, Equatable, Sendable {
    var externalDisplay: PresentationTextSettings
    var preview: PresentationTextSettings
    var defaultBackground: DefaultBackgroundSettings
    var backgroundContentMode: BackgroundContentMode
    /// When true, SimplePlay can still connect but the app ignores automatic slide triggers.
    var isSimplePlayManualMode: Bool
    var biblePresentation: BiblePresentationSettings
    /// Thumbnail scale factor for slide grid previews (desktop).
    var slideThumbnailSize: Double
    /// When `nil`, the app follows the system language (`AppLocale` still defines supported overrides).
    var uiLanguageCode: String?
    /// Passage and edition along the bottom of a Bible slide, in the preview and on the external display.
    var showsBibleCitation: Bool
    /// Center of the citation, as fractions of the canvas. The standard place is bottom-center.
    var bibleCitationPlacement: BibleCitationPlacement

    static let `default` = AppSettings(
        externalDisplay: .externalDefault,
        preview: .previewDefault,
        defaultBackground: .default,
        backgroundContentMode: .fill,
        isSimplePlayManualMode: false,
        biblePresentation: .default,
        slideThumbnailSize: 1,
        uiLanguageCode: nil,
        showsBibleCitation: true,
        bibleCitationPlacement: .standard
    )

    init(
        externalDisplay: PresentationTextSettings,
        preview: PresentationTextSettings,
        defaultBackground: DefaultBackgroundSettings,
        backgroundContentMode: BackgroundContentMode = .fill,
        isSimplePlayManualMode: Bool = false,
        biblePresentation: BiblePresentationSettings = .default,
        slideThumbnailSize: Double = 1,
        uiLanguageCode: String? = nil,
        showsBibleCitation: Bool = true,
        bibleCitationPlacement: BibleCitationPlacement = .standard
    ) {
        self.externalDisplay = externalDisplay
        self.preview = preview
        self.defaultBackground = defaultBackground
        self.backgroundContentMode = backgroundContentMode
        self.isSimplePlayManualMode = isSimplePlayManualMode
        self.biblePresentation = biblePresentation
        self.slideThumbnailSize = slideThumbnailSize
        self.uiLanguageCode = uiLanguageCode
        self.showsBibleCitation = showsBibleCitation
        self.bibleCitationPlacement = bibleCitationPlacement.clamped()
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        externalDisplay = try container.decode(PresentationTextSettings.self, forKey: .externalDisplay)
        preview = try container.decode(PresentationTextSettings.self, forKey: .preview)
        defaultBackground = try container.decodeIfPresent(
            DefaultBackgroundSettings.self,
            forKey: .defaultBackground
        ) ?? .default
        backgroundContentMode = try container.decodeIfPresent(
            BackgroundContentMode.self,
            forKey: .backgroundContentMode
        ) ?? .fill
        isSimplePlayManualMode = try container.decodeIfPresent(Bool.self, forKey: .isSimplePlayManualMode) ?? false
        biblePresentation = try container.decodeIfPresent(
            BiblePresentationSettings.self,
            forKey: .biblePresentation
        ) ?? .default
        slideThumbnailSize = try container.decodeIfPresent(Double.self, forKey: .slideThumbnailSize) ?? 1
        uiLanguageCode = try container.decodeIfPresent(String.self, forKey: .uiLanguageCode)
        if let code = uiLanguageCode, AppLocale(rawValue: code) == nil {
            uiLanguageCode = nil
        }
        showsBibleCitation = try container.decodeIfPresent(Bool.self, forKey: .showsBibleCitation) ?? true
        bibleCitationPlacement = (
            try container.decodeIfPresent(BibleCitationPlacement.self, forKey: .bibleCitationPlacement) ?? .standard
        ).clamped()
    }
}

/// Where the Bible passage and edition sit on the canvas. Coordinates are fractions of the width and height.
struct BibleCitationPlacement: Codable, Equatable, Sendable {
    var centerX: Double
    var centerY: Double

    static let standard = BibleCitationPlacement(centerX: 0.5, centerY: 0.9)

    var isStandard: Bool {
        abs(centerX - Self.standard.centerX) < 0.001 && abs(centerY - Self.standard.centerY) < 0.001
    }

    func clamped() -> BibleCitationPlacement {
        BibleCitationPlacement(
            centerX: min(0.94, max(0.06, centerX)),
            centerY: min(0.94, max(0.06, centerY))
        )
    }
}

struct PresentationTextSettings: Codable, Equatable, Sendable {
    var isAdaptiveScalingEnabled: Bool
    var minFontSize: Double
    var maxFontSize: Double
    var fontWeight: PresentationFontWeight
    var paddingRatio: Double

    static let externalDefault = PresentationTextSettings(
        isAdaptiveScalingEnabled: true,
        minFontSize: 12,
        maxFontSize: 40,
        fontWeight: .bold,
        paddingRatio: 0.06
    )

    static let previewDefault = PresentationTextSettings(
        isAdaptiveScalingEnabled: true,
        minFontSize: 10,
        maxFontSize: 28,
        fontWeight: .semibold,
        paddingRatio: 0.08
    )
}

enum PresentationFontWeight: String, Codable, CaseIterable, Identifiable, Sendable {
    case regular
    case medium
    case semibold
    case bold

    var id: String { rawValue }

    var label: String {
        switch self {
        case .regular: L10n.TextStyle.weightRegular
        case .medium: L10n.TextStyle.weightMedium
        case .semibold: L10n.TextStyle.weightSemibold
        case .bold: L10n.TextStyle.weightBold
        }
    }
}
