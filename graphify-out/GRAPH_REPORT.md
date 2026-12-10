# Graph Report - LvoqShow  (2026-12-10)

## Corpus Check
- 178 files · ~91,164 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 11 file(s) not represented in the graph (top: (none) 2, .xcstrings 2, .pro 2)

## Summary
- 3440 nodes · 8269 edges · 188 communities (130 shown, 58 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 679 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `868420d6`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- String
- .resolveAssetID
- .configure
- Entry
- TextFrameEditorCanvas
- LyricEditorView
- .resolvedMetrics
- LyricSlide
- AppViewModel
- ExternalDisplaySceneCoordinator
- Treatment
- SlideWorkspaceMediaTile
- SequentialWordTransitionModifier
- TestError
- SlideGridView
- LocalFileImageBackground
- AppTourStep
- TextAnimationEditorSection
- VideoPlaybackController
- SwiftUI
- PresentationBackgroundPreference
- PlaylistEditorSheet
- MediaThumbnailView
- TextAnimationTarget
- TextFrameGeometry
- ExplicitLinePresentationText
- .scaleToFit
- SlideAnimationProfile
- String
- Handle
- PresentationFontDesign
- Sendable
- LoopingVideoBackgroundRepresentable
- LibraryMorphSearchHeader
- .fileURL
- GlobalStyleEditorContent
- AppTour
- TextEffectUniforms
- PlaylistPickerSheet
- LibraryPlaylist
- TextStyleSlidePreviewNavigator
- ExternalPresentationContainerViewController
- LyricRepository
- .normalize
- YouTubePlaybackController
- View
- .displayText
- LyricEditor
- TextAnimationStylePreset
- PresentationTextHorizontalAlignment
- AppLocale
- BibleXMLDocumentPicker
- LyricDocument
- LyrioraUITests
- .showPresentation
- TextAnimationKind
- BibleVersionIndex
- ProTextSegmentView
- String
- ThemeMiniPreview
- BlurredBackgroundLayer
- IOSLyricSourceSelectionScroller
- .linearGradient
- BibleVersionRepository
- .init
- .measureSingleLine
- TextStyle
- CenterPanelView
- Source
- BibleSearchEngine
- BibleVersionDisplayFormatter
- .makeSlides
- BibleThemeQuickPicker
- SlideTransitionTextContainer
- BackgroundFitToolbar
- LyricsLibraryPanelView
- MediaSectionKind
- DefaultBackgroundPreset
- SlideTextStyle
- MetalTextEffectRenderer
- ThemeRepository
- .range
- CaseIterable
- UniformTypeIdentifiers
- SlideTypographyDirection
- LyricTheme
- LyricPlaySyncMessageKind
- ArtDirection
- SlideDetailEditorView
- SettingsSheet
- CodingKeys
- CodingKey
- ParsedSlideText
- PlaylistEditorSheet
- PlayerLayerView
- BibleXMLParserError
- GlobalStyleEditorView
- ThemePrompt
- DefaultBackgroundSettings
- MediaAssetKind
- CodingKeys
- ProbeView
- WorkspaceMediaBundle
- SlideTextFrame
- BibleSlideGridView
- LyricImportParser
- ProbeView
- DefaultBackgroundMeshStyle
- PresentationFontFamily
- ViewModifier
- UIViewController
- PresentationPreviewView
- AppBranding
- ProPresenterPresentationParser
- AppLocale
- VideoAssetMetadataLoader
- content
- DefaultBackgroundPreset.swift
- AppTourStore
- .videoID
- Equatable
- CLAUDE.md
- .claude/CLAUDE.md
- LyricSlideLivePreview
- AdaptivePresentationText
- Coordinator
- BackgroundContentMode
- DisplayInfoSheet
- BibleSearchIndex
- ZipError
- TransitionSpeedControl
- Foundation
- GlassToolbarIconSize
- GlassIconButton
- ContentView
- .inflateDeflate
- LyricStyleProfile
- TextStyleArtDirectionControls
- TextFrameGeometryTests
- .playbackTime
- ThemeSavePromptSheet
- PlaylistMediaPreview
- LvoqShowApp
- Kind
- .shadowColor
- LyricEditorSlideRail
- CodingKeys
- RichTextSlide
- CodingKeys
- BiblePresentationSheet
- LyricEditorHeaderBar
- LyricSlideTag
- MainView
- MediaLibraryLayout
- PresentationTextConfiguration
- .makeSlides
- SlideStyleControlsView
- DefaultBackgroundSettings
- MacWindowConfigurator
- WorkspaceCompactLayout.swift
- SlideAttachedMediaCueView
- SlideWorkspaceMissingMediaTile

## God Nodes (most connected - your core abstractions)
1. `AppViewModel` - 246 edges
2. `LyricSlide` - 95 edges
3. `MediaAsset` - 85 edges
4. `TextAnimationKind` - 81 edges
5. `LyricEditorView` - 70 edges
6. `SlideAnimationProfile` - 69 edges
7. `Image` - 64 edges
8. `ExternalDisplayManager` - 51 edges
9. `PresentationTextConfiguration` - 49 edges
10. `GlobalStyleEditorContent` - 49 edges

## Surprising Connections (you probably didn't know these)
- `.body` --calls--> `Image`  [INFERRED]
  LvoqShow/Utilities/DefaultBackgroundPreset.swift → LvoqShow/Views/Components/YouTubeEmbedBackgroundView.swift
- `.body` --calls--> `PresentationBackgroundLayer`  [INFERRED]
  LvoqShow/Views/Components/ThemePreviewCard.swift → LvoqShow/Views/Components/AppBackgroundView.swift
- `.searchCard` --calls--> `Image`  [INFERRED]
  LvoqShow/Views/Bible/BiblePresentationSheet.swift → LvoqShow/Views/Components/YouTubeEmbedBackgroundView.swift
- `.body` --calls--> `Image`  [INFERRED]
  LvoqShow/Views/Components/GlassPanel.swift → LvoqShow/Views/Components/YouTubeEmbedBackgroundView.swift
- `.titleLabel` --calls--> `Image`  [INFERRED]
  LvoqShow/Views/Components/LibrarySearchField.swift → LvoqShow/Views/Components/YouTubeEmbedBackgroundView.swift

## Import Cycles
- None detected.

## Communities (188 total, 58 thin omitted)

### Community 0 - "String"
Cohesion: 0.12
Nodes (15): L10n, App, .displayName, Common, .cancel, .ok, .save, Main (+7 more)

### Community 3 - "Entry"
Cohesion: 0.22
Nodes (12): LocalImageCache, BoxedEntry, CacheKey, Entry, .body, .body, .body, Image (+4 more)

### Community 4 - "TextFrameEditorCanvas"
Cohesion: 0.13
Nodes (9): TextFrameEditorCanvas, .editGesture, .guideColor, Interaction, move, resize, .screenScale, .selectionChrome (+1 more)

### Community 5 - "LyricEditorView"
Cohesion: 0.05
Nodes (33): KeyboardDismissal, LyricEditorNavigationOption, .id, lyrics, .systemImage, .title, typography, LyricEditorLifecycleModifier (+25 more)

### Community 7 - "LyricSlide"
Cohesion: 0.12
Nodes (10): .slides, slow, upbeat, LyricSlide, .selectedLyricSlides, .selectedSlide, KineticTypographyDirectorTests, .aliveLyric (+2 more)

### Community 8 - "AppViewModel"
Cohesion: 0.04
Nodes (28): AppViewModel, .airSignature, .bibleSlides, .canRestoreImportedSlideBackground, .canRestoreSlideBackgroundCue, .hasControllableVideoBackgroundSelected, .hasCustomBackgroundSelected, .hasVideoBackgroundSelected (+20 more)

### Community 10 - "Treatment"
Cohesion: 0.10
Nodes (22): LyricMotionMood, .displayName, KineticTypographyDirector, PassStyle, .contrastHeroEntrance, .contrastQuietEntrance, .marqueeEntrance, .posterEntrance (+14 more)

### Community 11 - "SlideWorkspaceMediaTile"
Cohesion: 0.21
Nodes (7): SlideWorkspaceMediaThumbnailImage, SlideWorkspaceMediaTile, .body, .kindIcon, .kindLabel, .mediaPreview, SlideWorkspaceMediaVideoThumbnail

### Community 12 - "SequentialWordTransitionModifier"
Cohesion: 0.08
Nodes (17): AnimatedTextSegmentModifier, SequentialWordTransitionModifier, .animatableData, .layoutSegmentIndex, .layoutTotalWords, SlideTransitionModifier, .animatableData, TextAnimationEffects (+9 more)

### Community 13 - "TestError"
Cohesion: 0.13
Nodes (11): MediaRepositoryError, invalidYouTubeLink, MetadataError, cancelled, thumbnailFailed, LocalImageDecoderTests, TestError, failedToCreateContext (+3 more)

### Community 14 - "SlideGridView"
Cohesion: 0.05
Nodes (30): SlideGridView, .slideGridHeader, .slideZoomControl, .thumbnailWidth, .workspaceHasTimelineContent, SlideThumbnailView, .body, .textInset (+22 more)

### Community 15 - "LocalFileImageBackground"
Cohesion: 0.18
Nodes (6): LocalImageDecoder, Tier, .maxPixelSize, presentation, thumbnail, LocalFileImageBackground

### Community 16 - "AppTourStep"
Cohesion: 0.05
Nodes (33): AppTourAnchorID, bible, clear, display, effects, lyrics, media, preview (+25 more)

### Community 17 - "TextAnimationEditorSection"
Cohesion: 0.15
Nodes (15): TextAnimationEditorSection, .activeEffectKind, .activeTransitionKind, .animationResetToolbar, .animationStatusSummary, .body, .effectAssignmentControls, .previewWordCount (+7 more)

### Community 19 - "SwiftUI"
Cohesion: 0.16
Nodes (6): AppKit, AVFoundation, AVKit, GlassMorphAnimation, SwiftUI, UIKit

### Community 20 - "PresentationBackgroundPreference"
Cohesion: 0.33
Nodes (4): PresentationBackgroundPreference, followSlideCue, manual, none

### Community 21 - "PlaylistEditorSheet"
Cohesion: 0.19
Nodes (8): PlaylistEditorSheet, .allItemIDs, .availableItems, .availableSearchPlaceholder, .body, .filteredAvailableItems, .resolvedPlaylist, .showsMediaPreview

### Community 22 - "MediaThumbnailView"
Cohesion: 0.06
Nodes (41): PlaylistFilterBar, MediaLibraryExpandedOverlay, ClipboardLinkReader, .string, ImageLibrarySection, .body, .filteredAssets, .imageAssetList (+33 more)

### Community 24 - "TextAnimationTarget"
Cohesion: 0.17
Nodes (12): CodingKeys, assignments, effectAssignments, effectFallback, effectIntensity, effectSpeed, fallbackAnimation, transitionAssignments (+4 more)

### Community 25 - "TextFrameGeometry"
Cohesion: 0.20
Nodes (9): TextFrameGeometry, Guide, .id, Metrics, .boxRect, ResizeDraft, SnapCandidate, .body (+1 more)

### Community 26 - "ExplicitLinePresentationText"
Cohesion: 0.12
Nodes (15): .body, .body, EditorAdaptivePresentationText, .displayText, .lines, EditorPreviewSizing, exact, scaledApproximation (+7 more)

### Community 27 - ".scaleToFit"
Cohesion: 0.14
Nodes (9): PresentationLayout, .presentationLayoutCanvasSize, .body, .canvasAspectRatio, .canvasSize, StickyPreviewEditorLayout, .body, .previewSection (+1 more)

### Community 28 - "SlideAnimationProfile"
Cohesion: 0.08
Nodes (21): SlideAnimationProfile, .hasAnimations, .hasPersistentEffects, .hasProPersistentEffects, .hasTransition, .preferredEffectSelectionTarget, .preferredTransitionSelectionTarget, .transitionsOnly (+13 more)

### Community 30 - "String"
Cohesion: 0.13
Nodes (9): PendingLyricMediaLinks, ProPresenterImportOptions, ProPresenterImportProgress, Phase, lyrics, media, ProPresenterPlaylistImporter, LoadedPresentation (+1 more)

### Community 31 - "Handle"
Cohesion: 0.12
Nodes (16): Handle, .accessibilityName, bottom, bottomLeading, bottomTrailing, .id, leading, .resizeMode (+8 more)

### Community 32 - "PresentationFontDesign"
Cohesion: 0.18
Nodes (8): LyricEditorLaunch, PresentationFontDesign, `default`, .id, .label, monospaced, rounded, serif

### Community 33 - "Sendable"
Cohesion: 0.12
Nodes (17): LinkSectionCommand, LyricAirSnapshot, LyricPlaySync, LyricPlaySyncCodec, LyricPlaySyncMediaKind, image, video, LyricPlaySyncMessage (+9 more)

### Community 34 - "LoopingVideoBackgroundRepresentable"
Cohesion: 0.15
Nodes (6): VideoSeekRequest, LoopingVideoBackground, .body, LoopingVideoBackgroundRepresentable, Coordinator, LoopingVideoPlayerView

### Community 35 - "LibraryMorphSearchHeader"
Cohesion: 0.12
Nodes (19): GlassCircleIcon, Layout, LibraryMorphSearchHeader, .body, .collapsedSearchButton, .controlSize, .isSearchActive, .resolvedHorizontalPadding (+11 more)

### Community 36 - ".fileURL"
Cohesion: 0.11
Nodes (9): PhotosPickerDisplayNameResolver, .activePresentationBackground, PickedImageFile, .transferRepresentation, PickedVideoFile, .transferRepresentation, VideoControlsReveal, Photos (+1 more)

### Community 37 - "GlobalStyleEditorContent"
Cohesion: 0.09
Nodes (18): GlobalStyleEditorContent, .animationProfileBinding, .body, .currentSlide, .displayedAnimationProfile, .displayedTypographyDirection, .editsSharedStyle, .lyricDefaultAnimationBinding (+10 more)

### Community 38 - "AppTour"
Cohesion: 0.12
Nodes (31): AppTour, .bibleBody, .bibleHighlight, .bibleTitle, .clearBody, .clearHighlight, .clearTitle, .displayBody (+23 more)

### Community 39 - "TextEffectUniforms"
Cohesion: 0.13
Nodes (10): lyricTextFragment(), lyricTextVertex(), TextEffectUniforms, chromaticStrength, glitchStrength, glowStrength, scanlineStrength, time (+2 more)

### Community 40 - "PlaylistPickerSheet"
Cohesion: 0.14
Nodes (9): PlaylistPickerSheet, .createPlaylistCard, .filteredPlaylists, .importErrorBinding, .importSuccessBinding, .isSearching, .lyricsOnlyImportBinding, .proPresenterAllowedTypes (+1 more)

### Community 41 - "LibraryPlaylist"
Cohesion: 0.08
Nodes (17): LibraryPlaylist, LibraryPlaylistKind, image, lyric, .systemImage, .title, video, PlaylistRepository (+9 more)

### Community 42 - "TextStyleSlidePreviewNavigator"
Cohesion: 0.22
Nodes (4): TextStyleSlidePreviewNavigator, .body, .positionTitle, .wandPresented

### Community 44 - "LyricRepository"
Cohesion: 0.11
Nodes (4): LyricRepository, .storageDirectoryURL, LyricRepositoryProtocol, ThemeRepositoryProtocol

### Community 45 - ".normalize"
Cohesion: 0.15
Nodes (6): LibrarySearch, LyricDocument, .searchableText, LibrarySearchHighlight, HighlightedSearchSnippetText, .body

### Community 46 - "YouTubePlaybackController"
Cohesion: 0.08
Nodes (17): YouTubeMetadataLoader, OEmbedResponse, YouTubePlaybackController, YouTubeEmbedBackgroundView, .body, .playbackRequest, YouTubeEmbedLoader, YouTubeEmbedPlaybackRequest (+9 more)

### Community 47 - "View"
Cohesion: 0.16
Nodes (10): AnimatedPresentationText, .allowsEffectTimelineUpdates, .animatedBody, .kineticWords, .proRenderQuality, .shouldRenderAnimatedContent, .shouldRunEffectTimeline, .widthFill (+2 more)

### Community 48 - ".displayText"
Cohesion: 0.18
Nodes (9): CodingKeys, linkedSectionID, order, preview, slideID, tag, text, SlideTextMarkup (+1 more)

### Community 49 - "LyricEditor"
Cohesion: 0.16
Nodes (23): LyricEditor, .artist, .artistPlaceholder, .customSlide, .customStyle, .editTitle, .emptySlide, .importError (+15 more)

### Community 50 - "TextAnimationStylePreset"
Cohesion: 0.22
Nodes (3): TextAnimationStylePreset, TextAnimationPresetPicker, .body

### Community 51 - "PresentationTextHorizontalAlignment"
Cohesion: 0.10
Nodes (16): Alignment, PresentationTextHorizontalAlignment, center, .id, .label, leading, .swiftUI, .textAlignment (+8 more)

### Community 52 - "AppLocale"
Cohesion: 0.18
Nodes (8): AppLocale, english, .id, .languageCode, .localizedName, portuguese, spanish, AppLocaleCatalog

### Community 53 - "BibleXMLDocumentPicker"
Cohesion: 0.26
Nodes (3): BibleImportPresentation, BibleXMLDocumentPicker, View

### Community 54 - "LyricDocument"
Cohesion: 0.16
Nodes (6): LyricDocument, .attachedMediaCount, .hasAttachedMedia, .previewSnippet, .resolvedAttachedMediaAssetIDs, .slides

### Community 55 - "LyrioraUITests"
Cohesion: 0.15
Nodes (4): LyrioraUITests, LyrioraUITestsLaunchTests, .runsForEachTargetApplicationUIConfiguration, XCTest

### Community 56 - ".showPresentation"
Cohesion: 0.12
Nodes (7): ExternalDisplayManager, .displayMonitorInterval, ExternalPresentationWindow, .canBecomeKey, .canBecomeMain, .isExternalDisplayConnected, ExternalPresentationView

### Community 57 - "TextAnimationKind"
Cohesion: 0.04
Nodes (48): TextAnimationKind, assemble, .basicCases, blink, blinkSemiRotate, bounce, chromaticShift, .displayName (+40 more)

### Community 58 - "BibleVersionIndex"
Cohesion: 0.43
Nodes (3): BiblePresentationSlide, BibleVersionIndex, BibleSlideBuilder

### Community 59 - "ProTextSegmentView"
Cohesion: 0.14
Nodes (9): PresentationAnimationQuality, .effectFrameInterval, live, preview, ProTextRenderQuality, live, preview, ProTextSegmentView (+1 more)

### Community 60 - "String"
Cohesion: 0.16
Nodes (6): ProPresenterZipEntry, ProPresenterZipReader, CentralDirectoryRecord, EndOfCentralDirectory, Zip64EndOfCentralDirectory, Zip64ExtraField

### Community 61 - "ThemeMiniPreview"
Cohesion: 0.14
Nodes (15): ThemeGalleryView, .body, ThemeMiniPreview, .body, ThemePickerCard, .body, ThemePickerMenu, .body (+7 more)

### Community 62 - "BlurredBackgroundLayer"
Cohesion: 0.29
Nodes (4): BlurredBackgroundLayer, .body, BlurredBackgroundModifier, View

### Community 63 - "IOSLyricSourceSelectionScroller"
Cohesion: 0.09
Nodes (10): NavigationSplitViewBackgroundClearer, ClearerAnchorView, View, IOSLyricSourceSelectionScroller, Coordinator, .lyricSourcePane, LyricSourceSelectionScroller, .body (+2 more)

### Community 65 - "BibleVersionRepository"
Cohesion: 0.10
Nodes (8): BibleVersionManifest, BibleVersionRepository, .importableContentTypes, BibleVersionRepositoryProtocol, String, .nilIfEmpty, .selectedBibleVersion, .versionHeader

### Community 66 - ".init"
Cohesion: 0.20
Nodes (8): BoxFitSizePreferenceKey, ScaledToFitBoxModifier, .scaleAmount, ScaledToFitWidthModifier, .fittedSize, .scaleAmount, View, WidthFitSizePreferenceKey

### Community 68 - "TextStyle"
Cohesion: 0.32
Nodes (11): TextStyle, .alignBottom, .alignCenter, .alignLeft, .alignMiddle, .alignRight, .alignTop, .weightBold (+3 more)

### Community 69 - "CenterPanelView"
Cohesion: 0.24
Nodes (7): CenterPanelView, .body, .slideGridSection, WorkspaceDisplayToolbar, .displayButtonAccessibilityLabel, .iPadPortraitDetailWorkspace, .iPhoneLandscapeDetailWorkspace

### Community 70 - "Source"
Cohesion: 0.40
Nodes (5): Source, liveContainer, liveWindow, sceneCoordinateSpace, screenBounds

### Community 72 - "BibleVersionDisplayFormatter"
Cohesion: 0.35
Nodes (4): BibleVersionDisplayFormatter, .prettyDisplayName, String, .nilIfEmpty

### Community 74 - "BibleThemeQuickPicker"
Cohesion: 0.28
Nodes (4): BibleThemeQuickPicker, .body, BibleTransitionStyleSection, .body

### Community 75 - "SlideTransitionTextContainer"
Cohesion: 0.05
Nodes (25): LyricPlaySyncServer, State, failed, ready, starting, stopped, LyricPlaySyncTransportError, emptyResponse (+17 more)

### Community 76 - "BackgroundFitToolbar"
Cohesion: 0.20
Nodes (10): BackgroundFitBadgeLabel, .body, BackgroundFitToggleLabel, .body, BackgroundFitToolbar, .body, Constants, .expandedOptions (+2 more)

### Community 77 - "LyricsLibraryPanelView"
Cohesion: 0.13
Nodes (10): Layout, .trailingControlInset, LyricCardView, .footerShape, .overflowActions, LyricsLibraryPanelView, .deleteAlertBinding, .filteredLyrics (+2 more)

### Community 78 - "MediaSectionKind"
Cohesion: 0.31
Nodes (5): MediaSectionFramesKey, .defaultValue, MediaSectionKind, images, videos

### Community 79 - "DefaultBackgroundPreset"
Cohesion: 0.17
Nodes (9): DefaultBackgroundPreset, daylightWaves, .id, .isAdaptive, .label, meshWaves, morningHaze, twilightWaves (+1 more)

### Community 80 - "SlideTextStyle"
Cohesion: 0.20
Nodes (4): SlideTextStyle, .fontSize, CodableColor, .color

### Community 81 - "MetalTextEffectRenderer"
Cohesion: 0.08
Nodes (11): MetalTextEffectParameters, .isActive, MetalTextEffectRenderer, TextEffectUniformsMetal, MetalTextEffectSupport, MetalTextEffectContainer, .body, MetalTextEffectRepresentable (+3 more)

### Community 84 - "CaseIterable"
Cohesion: 0.29
Nodes (5): AnimationApplyScope, allSlides, currentSlide, .id, .label

### Community 86 - "SlideTypographyDirection"
Cohesion: 0.25
Nodes (9): LineTypographyTreatment, SlideTypographyDirection, TypographyComposition, contrast, flow, marquee, overlap, poster (+1 more)

### Community 87 - "LyricTheme"
Cohesion: 0.24
Nodes (3): LyricTheme, .recentBibleThemes, .previewText

### Community 88 - "LyricPlaySyncMessageKind"
Cohesion: 0.14
Nodes (14): LyricPlaySyncMessageKind, airFrame, catalogRequest, catalogResponse, error, linkSection, linkSectionAck, mediaCatalogRequest (+6 more)

### Community 89 - "ArtDirection"
Cohesion: 0.27
Nodes (12): ArtDirection, .cancel, .customStyleNote, .generateHelp, .inspectEmpty, .inspectHelp, .joyful, .moodMessage (+4 more)

### Community 90 - "SlideDetailEditorView"
Cohesion: 0.16
Nodes (6): SlideDetailEditorView, .activeStyle, .animationProfileBinding, .body, .previewAnimationProfile, .resolvedStyleForWordSizing

### Community 91 - "SettingsSheet"
Cohesion: 0.31
Nodes (5): DefaultBackgroundPreviewCard, SettingsSheet, .defaultBackgroundSection, .languagePickerSelection, .lyricsLibrarySection

### Community 93 - "CodingKeys"
Cohesion: 0.14
Nodes (14): CodingKeys, animationProfile, backgroundMediaAssetID, id, importedBackgroundMediaAssetID, order, proPresenterLabel, simplePlaySectionID (+6 more)

### Community 94 - "CodingKey"
Cohesion: 0.20
Nodes (9): CodingKeys, centerX, centerY, isCustomPlacement, widthRatio, CodingKeys, defaultAnimationProfile, defaultStyle (+1 more)

### Community 95 - "ParsedSlideText"
Cohesion: 0.12
Nodes (7): ParsedSlideText, .isEmpty, .totalWordCount, SlideTextTokenizer, TextAnimationSelectionResolver, .parsedSampleText, .scopeTargets

### Community 96 - "PlaylistEditorSheet"
Cohesion: 0.09
Nodes (23): .body, PlaylistGlassColumn, .body, PlaylistGlassEmptyState, .body, PlaylistGlassNameField, .body, PlaylistGlassRowButton (+15 more)

### Community 98 - "PlayerLayerView"
Cohesion: 0.13
Nodes (6): AVPlayerLayerRepresentable, PlayerLayerView, .layerClass, .playerLayer, .body, AVPlayerViewRepresentable

### Community 99 - "BibleXMLParserError"
Cohesion: 0.33
Nodes (5): BibleXMLParser, BibleXMLParserError, .errorDescription, invalidFormat, parseFailed

### Community 100 - "GlobalStyleEditorView"
Cohesion: 0.29
Nodes (3): GlobalStyleEditorView, .body, .hasStyleChanges

### Community 101 - "ThemePrompt"
Cohesion: 0.35
Nodes (10): ThemePrompt, .defaultName, .dontSave, .exitMessage, .lyricMessage, .name, .namePlaceholder, .save (+2 more)

### Community 102 - "DefaultBackgroundSettings"
Cohesion: 0.10
Nodes (15): AppSettings, PresentationFontWeight, bold, .id, .label, medium, regular, semibold (+7 more)

### Community 103 - "MediaAssetKind"
Cohesion: 0.11
Nodes (11): .index, MediaAsset, .listLabel, MediaAssetKind, image, video, MediaIndexEntry, MediaRepository (+3 more)

### Community 104 - "CodingKeys"
Cohesion: 0.33
Nodes (6): CodingKeys, assetID, hideLyrics, kind, projectID, sectionID

### Community 106 - "WorkspaceMediaBundle"
Cohesion: 0.29
Nodes (3): WorkspaceMediaBundle, .isEmpty, .totalCount

### Community 108 - "BibleSlideGridView"
Cohesion: 0.14
Nodes (10): BibleSlideGridView, .canGoNext, .header, .slideCounterLabel, .thumbnailWidth, BibleSlideThumbnailView, .borderColor, .borderWidth (+2 more)

### Community 109 - "LyricImportParser"
Cohesion: 0.15
Nodes (9): LyricImportError, empty, .errorDescription, notText, unsupportedContent, LyricImportParser, ParsedSections, LyricSectionParseResult (+1 more)

### Community 111 - "DefaultBackgroundMeshStyle"
Cohesion: 0.18
Nodes (7): DefaultBackgroundMeshStyle, .colors, daylightWaves, morningHaze, twilightWaves, violetDusk, .wavePoints

### Community 112 - "PresentationFontFamily"
Cohesion: 0.07
Nodes (27): PresentationFontFamily, americanTypewriter, arial, avenirNext, baskerville, courierNew, didot, futura (+19 more)

### Community 113 - "ViewModifier"
Cohesion: 0.25
Nodes (3): BibleImportRootModifier, LineRestingPoseModifier, WordRestingPoseModifier

### Community 115 - "PresentationPreviewView"
Cohesion: 0.08
Nodes (20): PresentationState, BiblePresentationFooterView, .body, PresentationContentView, .body, .textConfiguration, PresentationPreviewView, .body (+12 more)

### Community 117 - "ProPresenterPresentationParser"
Cohesion: 0.16
Nodes (6): ProPresenterParsedPresentation, .hasImportableContent, ProPresenterPresentationCue, .displayName, ProPresenterPresentationParser, ProPresenterPresentationParserTests

### Community 118 - "AppLocale"
Cohesion: 0.29
Nodes (5): AppLocaleEnvironmentModifier, AppLocalization, .environmentLocale, .resolvedLocale, View

### Community 120 - "content"
Cohesion: 0.33
Nodes (5): content, .body, SlideTextBlockPosition, .body, .body

### Community 122 - "DefaultBackgroundPreset.swift"
Cohesion: 0.23
Nodes (12): ConfigurableDefaultGradientView, .body, .scheme, DefaultBackgroundMeshView, .body, DefaultBackgroundPhoto, .body, IOSWindowAppearanceProbe (+4 more)

### Community 123 - "AppTourStore"
Cohesion: 0.22
Nodes (3): AppTourStore, .hasCompleted, .appTourSection

### Community 124 - ".videoID"
Cohesion: 0.14
Nodes (5): CharacterSet, MediaDisplayName, YouTubeLinkParser, .embedOrigin, .body

### Community 125 - "Equatable"
Cohesion: 0.12
Nodes (13): BibleBookIndex, BibleChapterIndex, .verseCount, BiblePresentationSettings, BibleReadingSession, .canGoPreviousInStrip, .previewSlide, BibleSearchHintKind (+5 more)

### Community 128 - "LyricSlideLivePreview"
Cohesion: 0.10
Nodes (16): LyricPreviewBackgroundStyle, borderOnly, settingsDefault, LyricSlideLivePreview, .body, .compactCanvasPreview, .compactHeight, .cornerRadius (+8 more)

### Community 131 - "BackgroundContentMode"
Cohesion: 0.10
Nodes (18): BackgroundContentMode, auto, fill, fit, .id, .label, landscape, portrait (+10 more)

### Community 132 - "DisplayInfoSheet"
Cohesion: 0.15
Nodes (5): ExternalDisplayInfo, .resolutionDescription, DisplayInfoSheet, .body, .statusDescription

### Community 133 - "BibleSearchIndex"
Cohesion: 0.23
Nodes (4): BibleSearchHint, BibleSearchIndex, BibleSearchIndexEntry, .hintsSection

### Community 134 - "ZipError"
Cohesion: 0.29
Nodes (7): ZipError, entryTooLarge, .errorDescription, invalidArchive, missingEntry, unreadableEntry, unsupportedCompression

### Community 135 - "TransitionSpeedControl"
Cohesion: 0.22
Nodes (3): .defaultTransitionControls, TransitionSpeedControl, .body

### Community 139 - "Foundation"
Cohesion: 0.11
Nodes (8): CoreGraphics, Foundation, ImageIO, LvoqShow, TextFrameGeometry.ResizeDraft, .boxRect, Observation, Testing

### Community 140 - "GlassToolbarIconSize"
Cohesion: 0.11
Nodes (14): .body, .body, GlassControlBorderModifier, GlassControlChrome, GlassPanel, .panelShape, GlassToolbarIconSize, .frameSize (+6 more)

### Community 151 - "GlassIconButton"
Cohesion: 0.09
Nodes (17): VideoPlaybackMode, loop, .loopsVideo, playOnce, .toggled, .presentationToolbar, .body, GlassCapsuleToolbar (+9 more)

### Community 156 - "LyricStyleProfile"
Cohesion: 0.15
Nodes (5): LyricStyleProfile, LyricClipboardImporter, LyricImportResult, MarkdownLyricParser, .activeThemeName

### Community 157 - "TextStyleArtDirectionControls"
Cohesion: 0.33
Nodes (3): .artDirectionOverlay, TextStyleArtDirectionControls, .body

### Community 158 - "TextFrameGeometryTests"
Cohesion: 0.18
Nodes (4): Orientation, horizontal, vertical, TextFrameGeometryTests

### Community 161 - "ThemeSavePromptSheet"
Cohesion: 0.20
Nodes (3): ThemeSavePromptSheet, .header, .trimmedThemeName

### Community 162 - "PlaylistMediaPreview"
Cohesion: 0.29
Nodes (6): PlaylistImagePreview, .body, PlaylistMediaPreview, .body, PlaylistVideoPreview, .body

### Community 167 - "Kind"
Cohesion: 0.33
Nodes (6): Kind, blank, lowerThirdLabel, lyrics, mediaFile, other

### Community 169 - ".shadowColor"
Cohesion: 0.19
Nodes (6): .body, .foregroundColor, GlassToolbarIconStyle, .expandedSearchField, .themeNameField, .body

### Community 171 - "LyricEditorSlideRail"
Cohesion: 0.12
Nodes (12): tagStyles, LyricEditorSlideRail, .body, .emptyState, .header, .marksCustomStyle, .refreshID, .rows (+4 more)

### Community 174 - "CodingKeys"
Cohesion: 0.10
Nodes (21): CodingKeys, fontDesign, fontFamily, fontWeight, horizontalAlignment, horizontalPaddingRatio, isAdaptiveScalingEnabled, lineSpacing (+13 more)

### Community 181 - "CodingKeys"
Cohesion: 0.11
Nodes (18): CodingKeys, attachedMediaAssetIDs, colorSeed, createdAt, defaultBackgroundMediaAssetID, id, importedDefaultBackgroundMediaAssetID, language (+10 more)

### Community 182 - "BiblePresentationSheet"
Cohesion: 0.12
Nodes (11): BibleBookCatalog, BibleBookInfo, .id, BiblePresentationSheet, .availableVerseCount, .body, .filteredBooks, .manualPassageCard (+3 more)

### Community 183 - "LyricEditorHeaderBar"
Cohesion: 0.20
Nodes (10): LyricEditorChrome, LyricEditorHeaderBar, .body, LyricEditorHeaderButton, LyricEditorNavRow, .body, MacLyricEditorHeaderChrome, .body (+2 more)

### Community 187 - "LyricSlideTag"
Cohesion: 0.08
Nodes (22): LyricLanguage, .displayName, english, .id, spanish, unknown, LyricSlideTag, bridge (+14 more)

### Community 189 - "MainView"
Cohesion: 0.18
Nodes (8): MainView, .adaptiveWorkspace, .iPadPortraitWorkspace, .iPhoneLandscapeWorkspace, .iPhonePortraitPrompt, .landscapeWorkspace, WorkspaceLayout, .iPhoneLyricsPanelWidth

### Community 191 - "MediaLibraryLayout"
Cohesion: 0.15
Nodes (6): MediaLibraryGridToggle, MediaLibraryLayout, .expandedGridColumns, .overlayPopTransition, .overlayScrimTransition, .expandedThumbSize

### Community 192 - "PresentationTextConfiguration"
Cohesion: 0.16
Nodes (5): PresentationTextConfiguration, .contentAlignment, SlideTextStyle, .emptyLinePlaceholder, .resolvedConfiguration

### Community 197 - "SlideStyleControlsView"
Cohesion: 0.13
Nodes (9): WordFontSizeOverride, WordFontSizeResolver, SlideStyleControlsView, .fontSizeBinding, .horizontalMarginBinding, .layoutControls, .shadowControls, .verticalMarginBinding (+1 more)

### Community 215 - "DefaultBackgroundSettings"
Cohesion: 0.09
Nodes (17): PresentationBackground, .isYouTube, AppBackgroundAnimation, .transition, AppBackgroundView, .body, .layerIdentity, .shellBackground (+9 more)

### Community 238 - "WorkspaceCompactLayout.swift"
Cohesion: 0.33
Nodes (5): EnvironmentValues, .workspaceCompactLayout, WorkspaceDevice, .isPad, .isPhone

## Knowledge Gaps
- **668 isolated node(s):** `meshWaves`, `twilightWaves`, `daylightWaves`, `violetDusk`, `morningHaze` (+663 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1058 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **58 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AppViewModel` connect `AppViewModel` to `BibleSearchIndex`, `LyricEditorView`, `LyricSlide`, `SlideGridView`, `VideoPlaybackController`, `PresentationBackgroundPreference`, `PlaylistEditorSheet`, `MediaThumbnailView`, `.refreshDisplayInfo`, `GlassIconButton`, `ContentView`, `.scaleToFit`, `LyricStyleProfile`, `PresentationFontDesign`, `Sendable`, `.fileURL`, `GlobalStyleEditorContent`, `LvoqShowApp`, `PlaylistPickerSheet`, `LibraryPlaylist`, `LyricRepository`, `YouTubePlaybackController`, `.displayText`, `BiblePresentationSheet`, `.showPresentation`, `BibleVersionIndex`, `MainView`, `BibleVersionRepository`, `CenterPanelView`, `BibleSearchEngine`, `.makeSlides`, `SlideTransitionTextContainer`, `LyricsLibraryPanelView`, `DefaultBackgroundSettings`, `LyricTheme`, `SettingsSheet`, `GlobalStyleEditorView`, `DefaultBackgroundSettings`, `MediaAssetKind`, `BibleSlideGridView`, `ViewModifier`, `PresentationPreviewView`, `AppTourStore`, `.videoID`, `Equatable`?**
  _High betweenness centrality (0.189) - this node is a cross-community bridge._
- **Are the 19 inferred relationships involving `AppViewModel` (e.g. with `.body` and `LvoqShowApp`) actually correct?**
  _`AppViewModel` has 19 INFERRED edges - model-reasoned connections that need verification._
- **What connects `meshWaves`, `twilightWaves`, `daylightWaves` to the rest of the system?**
  _668 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `String` be split into smaller, more focused modules?**
  _Cohesion score 0.12318840579710146 - nodes in this community are weakly interconnected._
- **Why does `SwiftUI` connect `SwiftUI` to `LyricSlideLivePreview`, `AdaptivePresentationText`, `Entry`, `TextFrameEditorCanvas`, `DisplayInfoSheet`, `LyricEditorView`, `TransitionSpeedControl`, `Foundation`, `SequentialWordTransitionModifier`, `GlassToolbarIconSize`, `SlideGridView`, `SlideWorkspaceMediaTile`, `AppTourStep`, `MediaThumbnailView`, `GlassIconButton`, `ContentView`, `ExplicitLinePresentationText`, `.scaleToFit`, `TextStyleArtDirectionControls`, `ThemeSavePromptSheet`, `PlaylistMediaPreview`, `LibraryMorphSearchHeader`, `.fileURL`, `LvoqShowApp`, `TextStyleSlidePreviewNavigator`, `LyricEditorSlideRail`, `.normalize`, `YouTubePlaybackController`, `RichTextSlide`, `TextAnimationStylePreset`, `BibleXMLDocumentPicker`, `BiblePresentationSheet`, `LyricEditorHeaderBar`, `ProTextSegmentView`, `ThemeMiniPreview`, `BlurredBackgroundLayer`, `IOSLyricSourceSelectionScroller`, `.linearGradient`, `MediaLibraryLayout`, `.init`, `MainView`, `CenterPanelView`, `SlideStyleControlsView`, `BibleThemeQuickPicker`, `SlideTransitionTextContainer`, `BackgroundFitToolbar`, `LyricsLibraryPanelView`, `MediaSectionKind`, `MetalTextEffectRenderer`, `DefaultBackgroundSettings`, `SlideDetailEditorView`, `SettingsSheet`, `PlaylistEditorSheet`, `GlobalStyleEditorView`, `SlideWorkspaceMissingMediaTile`, `BibleSlideGridView`, `PresentationFontFamily`, `ViewModifier`, `PresentationPreviewView`, `SlideAttachedMediaCueView`, `AppLocale`, `content`, `DefaultBackgroundPreset.swift`?**
  _High betweenness centrality (0.088) - this node is a cross-community bridge._
- **Are the 33 inferred relationships involving `LyricSlide` (e.g. with `.rebuildAttachedMediaAssetIDs()` and `.refreshAttachedMediaAssetIDs()`) actually correct?**
  _`LyricSlide` has 33 INFERRED edges - model-reasoned connections that need verification._
- **Should `TextFrameEditorCanvas` be split into smaller, more focused modules?**
  _Cohesion score 0.1310344827586207 - nodes in this community are weakly interconnected._