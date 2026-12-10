# Graph Report - LvoqShow  (2026-12-10)

## Corpus Check
- 170 files · ~86,509 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 11 file(s) not represented in the graph (top: (none) 2, .xcstrings 2, .pro 2)

## Summary
- 3235 nodes · 7814 edges · 187 communities (123 shown, 64 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 667 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `76dca892`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- .resolveAssetID
- LyricTheme
- Entry
- TextFrameEditorCanvas
- LyricEditorView
- .resolvedMetrics
- LyricSlide
- AppViewModel
- ExternalDisplaySceneCoordinator
- Treatment
- SlideWorkspaceMediaTile
- ZipError
- TestError
- LibraryMorphSearchHeader
- Tier
- TextAnimationAssignment
- LyricsLibraryPanelView
- VideoPlaybackController
- SwiftUI
- BackgroundContentMode
- GlassIconButton
- PresentationFontWeight
- .showPresentation
- TextAnimationTarget
- TextFrameGeometry
- ExplicitLinePresentationText
- .scaleToFit
- .configure
- Identifiable
- DefaultBackgroundSettings
- PlaylistPickerSheet
- SlideTextStyle
- Sendable
- MediaSectionKind
- GlassCircleIcon
- Handle
- TypewriterRevealText
- Foundation
- TextEffectUniforms
- BibleBookInfo
- LibraryPlaylist
- .shadowColor
- ExternalPresentationContainerViewController
- AppSettings
- WorkspaceMediaBundle
- ProPresenterZipInflater.swift
- View
- MetalTextEffectRenderer
- YouTubePlaybackController
- TextAnimationStylePreset
- ClearerAnchorView
- BibleChapterIndex
- BibleXMLDocumentPicker
- TransitionSpeedControl
- LyrioraUITests
- Equatable
- TextAnimationKind
- AppLocalization
- ProTextSegmentView
- ProPresenterZipReader
- .displayName
- Double
- CGSize
- BibleVersionRepository
- ExternalDisplayInfo
- .measureSingleLine
- PresentationTextHorizontalAlignment
- .configure
- Source
- .readImportPayload
- PresentationBackgroundView
- SlideAnimationProfile
- SlideTransitionTextContainer
- GlassMorphAnimation.swift
- PresentationAnimationQuality
- .showPresentation
- SequentialWordTransitionModifier
- SlideTextFrame
- DefaultBackgroundPreset
- CodingKeys
- CenterPanelView
- ViewModifier
- SlideTypographyDirection
- TextStyleSlidePreviewNavigator
- PlaylistMediaPreview
- LibrarySearchHighlight
- ParsedSlideText
- PlaylistGlassModal.swift
- Kind
- PlayerLayerView
- content
- PresentationBackgroundView
- BibleThemeQuickPicker
- LocalFileImageBackground
- MediaAssetKind
- TextAnimationTransform
- VideoPlaybackMode
- AppViewModel.swift
- BibleSlideGridView
- LyricImportParser
- PresentationFontFamily
- TextAnimationEditorSection
- MediaThumbnailView
- DefaultBackgroundSettings
- String
- ProPresenterPresentationParser
- VideoAssetMetadataLoader
- DefaultBackgroundMeshStyle
- PlaylistEditorSheet
- GlassToolbarIconSize
- LyricLanguage
- CLAUDE.md
- .claude/CLAUDE.md
- LyricSlideLivePreview
- AdaptivePresentationText
- TextFrameGeometryTests
- CodingKey
- AppBranding
- .encode
- TextStyleArtDirectionControls
- MetalTextEffectRenderer.swift
- LyricImportError
- SlideGridView
- UIViewController
- HighlightedSearchSnippetText
- Orientation
- BibleSearchEngine
- MetalTextEffectRepresentable
- LyricStyleProfile
- LyricDocument
- CodingKeys
- RichTextSlide
- CodingKeys
- BiblePresentationSheet
- LyricEditorHeaderBar
- BibleVersionIndex
- LyricSlideTag
- MainView
- GlobalStyleEditorContent
- MediaLibraryLayout
- PresentationTextConfiguration
- .makeSlides
- String
- SlideStyleControlsView
- LyricPlaySyncMessageKind
- CodingKeys
- .videoID
- BackgroundFitToolbar
- PresentationBackground
- MacWindowConfigurator
- .saveSettings
- ThemeSavePromptSheet
- WorkspaceCompactLayout.swift
- SlideAttachedMediaCueView
- SlideWorkspaceMissingMediaTile

## God Nodes (most connected - your core abstractions)
1. `AppViewModel` - 244 edges
2. `LyricSlide` - 88 edges
3. `MediaAsset` - 85 edges
4. `TextAnimationKind` - 81 edges
5. `SlideAnimationProfile` - 69 edges
6. `LyricEditorView` - 67 edges
7. `Image` - 62 edges
8. `ExternalDisplayManager` - 51 edges
9. `PresentationTextConfiguration` - 50 edges
10. `GlobalStyleEditorContent` - 49 edges

## Surprising Connections (you probably didn't know these)
- `.selectedTheme` --references--> `LyricTheme`  [INFERRED]
  LvoqShow/Views/Components/ThemePreviewCard.swift → LvoqShow/Models/LyricTheme.swift
- `.body` --calls--> `ThemeMiniPreview`  [INFERRED]
  LvoqShow/Views/Bible/BibleTransitionStyleSection.swift → LvoqShow/Views/Components/ThemePreviewCard.swift
- `.previewBackground` --calls--> `PresentationBackgroundLayer`  [INFERRED]
  LvoqShow/Views/Components/LyricSlideLivePreview.swift → LvoqShow/Views/Components/AppBackgroundView.swift
- `.searchCard` --calls--> `Image`  [INFERRED]
  LvoqShow/Views/Bible/BiblePresentationSheet.swift → LvoqShow/Views/Components/YouTubeEmbedBackgroundView.swift
- `.body` --calls--> `Image`  [INFERRED]
  LvoqShow/Views/Components/GlassPanel.swift → LvoqShow/Views/Components/YouTubeEmbedBackgroundView.swift

## Import Cycles
- None detected.

## Communities (187 total, 64 thin omitted)

### Community 1 - ".resolveAssetID"
Cohesion: 0.15
Nodes (8): CodingKeys, assetID, hideLyrics, kind, projectID, sectionID, ProPresenterMediaLinking, .workspaceHasTimelineContent

### Community 2 - "LyricTheme"
Cohesion: 0.14
Nodes (5): LyricTheme, ThemeRepository, ThemeRepositoryProtocol, .recentBibleThemes, .previewText

### Community 3 - "Entry"
Cohesion: 0.28
Nodes (6): LocalImageCache, BoxedEntry, CacheKey, Entry, .body, .body

### Community 4 - "TextFrameEditorCanvas"
Cohesion: 0.11
Nodes (11): SlideTextBlockPosition, TextFrameEditorCanvas, .body, .editGesture, .guideColor, Interaction, move, resize (+3 more)

### Community 5 - "LyricEditorView"
Cohesion: 0.05
Nodes (36): LyricEditorNavigationOption, .id, lyrics, .systemImage, .title, typography, EditorCard, .cardBackground (+28 more)

### Community 7 - "LyricSlide"
Cohesion: 0.09
Nodes (8): slow, upbeat, LyricSlide, LyricSlideMetadataPreservation, KineticTypographyDirectorTests, .aliveLyric, .longLine, .verse

### Community 8 - "AppViewModel"
Cohesion: 0.04
Nodes (32): AppViewModel, .airSignature, .bibleSlides, .canRestoreImportedSlideBackground, .canRestoreSlideBackgroundCue, .hasControllableVideoBackgroundSelected, .hasCustomBackgroundSelected, .hasVideoBackgroundSelected (+24 more)

### Community 10 - "Treatment"
Cohesion: 0.07
Nodes (30): LyricMotionMood, .displayName, TypographyComposition, contrast, flow, marquee, overlap, poster (+22 more)

### Community 11 - "SlideWorkspaceMediaTile"
Cohesion: 0.21
Nodes (7): SlideWorkspaceMediaThumbnailImage, SlideWorkspaceMediaTile, .body, .kindIcon, .kindLabel, .mediaPreview, SlideWorkspaceMediaVideoThumbnail

### Community 12 - "ZipError"
Cohesion: 0.17
Nodes (11): ImportError, emptyPlaylist, .errorDescription, missingIndex, ZipError, entryTooLarge, .errorDescription, invalidArchive (+3 more)

### Community 13 - "TestError"
Cohesion: 0.13
Nodes (11): MediaRepositoryError, invalidYouTubeLink, MetadataError, cancelled, thumbnailFailed, LocalImageDecoderTests, TestError, failedToCreateContext (+3 more)

### Community 14 - "LibraryMorphSearchHeader"
Cohesion: 0.18
Nodes (7): LibraryMorphSearchHeader, .body, .isSearchActive, .resolvedHorizontalPadding, .resolvedTitleIconSize, .searchSlot, .titleLabel

### Community 15 - "Tier"
Cohesion: 0.21
Nodes (8): LocalImageDecoder, Tier, .maxPixelSize, presentation, thumbnail, .body, .body, .body

### Community 16 - "TextAnimationAssignment"
Cohesion: 0.20
Nodes (7): .preferredEffectSelectionTarget, .preferredTransitionSelectionTarget, SlideTransitionState, .showsPersistentEffects, SlideTransitionTiming, TextAnimationAssignment, .appliesToGroup

### Community 17 - "LyricsLibraryPanelView"
Cohesion: 0.13
Nodes (10): Layout, .trailingControlInset, LyricCardView, .footerShape, .overflowActions, LyricsLibraryPanelView, .deleteAlertBinding, .filteredLyrics (+2 more)

### Community 19 - "SwiftUI"
Cohesion: 0.20
Nodes (5): AppKit, AVFoundation, AVKit, SwiftUI, UIKit

### Community 20 - "BackgroundContentMode"
Cohesion: 0.10
Nodes (18): BackgroundContentMode, auto, fill, fit, .id, .label, landscape, portrait (+10 more)

### Community 21 - "GlassIconButton"
Cohesion: 0.14
Nodes (9): .presentationToolbar, GlassIconButton, .body, Action, Constants, PresentationActionsToolbar, .body, .clearActionsCapsule (+1 more)

### Community 22 - "PresentationFontWeight"
Cohesion: 0.14
Nodes (13): AppSettings, PresentationFontWeight, bold, .id, .label, medium, regular, semibold (+5 more)

### Community 23 - ".showPresentation"
Cohesion: 0.12
Nodes (6): ExternalDisplayManager, .displayMonitorInterval, ExternalPresentationWindow, .canBecomeKey, .canBecomeMain, .isExternalDisplayConnected

### Community 24 - "TextAnimationTarget"
Cohesion: 0.10
Nodes (18): CodingKeys, assignments, effectAssignments, effectFallback, effectIntensity, effectSpeed, fallbackAnimation, transitionAssignments (+10 more)

### Community 25 - "TextFrameGeometry"
Cohesion: 0.20
Nodes (9): TextFrameGeometry, Guide, .id, Metrics, .boxRect, ResizeDraft, SnapCandidate, .body (+1 more)

### Community 26 - "ExplicitLinePresentationText"
Cohesion: 0.12
Nodes (15): .body, .body, EditorAdaptivePresentationText, .displayText, .lines, EditorPreviewSizing, exact, scaledApproximation (+7 more)

### Community 27 - ".scaleToFit"
Cohesion: 0.15
Nodes (8): PresentationLayout, .presentationLayoutCanvasSize, .canvasAspectRatio, .canvasSize, StickyPreviewEditorLayout, .body, .previewSection, .stickyBackground

### Community 28 - ".configure"
Cohesion: 0.16
Nodes (6): VideoSeekRequest, LoopingVideoBackground, .body, LoopingVideoBackgroundRepresentable, Coordinator, LoopingVideoPlayerView

### Community 29 - "Identifiable"
Cohesion: 0.08
Nodes (21): AppLocale, english, .id, .languageCode, .localizedName, portuguese, spanish, AppLocaleCatalog (+13 more)

### Community 30 - "DefaultBackgroundSettings"
Cohesion: 0.15
Nodes (15): DefaultBackgroundSettings, ThemeGalleryView, .body, ThemeMiniPreview, ThemePickerCard, .body, ThemePickerMenu, .body (+7 more)

### Community 31 - "PlaylistPickerSheet"
Cohesion: 0.15
Nodes (8): PlaylistPickerSheet, .createPlaylistCard, .importErrorBinding, .importSuccessBinding, .isSearching, .lyricsOnlyImportBinding, .proPresenterAllowedTypes, .totalItemCount

### Community 32 - "SlideTextStyle"
Cohesion: 0.12
Nodes (11): PresentationTextVerticalAlignment, bottom, center, .id, .label, .swiftUI, top, SlideTextStyle (+3 more)

### Community 33 - "Sendable"
Cohesion: 0.13
Nodes (16): LinkSectionCommand, LyricAirSnapshot, LyricPlaySync, LyricPlaySyncMediaKind, image, video, LyricPlaySyncMessage, LyricSlideCatalog (+8 more)

### Community 34 - "MediaSectionKind"
Cohesion: 0.31
Nodes (5): MediaSectionFramesKey, .defaultValue, MediaSectionKind, images, videos

### Community 35 - "GlassCircleIcon"
Cohesion: 0.15
Nodes (15): GlassCircleIcon, Layout, .collapsedSearchButton, .controlSize, LibraryPanelMetrics, LibrarySearchEmptyState, .body, .body (+7 more)

### Community 36 - "Handle"
Cohesion: 0.12
Nodes (16): Handle, .accessibilityName, bottom, bottomLeading, bottomTrailing, .id, leading, .resizeMode (+8 more)

### Community 37 - "TypewriterRevealText"
Cohesion: 0.21
Nodes (7): TypewriterRevealText, .body, .cursorVisible, .visibleCharacterCount, TypewriterTransitionModifier, .animatableData, View

### Community 38 - "Foundation"
Cohesion: 0.09
Nodes (11): CoreGraphics, Foundation, ImageIO, LvoqShow, PresentationBackgroundPreference, followSlideCue, manual, none (+3 more)

### Community 39 - "TextEffectUniforms"
Cohesion: 0.13
Nodes (10): lyricTextFragment(), lyricTextVertex(), TextEffectUniforms, chromaticStrength, glitchStrength, glowStrength, scanlineStrength, time (+2 more)

### Community 40 - "BibleBookInfo"
Cohesion: 0.20
Nodes (5): BibleBookCatalog, BibleBookInfo, .id, BibleSearchIndex, BibleSearchIndexEntry

### Community 41 - "LibraryPlaylist"
Cohesion: 0.06
Nodes (22): LibraryPlaylist, LibraryPlaylistKind, image, lyric, .systemImage, .title, video, PlaylistRepository (+14 more)

### Community 42 - ".shadowColor"
Cohesion: 0.21
Nodes (6): .body, GlassControlChrome, .foregroundColor, GlassToolbarIconStyle, .expandedSearchField, .themeNameField

### Community 44 - "AppSettings"
Cohesion: 0.13
Nodes (5): LyricRepository, .storageDirectoryURL, LyricRepositoryProtocol, SettingsRepository, SettingsRepositoryProtocol

### Community 45 - "WorkspaceMediaBundle"
Cohesion: 0.29
Nodes (3): WorkspaceMediaBundle, .isEmpty, .totalCount

### Community 47 - "View"
Cohesion: 0.19
Nodes (10): AnimatedPresentationText, .allowsEffectTimelineUpdates, .animatedBody, .kineticWords, .proRenderQuality, .shouldRenderAnimatedContent, .shouldRunEffectTimeline, .widthFill (+2 more)

### Community 49 - "YouTubePlaybackController"
Cohesion: 0.08
Nodes (17): YouTubeMetadataLoader, OEmbedResponse, YouTubePlaybackController, YouTubeEmbedBackgroundView, .body, .playbackRequest, YouTubeEmbedLoader, YouTubeEmbedPlaybackRequest (+9 more)

### Community 50 - "TextAnimationStylePreset"
Cohesion: 0.22
Nodes (3): TextAnimationStylePreset, TextAnimationPresetPicker, .body

### Community 51 - "ClearerAnchorView"
Cohesion: 0.23
Nodes (3): NavigationSplitViewBackgroundClearer, ClearerAnchorView, View

### Community 52 - "BibleChapterIndex"
Cohesion: 0.17
Nodes (6): BibleXMLParser, BibleXMLParserError, .errorDescription, invalidFormat, parseFailed, ParserDelegate

### Community 53 - "BibleXMLDocumentPicker"
Cohesion: 0.15
Nodes (5): BibleImportPresentation, BibleImportRootModifier, BibleXMLDocumentPicker, Coordinator, View

### Community 54 - "TransitionSpeedControl"
Cohesion: 0.20
Nodes (4): .defaultTransitionControls, TransitionSpeedControl, .body, .durationLabel

### Community 55 - "LyrioraUITests"
Cohesion: 0.15
Nodes (4): LyrioraUITests, LyrioraUITestsLaunchTests, .runsForEachTargetApplicationUIConfiguration, XCTest

### Community 56 - "Equatable"
Cohesion: 0.21
Nodes (13): BibleBookIndex, BibleChapterIndex, .verseCount, BiblePresentationSlide, BibleReadingSession, .canGoPreviousInStrip, .previewSlide, BibleSearchHint (+5 more)

### Community 57 - "TextAnimationKind"
Cohesion: 0.04
Nodes (48): TextAnimationKind, assemble, .basicCases, blink, blinkSemiRotate, bounce, chromaticShift, .displayName (+40 more)

### Community 58 - "AppLocalization"
Cohesion: 0.21
Nodes (5): AppLocaleEnvironmentModifier, AppLocalization, .environmentLocale, .resolvedLocale, View

### Community 60 - "ProPresenterZipReader"
Cohesion: 0.17
Nodes (6): ProPresenterZipEntry, ProPresenterZipReader, CentralDirectoryRecord, EndOfCentralDirectory, Zip64EndOfCentralDirectory, Zip64ExtraField

### Community 61 - ".displayName"
Cohesion: 0.29
Nodes (3): PhotosPickerDisplayNameResolver, Photos, PhotosUI

### Community 64 - "CGSize"
Cohesion: 0.15
Nodes (8): BoxFitSizePreferenceKey, ScaledToFitBoxModifier, .scaleAmount, ScaledToFitWidthModifier, .fittedSize, .scaleAmount, View, WidthFitSizePreferenceKey

### Community 65 - "BibleVersionRepository"
Cohesion: 0.09
Nodes (12): BibleVersionManifest, BibleVersionRepository, .importableContentTypes, BibleVersionRepositoryProtocol, String, .nilIfEmpty, BibleVersionDisplayFormatter, .prettyDisplayName (+4 more)

### Community 66 - "ExternalDisplayInfo"
Cohesion: 0.15
Nodes (5): ExternalDisplayInfo, .resolutionDescription, DisplayInfoSheet, .body, .statusDescription

### Community 68 - "PresentationTextHorizontalAlignment"
Cohesion: 0.17
Nodes (9): Alignment, PresentationTextHorizontalAlignment, center, .id, .label, leading, .swiftUI, .textAlignment (+1 more)

### Community 70 - "Source"
Cohesion: 0.40
Nodes (5): Source, liveContainer, liveWindow, sceneCoordinateSpace, screenBounds

### Community 72 - "PresentationBackgroundView"
Cohesion: 0.29
Nodes (4): BlurredBackgroundLayer, .body, BlurredBackgroundModifier, View

### Community 74 - "SlideAnimationProfile"
Cohesion: 0.13
Nodes (7): SlideAnimationProfile, .hasAnimations, .hasPersistentEffects, .hasProPersistentEffects, .hasTransition, .transitionsOnly, .animationResetToolbar

### Community 75 - "SlideTransitionTextContainer"
Cohesion: 0.10
Nodes (13): LyricPlaySyncServer, State, failed, ready, starting, stopped, LyricPlaySyncTransportError, emptyResponse (+5 more)

### Community 79 - "PresentationAnimationQuality"
Cohesion: 0.22
Nodes (7): PresentationAnimationQuality, .effectFrameInterval, live, preview, ProTextRenderQuality, live, preview

### Community 81 - "SequentialWordTransitionModifier"
Cohesion: 0.21
Nodes (6): SequentialWordTransitionModifier, .animatableData, .layoutSegmentIndex, .layoutTotalWords, SlideTransitionModifier, .animatableData

### Community 83 - "DefaultBackgroundPreset"
Cohesion: 0.17
Nodes (9): DefaultBackgroundPreset, daylightWaves, .id, .isAdaptive, .label, meshWaves, morningHaze, twilightWaves (+1 more)

### Community 84 - "CodingKeys"
Cohesion: 0.29
Nodes (7): CodingKeys, linkedSectionID, order, preview, slideID, tag, text

### Community 85 - "CenterPanelView"
Cohesion: 0.24
Nodes (7): CenterPanelView, .body, .slideGridSection, WorkspaceDisplayToolbar, .displayButtonAccessibilityLabel, .iPadPortraitDetailWorkspace, .iPhoneLandscapeDetailWorkspace

### Community 88 - "SlideTypographyDirection"
Cohesion: 0.57
Nodes (3): LineTypographyTreatment, SlideTypographyDirection, WordTypographyPose

### Community 89 - "TextStyleSlidePreviewNavigator"
Cohesion: 0.06
Nodes (38): L10n, App, .displayName, ArtDirection, .cancel, .customStyleNote, .generateHelp, .inspectEmpty (+30 more)

### Community 92 - "PlaylistMediaPreview"
Cohesion: 0.20
Nodes (9): Image, YouTubeThumbnailView, .body, PlaylistImagePreview, .body, PlaylistMediaPreview, .body, PlaylistVideoPreview (+1 more)

### Community 94 - "LibrarySearchHighlight"
Cohesion: 0.30
Nodes (3): LibrarySearch, LibrarySearchHighlight, .body

### Community 95 - "ParsedSlideText"
Cohesion: 0.13
Nodes (8): ParsedSlideText, .isEmpty, .totalWordCount, SlideTextTokenizer, TextAnimationSelectionResolver, .wordCount, .parsedSampleText, .scopeTargets

### Community 96 - "PlaylistGlassModal.swift"
Cohesion: 0.09
Nodes (23): .body, PlaylistGlassColumn, .body, PlaylistGlassEmptyState, .body, PlaylistGlassNameField, .body, PlaylistGlassRowButton (+15 more)

### Community 97 - "Kind"
Cohesion: 0.33
Nodes (6): Kind, blank, lowerThirdLabel, lyrics, mediaFile, other

### Community 98 - "PlayerLayerView"
Cohesion: 0.14
Nodes (5): AVPlayerLayerRepresentable, PlayerLayerView, .layerClass, .playerLayer, AVPlayerViewRepresentable

### Community 99 - "content"
Cohesion: 0.17
Nodes (10): content, .body, GlassCapsuleToolbar, .body, GlassPanel, .body, .panelShape, .body (+2 more)

### Community 100 - "PresentationBackgroundView"
Cohesion: 0.25
Nodes (6): ConfigurableDefaultGradientView, .layerIdentity, .body, PresentationBackgroundView, .backgroundContent, .body

### Community 101 - "BibleThemeQuickPicker"
Cohesion: 0.28
Nodes (4): BibleThemeQuickPicker, .body, BibleTransitionStyleSection, .body

### Community 103 - "MediaAssetKind"
Cohesion: 0.10
Nodes (11): .index, MediaAsset, .listLabel, MediaAssetKind, image, video, MediaIndexEntry, MediaRepository (+3 more)

### Community 104 - "TextAnimationTransform"
Cohesion: 0.36
Nodes (3): AnimatedTextSegmentModifier, TextAnimationTransform, View

### Community 105 - "VideoPlaybackMode"
Cohesion: 0.29
Nodes (5): VideoPlaybackMode, loop, .loopsVideo, playOnce, .toggled

### Community 106 - "AppViewModel.swift"
Cohesion: 0.12
Nodes (8): MacFileImportPanel, PickedImageFile, .transferRepresentation, PickedVideoFile, .transferRepresentation, VideoControlsReveal, Observation, UniformTypeIdentifiers

### Community 108 - "BibleSlideGridView"
Cohesion: 0.12
Nodes (11): BibleSlideGridView, .body, .canGoNext, .header, .slideCounterLabel, .thumbnailWidth, BibleSlideThumbnailView, .borderColor (+3 more)

### Community 109 - "LyricImportParser"
Cohesion: 0.14
Nodes (8): LyricStyleProfile, LyricImportParser, ParsedSections, LyricImportResult, LyricSectionParseResult, MarkdownLyricParser, .activeThemeName, LvoqShowTests

### Community 112 - "PresentationFontFamily"
Cohesion: 0.07
Nodes (27): PresentationFontFamily, americanTypewriter, arial, avenirNext, baskerville, courierNew, didot, futura (+19 more)

### Community 113 - "TextAnimationEditorSection"
Cohesion: 0.13
Nodes (14): TextAnimationEditorSection, .activeEffectKind, .activeTransitionKind, .animationStatusSummary, .body, .effectAssignmentControls, .previewWordCount, .proEffectSection (+6 more)

### Community 114 - "MediaThumbnailView"
Cohesion: 0.06
Nodes (36): MediaLibraryExpandedOverlay, ClipboardLinkReader, .string, ImageLibrarySection, .isPlaylistFiltered, LocalFileThumbnailImage, LocalFileVideoThumbnail, MediaImportContentTypes (+28 more)

### Community 115 - "DefaultBackgroundSettings"
Cohesion: 0.08
Nodes (20): PresentationState, BiblePresentationFooterView, .body, PresentationContentView, .body, .textConfiguration, PresentationPreviewView, .body (+12 more)

### Community 117 - "ProPresenterPresentationParser"
Cohesion: 0.15
Nodes (6): ProPresenterParsedPresentation, .hasImportableContent, ProPresenterPresentationCue, .displayName, ProPresenterPresentationParser, ProPresenterPresentationParserTests

### Community 119 - "VideoAssetMetadataLoader"
Cohesion: 0.21
Nodes (3): VideoAssetMetadataLoader, Metadata, VideoDurationFormatter

### Community 120 - "DefaultBackgroundMeshStyle"
Cohesion: 0.13
Nodes (11): .body, DefaultBackgroundMeshStyle, .colors, daylightWaves, morningHaze, twilightWaves, violetDusk, .wavePoints (+3 more)

### Community 121 - "PlaylistEditorSheet"
Cohesion: 0.14
Nodes (8): LyricGradient, PlaylistEditorSheet, .allItemIDs, .availableItems, .availableSearchPlaceholder, .body, .resolvedPlaylist, .showsMediaPreview

### Community 124 - "GlassToolbarIconSize"
Cohesion: 0.14
Nodes (9): GlassControlBorderModifier, GlassToolbarIconSize, .frameSize, .iconFont, prominent, regular, GlassToolbarMetrics, .controlHeight (+1 more)

### Community 125 - "LyricLanguage"
Cohesion: 0.14
Nodes (6): SlideDetailEditorView, .activeStyle, .animationProfileBinding, .body, .previewAnimationProfile, .resolvedStyleForWordSizing

### Community 128 - "LyricSlideLivePreview"
Cohesion: 0.09
Nodes (17): LyricPreviewBackgroundStyle, borderOnly, settingsDefault, LyricSlideLivePreview, .body, .compactCanvasPreview, .compactHeight, .cornerRadius (+9 more)

### Community 131 - "CodingKey"
Cohesion: 0.33
Nodes (5): CodingKeys, centerX, centerY, isCustomPlacement, widthRatio

### Community 136 - "TextStyleArtDirectionControls"
Cohesion: 0.33
Nodes (3): .artDirectionOverlay, TextStyleArtDirectionControls, .body

### Community 142 - "MetalTextEffectRenderer.swift"
Cohesion: 0.40
Nodes (3): MetalTextEffectSupport, Metal, MetalKit

### Community 143 - "LyricImportError"
Cohesion: 0.40
Nodes (5): LyricImportError, empty, .errorDescription, notText, unsupportedContent

### Community 146 - "SlideGridView"
Cohesion: 0.05
Nodes (29): SlideGridView, .body, .slideGridHeader, .slideZoomControl, .thumbnailWidth, SlideThumbnailView, .body, .textInset (+21 more)

### Community 149 - "Orientation"
Cohesion: 0.67
Nodes (3): Orientation, horizontal, vertical

### Community 169 - "MetalTextEffectRepresentable"
Cohesion: 0.17
Nodes (7): MetalTextEffectParameters, .isActive, TextEffectUniformsMetal, MetalTextEffectContainer, .body, MetalTextEffectRepresentable, ContainerView

### Community 171 - "LyricStyleProfile"
Cohesion: 0.13
Nodes (12): CodingKeys, defaultAnimationProfile, defaultStyle, name, tagStyles, LyricEditorSlideCard, .body, .textConfiguration (+4 more)

### Community 173 - "LyricDocument"
Cohesion: 0.16
Nodes (6): LyricDocument, .attachedMediaCount, .hasAttachedMedia, .previewSnippet, .resolvedAttachedMediaAssetIDs, .slides

### Community 174 - "CodingKeys"
Cohesion: 0.10
Nodes (21): CodingKeys, fontDesign, fontFamily, fontWeight, horizontalAlignment, horizontalPaddingRatio, isAdaptiveScalingEnabled, lineSpacing (+13 more)

### Community 181 - "CodingKeys"
Cohesion: 0.11
Nodes (18): CodingKeys, attachedMediaAssetIDs, colorSeed, createdAt, defaultBackgroundMediaAssetID, id, importedDefaultBackgroundMediaAssetID, language (+10 more)

### Community 182 - "BiblePresentationSheet"
Cohesion: 0.13
Nodes (9): BiblePresentationSheet, .availableVerseCount, .body, .filteredBooks, .hintsSection, .manualPassageCard, .manualReferencePreview, .searchBinding (+1 more)

### Community 183 - "LyricEditorHeaderBar"
Cohesion: 0.22
Nodes (10): LyricEditorChrome, LyricEditorHeaderBar, .body, LyricEditorHeaderButton, .body, LyricEditorNavRow, .body, MacLyricEditorHeaderChrome (+2 more)

### Community 187 - "LyricSlideTag"
Cohesion: 0.08
Nodes (23): LyricSectionSource, LyricLanguage, .displayName, english, .id, spanish, unknown, LyricSlideTag (+15 more)

### Community 189 - "MainView"
Cohesion: 0.11
Nodes (12): ContentView, .body, LvoqShowApp, .body, MainView, .adaptiveWorkspace, .iPadPortraitWorkspace, .iPhoneLandscapeWorkspace (+4 more)

### Community 190 - "GlobalStyleEditorContent"
Cohesion: 0.05
Nodes (29): KeyboardDismissal, SlideContent, SlideTransitionTextContainer, .body, .effectiveWordCount, .enterAnimation, .enterDuration, .transitionState (+21 more)

### Community 191 - "MediaLibraryLayout"
Cohesion: 0.19
Nodes (5): MediaLibraryLayout, .expandedGridColumns, .overlayPopTransition, .overlayScrimTransition, .expandedThumbSize

### Community 192 - "PresentationTextConfiguration"
Cohesion: 0.16
Nodes (5): PresentationTextConfiguration, .contentAlignment, SlideTextStyle, .emptyLinePlaceholder, .resolvedConfiguration

### Community 196 - "String"
Cohesion: 0.15
Nodes (9): PendingLyricMediaLinks, ProPresenterImportOptions, ProPresenterImportProgress, Phase, lyrics, media, ProPresenterPlaylistImporter, LoadedPresentation (+1 more)

### Community 197 - "SlideStyleControlsView"
Cohesion: 0.13
Nodes (9): WordFontSizeOverride, WordFontSizeResolver, SlideStyleControlsView, .fontSizeBinding, .horizontalMarginBinding, .layoutControls, .shadowControls, .verticalMarginBinding (+1 more)

### Community 200 - "LyricPlaySyncMessageKind"
Cohesion: 0.14
Nodes (14): LyricPlaySyncMessageKind, airFrame, catalogRequest, catalogResponse, error, linkSection, linkSectionAck, mediaCatalogRequest (+6 more)

### Community 205 - "CodingKeys"
Cohesion: 0.14
Nodes (14): CodingKeys, animationProfile, backgroundMediaAssetID, id, importedBackgroundMediaAssetID, order, proPresenterLabel, simplePlaySectionID (+6 more)

### Community 209 - ".videoID"
Cohesion: 0.16
Nodes (5): CharacterSet, MediaDisplayName, YouTubeLinkParser, .embedOrigin, .body

### Community 210 - "BackgroundFitToolbar"
Cohesion: 0.20
Nodes (10): BackgroundFitBadgeLabel, .body, BackgroundFitToggleLabel, .body, BackgroundFitToolbar, .body, Constants, .expandedOptions (+2 more)

### Community 215 - "PresentationBackground"
Cohesion: 0.11
Nodes (13): PresentationBackground, .isYouTube, AppBackgroundAnimation, .transition, AppBackgroundView, .body, .layerIdentity, .shellBackground (+5 more)

### Community 234 - ".saveSettings"
Cohesion: 0.23
Nodes (8): DefaultBackgroundPresetPreview, .body, DefaultBackgroundPreviewCard, .body, SettingsSheet, .defaultBackgroundSection, .languagePickerSelection, .lyricsLibrarySection

### Community 235 - "ThemeSavePromptSheet"
Cohesion: 0.25
Nodes (3): ThemeSavePromptSheet, .header, .trimmedThemeName

### Community 238 - "WorkspaceCompactLayout.swift"
Cohesion: 0.33
Nodes (5): EnvironmentValues, .workspaceCompactLayout, WorkspaceDevice, .isPad, .isPhone

## Knowledge Gaps
- **641 isolated node(s):** `.displayName`, `.rotateIPhoneTitle`, `.rotateIPhoneBody`, `.languageSection`, `.languageSystem` (+636 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1024 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **64 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AppViewModel` connect `AppViewModel` to `.resolveAssetID`, `LyricTheme`, `LyricEditorView`, `LyricSlide`, `Treatment`, `LyricsLibraryPanelView`, `VideoPlaybackController`, `SlideGridView`, `GlassIconButton`, `.showPresentation`, `.scaleToFit`, `Identifiable`, `PlaylistPickerSheet`, `Sendable`, `Foundation`, `BibleSearchEngine`, `BibleBookInfo`, `LibraryPlaylist`, `AppSettings`, `YouTubePlaybackController`, `BibleXMLDocumentPicker`, `BiblePresentationSheet`, `Equatable`, `BibleVersionIndex`, `LyricSlideTag`, `MainView`, `GlobalStyleEditorContent`, `BibleVersionRepository`, `SlideTransitionTextContainer`, `.showPresentation`, `.videoID`, `CenterPanelView`, `PresentationBackground`, `content`, `MediaAssetKind`, `VideoPlaybackMode`, `AppViewModel.swift`, `.saveSettings`, `BibleSlideGridView`, `LyricImportParser`, `MediaThumbnailView`, `DefaultBackgroundSettings`, `PlaylistEditorSheet`?**
  _High betweenness centrality (0.209) - this node is a cross-community bridge._
- **Are the 19 inferred relationships involving `AppViewModel` (e.g. with `.body` and `LvoqShowApp`) actually correct?**
  _`AppViewModel` has 19 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.displayName`, `.rotateIPhoneTitle`, `.rotateIPhoneBody` to the rest of the system?**
  _641 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `.resolveAssetID` be split into smaller, more focused modules?**
  _Cohesion score 0.14666666666666667 - nodes in this community are weakly interconnected._
- **Why does `SwiftUI` connect `SwiftUI` to `LyricSlideLivePreview`, `AdaptivePresentationText`, `Entry`, `TextFrameEditorCanvas`, `LyricEditorView`, `TextStyleArtDirectionControls`, `SlideWorkspaceMediaTile`, `MetalTextEffectRenderer.swift`, `LyricsLibraryPanelView`, `SlideGridView`, `HighlightedSearchSnippetText`, `GlassIconButton`, `ExplicitLinePresentationText`, `.scaleToFit`, `DefaultBackgroundSettings`, `MediaSectionKind`, `GlassCircleIcon`, `TypewriterRevealText`, `Foundation`, `LibraryPlaylist`, `LyricStyleProfile`, `YouTubePlaybackController`, `TextAnimationStylePreset`, `ClearerAnchorView`, `BibleXMLDocumentPicker`, `BiblePresentationSheet`, `TransitionSpeedControl`, `LyricEditorHeaderBar`, `AppLocalization`, `ProTextSegmentView`, `MainView`, `.displayName`, `GlobalStyleEditorContent`, `CGSize`, `ExternalDisplayInfo`, `SlideStyleControlsView`, `PresentationBackgroundView`, `GlassMorphAnimation.swift`, `BackgroundFitToolbar`, `CenterPanelView`, `ViewModifier`, `PresentationBackground`, `TextStyleSlidePreviewNavigator`, `PlaylistMediaPreview`, `LibrarySearchHighlight`, `PlaylistGlassModal.swift`, `MacWindowConfigurator`, `BibleThemeQuickPicker`, `TextAnimationTransform`, `AppViewModel.swift`, `ThemeSavePromptSheet`, `BibleSlideGridView`, `.saveSettings`, `PresentationFontFamily`, `TextAnimationEditorSection`, `MediaThumbnailView`, `DefaultBackgroundSettings`, `SlideAttachedMediaCueView`, `DefaultBackgroundMeshStyle`, `PlaylistEditorSheet`, `SlideWorkspaceMissingMediaTile`, `GlassToolbarIconSize`, `LyricLanguage`?**
  _High betweenness centrality (0.080) - this node is a cross-community bridge._
- **Are the 30 inferred relationships involving `LyricSlide` (e.g. with `.rebuildAttachedMediaAssetIDs()` and `.refreshAttachedMediaAssetIDs()`) actually correct?**
  _`LyricSlide` has 30 INFERRED edges - model-reasoned connections that need verification._
- **Should `LyricTheme` be split into smaller, more focused modules?**
  _Cohesion score 0.14492753623188406 - nodes in this community are weakly interconnected._