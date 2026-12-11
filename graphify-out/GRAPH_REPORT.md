# Graph Report - LvoqShow  (2026-12-10)

## Corpus Check
- 178 files · ~91,428 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 11 file(s) not represented in the graph (top: (none) 2, .xcstrings 2, .pro 2)

## Summary
- 3441 nodes · 8277 edges · 168 communities (131 shown, 37 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 674 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `0f56bb0d`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- L10n
- .resolveAssetID
- MediaSectionKind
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
- SimplePlaySyncDisplayState
- LocalFileImageBackground
- AppTourStep
- TextAnimationEditorSection
- VideoPlaybackController
- SwiftUI
- SlideGridView
- PlaylistEditorSheet
- MediaThumbnailView
- AppTour
- TextAnimationTarget
- TextFrameGeometry
- ExplicitLinePresentationText
- .scaleToFit
- TextAnimationAssignment
- .activateBackgroundAsset
- String
- Handle
- Identifiable
- Sendable
- .configure
- LibraryMorphSearchHeader
- ProbeView
- GlobalStyleEditorContent
- TypewriterRevealText
- TextEffectUniforms
- .makeSlides
- LibraryPlaylist
- WordFontSizeOverride
- BackgroundContentMode
- Codable
- .normalize
- YouTubePlaybackController
- View
- BibleBookInfo
- LyricEditor
- TextAnimationStylePreset
- PresentationTextHorizontalAlignment
- PresentationFontWeight
- SlideAnimationProfile
- LyricDocument
- LyrioraUITests
- .showPresentation
- TextAnimationKind
- .slideForVerse
- ProTextSegmentView
- String
- .body
- BlurredBackgroundLayer
- IOSLyricSourceSelectionScroller
- SlideThumbnailView
- BibleVersionRepository
- .init
- PresentationState
- TextStyle
- MainView
- Source
- BibleSearchEngine
- BibleVersionDisplayFormatter
- BibleXMLParserError
- .pickFiles
- SlideTransitionTextContainer
- .init
- LyricsLibraryPanelView
- DefaultBackgroundSettings
- BibleXMLDocumentPicker
- MetalTextEffectRenderer
- CodingKeys
- .range
- ClearerAnchorView
- String
- SlideTypographyDirection
- LyricTheme
- LyricPlaySyncMessageKind
- ArtDirection
- SlideDetailEditorView
- AppLocalization
- PresentationTextHorizontalAlignment
- StickyPreviewEditorLayout
- ParsedSlideText
- PlaylistGlassModal.swift
- .init
- PlayerLayerView
- DefaultBackgroundMeshStyle
- GlobalStyleEditorView
- ThemePrompt
- VideoPlaybackMode
- MediaAssetKind
- PresentationBackgroundView
- .importLyricsFromClipboard
- WorkspaceMediaBundle
- BibleSlideGridView
- LyricImportParser
- PresentationFontFamily
- ViewModifier
- .linearGradient
- PresentationPreviewView
- ProPresenterPresentationParser
- VideoAssetMetadataLoader
- Image
- CodingKeys
- SettingsSheet
- .videoID
- Equatable
- CLAUDE.md
- .claude/CLAUDE.md
- LyricSlideLivePreview
- AdaptivePresentationText
- View
- BackgroundFitToolbar
- DisplayInfoSheet
- ZipError
- TransitionSpeedControl
- Settings
- Foundation
- content
- MediaThumbnailLayoutStyle
- SlideTextFrame
- CodingKey
- .showPresentation
- GlassIconButton
- .inflateDeflate
- PresentationVideoControls
- ThemeSavePromptSheet
- Kind
- .shadowColor
- LyricEditorSlideRail
- CodingKeys
- RichTextSlide
- CodingKeys
- BiblePresentationSheet
- LyricEditorHeaderBar
- LyricSlideTag
- MediaLibraryLayout
- PresentationTextConfiguration
- .makeSlides
- SlideStyleControlsView
- DefaultBackgroundSettings
- MacWindowConfigurator
- WorkspaceCompactLayout.swift
- SlideAttachedMediaCueView

## God Nodes (most connected - your core abstractions)
1. `AppViewModel` - 249 edges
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
- `.availableVerseCount` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Bible/BiblePresentationSheet.swift → LvoqShow/ViewModels/AppViewModel.swift
- `.activeTheme` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Modals/LyricEditorView.swift → LvoqShow/ViewModels/AppViewModel.swift
- `.allItemIDs` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Modals/PlaylistSheets.swift → LvoqShow/ViewModels/AppViewModel.swift
- `.resolvedPlaylist` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Modals/PlaylistSheets.swift → LvoqShow/ViewModels/AppViewModel.swift
- `.body` --calls--> `Image`  [INFERRED]
  LvoqShow/Utilities/DefaultBackgroundPreset.swift → LvoqShow/Views/Components/YouTubeEmbedBackgroundView.swift

## Import Cycles
- None detected.

## Communities (168 total, 37 thin omitted)

### Community 0 - "L10n"
Cohesion: 0.21
Nodes (10): L10n, App, .displayName, Common, .cancel, .ok, .save, Main (+2 more)

### Community 1 - ".resolveAssetID"
Cohesion: 0.16
Nodes (7): CodingKeys, assetID, hideLyrics, kind, projectID, sectionID, ProPresenterMediaLinking

### Community 2 - "MediaSectionKind"
Cohesion: 0.31
Nodes (5): MediaSectionFramesKey, .defaultValue, MediaSectionKind, images, videos

### Community 3 - "Entry"
Cohesion: 0.30
Nodes (6): LocalImageCache, BoxedEntry, CacheKey, Entry, .body, .body

### Community 4 - "TextFrameEditorCanvas"
Cohesion: 0.13
Nodes (9): TextFrameEditorCanvas, .editGesture, .guideColor, Interaction, move, resize, .screenScale, .selectionChrome (+1 more)

### Community 5 - "LyricEditorView"
Cohesion: 0.05
Nodes (32): LyricEditorNavigationOption, .id, lyrics, .systemImage, .title, typography, LyricEditorLifecycleModifier, .importErrorPresented (+24 more)

### Community 7 - "LyricSlide"
Cohesion: 0.11
Nodes (8): slow, upbeat, LyricSlide, LyricSlideMetadataPreservation, KineticTypographyDirectorTests, .aliveLyric, .longLine, .verse

### Community 8 - "AppViewModel"
Cohesion: 0.04
Nodes (37): AppViewModel, .airSignature, .bibleSlides, .canRestoreImportedSlideBackground, .canRestoreSlideBackgroundCue, .hasControllableVideoBackgroundSelected, .hasCustomBackgroundSelected, .hasVideoBackgroundSelected (+29 more)

### Community 10 - "Treatment"
Cohesion: 0.06
Nodes (34): LyricMotionMood, .displayName, TypographyComposition, contrast, flow, marquee, overlap, poster (+26 more)

### Community 11 - "SlideWorkspaceMediaTile"
Cohesion: 0.21
Nodes (7): SlideWorkspaceMediaThumbnailImage, SlideWorkspaceMediaTile, .body, .kindIcon, .kindLabel, .mediaPreview, SlideWorkspaceMediaVideoThumbnail

### Community 12 - "SequentialWordTransitionModifier"
Cohesion: 0.14
Nodes (10): AnimatedTextSegmentModifier, SequentialWordTransitionModifier, .animatableData, .layoutSegmentIndex, .layoutTotalWords, SlideTransitionModifier, .animatableData, TextAnimationEffects (+2 more)

### Community 13 - "TestError"
Cohesion: 0.13
Nodes (11): MediaRepositoryError, invalidYouTubeLink, MetadataError, cancelled, thumbnailFailed, LocalImageDecoderTests, TestError, failedToCreateContext (+3 more)

### Community 14 - "SimplePlaySyncDisplayState"
Cohesion: 0.11
Nodes (17): .slideGridHeader, SimplePlayConnectionIndicator, .body, .shouldAnimateGlow, SimplePlayConnectionInfoSheet, .body, .state, .statusFooter (+9 more)

### Community 15 - "LocalFileImageBackground"
Cohesion: 0.21
Nodes (8): LocalImageDecoder, Tier, .maxPixelSize, presentation, thumbnail, .body, .body, .body

### Community 16 - "AppTourStep"
Cohesion: 0.05
Nodes (33): AppTourAnchorID, bible, clear, display, effects, lyrics, media, preview (+25 more)

### Community 17 - "TextAnimationEditorSection"
Cohesion: 0.12
Nodes (14): TextAnimationEditorSection, .activeEffectKind, .activeTransitionKind, .animationResetToolbar, .animationStatusSummary, .body, .effectAssignmentControls, .previewWordCount (+6 more)

### Community 19 - "SwiftUI"
Cohesion: 0.10
Nodes (14): AppKit, AVFoundation, AVKit, PhotosPickerDisplayNameResolver, VideoControlsReveal, ClipboardLinkReader, .string, MediaImportContentTypes (+6 more)

### Community 20 - "SlideGridView"
Cohesion: 0.15
Nodes (7): SlideGridView, .slideZoomControl, .thumbnailWidth, SlideWorkspaceItem, .id, media, slide

### Community 21 - "PlaylistEditorSheet"
Cohesion: 0.16
Nodes (9): PlaylistEditorSheet, .allItemIDs, .availableItems, .availableSearchPlaceholder, .body, .filteredAvailableItems, .resolvedPlaylist, .showsMediaPreview (+1 more)

### Community 22 - "MediaThumbnailView"
Cohesion: 0.07
Nodes (29): MediaLibraryExpandedOverlay, ImageLibrarySection, .body, .isPlaylistFiltered, LocalFileThumbnailImage, LocalFileVideoThumbnail, MediaLibraryPanelView, .body (+21 more)

### Community 23 - "AppTour"
Cohesion: 0.12
Nodes (31): AppTour, .bibleBody, .bibleHighlight, .bibleTitle, .clearBody, .clearHighlight, .clearTitle, .displayBody (+23 more)

### Community 24 - "TextAnimationTarget"
Cohesion: 0.10
Nodes (18): CodingKeys, assignments, effectAssignments, effectFallback, effectIntensity, effectSpeed, fallbackAnimation, transitionAssignments (+10 more)

### Community 25 - "TextFrameGeometry"
Cohesion: 0.17
Nodes (8): TextFrameGeometry, Guide, .id, Metrics, .boxRect, ResizeDraft, SnapCandidate, TextFrameGeometryTests

### Community 26 - "ExplicitLinePresentationText"
Cohesion: 0.12
Nodes (15): .body, .body, EditorAdaptivePresentationText, .displayText, .lines, EditorPreviewSizing, exact, scaledApproximation (+7 more)

### Community 27 - ".scaleToFit"
Cohesion: 0.24
Nodes (5): PresentationLayout, .presentationLayoutCanvasSize, .canvasAspectRatio, .canvasSize, .previewSection

### Community 28 - "TextAnimationAssignment"
Cohesion: 0.21
Nodes (6): SlideTransitionState, .showsPersistentEffects, SlideTransitionTiming, TextAnimationAssignment, .appliesToGroup, .enterDuration

### Community 29 - ".activateBackgroundAsset"
Cohesion: 0.14
Nodes (4): PresentationBackgroundPreference, followSlideCue, manual, none

### Community 30 - "String"
Cohesion: 0.17
Nodes (6): PendingLyricMediaLinks, ProPresenterImportOptions, ProPresenterImportProgress, ProPresenterPlaylistImporter, LoadedPresentation, ProPresenterPlaylistImportResult

### Community 31 - "Handle"
Cohesion: 0.12
Nodes (16): Handle, .accessibilityName, bottom, bottomLeading, bottomTrailing, .id, leading, .resizeMode (+8 more)

### Community 32 - "Identifiable"
Cohesion: 0.08
Nodes (21): AppLocale, english, .id, .languageCode, .localizedName, portuguese, spanish, AppLocaleCatalog (+13 more)

### Community 33 - "Sendable"
Cohesion: 0.09
Nodes (18): LinkSectionCommand, LyricAirSnapshot, LyricPlaySync, LyricPlaySyncCodec, LyricPlaySyncMediaKind, image, video, LyricPlaySyncMessage (+10 more)

### Community 34 - ".configure"
Cohesion: 0.10
Nodes (8): VideoSeekRequest, VideoProgressReporter, LoopingVideoBackground, .body, LoopingVideoBackgroundRepresentable, Coordinator, LoopingVideoPlayerView, VideoPlayerConfigurator

### Community 35 - "LibraryMorphSearchHeader"
Cohesion: 0.12
Nodes (19): GlassCircleIcon, Layout, LibraryMorphSearchHeader, .body, .collapsedSearchButton, .controlSize, .isSearchActive, .resolvedHorizontalPadding (+11 more)

### Community 36 - "ProbeView"
Cohesion: 0.14
Nodes (11): .body, DefaultBackgroundMeshView, .body, DefaultBackgroundPhoto, .body, IOSWindowAppearanceProbe, ProbeView, MacWindowAppearanceProbe (+3 more)

### Community 37 - "GlobalStyleEditorContent"
Cohesion: 0.10
Nodes (17): GlobalStyleEditorContent, .animationProfileBinding, .currentSlide, .displayedAnimationProfile, .displayedTypographyDirection, .editsSharedStyle, .lyricDefaultAnimationBinding, .lyricSlides (+9 more)

### Community 38 - "TypewriterRevealText"
Cohesion: 0.21
Nodes (7): TypewriterRevealText, .body, .cursorVisible, .visibleCharacterCount, TypewriterTransitionModifier, .animatableData, View

### Community 39 - "TextEffectUniforms"
Cohesion: 0.13
Nodes (10): lyricTextFragment(), lyricTextVertex(), TextEffectUniforms, chromaticStrength, glitchStrength, glowStrength, scanlineStrength, time (+2 more)

### Community 41 - "LibraryPlaylist"
Cohesion: 0.05
Nodes (28): LibraryPlaylist, LibraryPlaylistKind, image, lyric, .systemImage, .title, video, PlaylistRepository (+20 more)

### Community 43 - "BackgroundContentMode"
Cohesion: 0.18
Nodes (11): BackgroundContentMode, auto, fill, fit, .id, .label, landscape, portrait (+3 more)

### Community 44 - "Codable"
Cohesion: 0.31
Nodes (4): AppSettings, PresentationTextSettings, BiblePresentationSettings, DefaultBackgroundSettings

### Community 45 - ".normalize"
Cohesion: 0.14
Nodes (7): LibrarySearch, LyricDocument, .searchableText, LibrarySearchHighlight, HighlightedSearchSnippetText, .body, .body

### Community 46 - "YouTubePlaybackController"
Cohesion: 0.08
Nodes (17): YouTubeMetadataLoader, OEmbedResponse, YouTubePlaybackController, YouTubeEmbedBackgroundView, .body, .playbackRequest, YouTubeEmbedLoader, YouTubeEmbedPlaybackRequest (+9 more)

### Community 47 - "View"
Cohesion: 0.20
Nodes (10): AnimatedPresentationText, .allowsEffectTimelineUpdates, .animatedBody, .kineticWords, .proRenderQuality, .shouldRenderAnimatedContent, .shouldRunEffectTimeline, .widthFill (+2 more)

### Community 48 - "BibleBookInfo"
Cohesion: 0.36
Nodes (3): BibleBookCatalog, BibleBookInfo, .id

### Community 49 - "LyricEditor"
Cohesion: 0.16
Nodes (24): LyricEditor, .artist, .artistPlaceholder, .customSlide, .customStyle, .editTitle, .emptySlide, .importError (+16 more)

### Community 50 - "TextAnimationStylePreset"
Cohesion: 0.22
Nodes (3): TextAnimationStylePreset, TextAnimationPresetPicker, .body

### Community 51 - "PresentationTextHorizontalAlignment"
Cohesion: 0.12
Nodes (11): PresentationTextVerticalAlignment, bottom, center, .id, .label, .swiftUI, top, SlideTextStyle (+3 more)

### Community 52 - "PresentationFontWeight"
Cohesion: 0.13
Nodes (10): PresentationFontWeight, bold, .id, .label, medium, regular, semibold, .nsWeight (+2 more)

### Community 53 - "SlideAnimationProfile"
Cohesion: 0.10
Nodes (11): SlideAnimationProfile, .hasAnimations, .hasPersistentEffects, .hasProPersistentEffects, .hasTransition, .preferredEffectSelectionTarget, .preferredTransitionSelectionTarget, .transitionsOnly (+3 more)

### Community 54 - "LyricDocument"
Cohesion: 0.16
Nodes (6): LyricDocument, .attachedMediaCount, .hasAttachedMedia, .previewSnippet, .resolvedAttachedMediaAssetIDs, .slides

### Community 55 - "LyrioraUITests"
Cohesion: 0.15
Nodes (4): LyrioraUITests, LyrioraUITestsLaunchTests, .runsForEachTargetApplicationUIConfiguration, XCTest

### Community 56 - ".showPresentation"
Cohesion: 0.15
Nodes (3): ExternalDisplayManager, .displayMonitorInterval, .isExternalDisplayConnected

### Community 57 - "TextAnimationKind"
Cohesion: 0.04
Nodes (48): TextAnimationKind, assemble, .basicCases, blink, blinkSemiRotate, bounce, chromaticShift, .displayName (+40 more)

### Community 60 - "String"
Cohesion: 0.17
Nodes (6): ProPresenterZipEntry, ProPresenterZipReader, CentralDirectoryRecord, EndOfCentralDirectory, Zip64EndOfCentralDirectory, Zip64ExtraField

### Community 62 - "BlurredBackgroundLayer"
Cohesion: 0.33
Nodes (3): BlurredBackgroundLayer, BlurredBackgroundModifier, View

### Community 63 - "IOSLyricSourceSelectionScroller"
Cohesion: 0.14
Nodes (7): IOSLyricSourceSelectionScroller, Coordinator, .lyricSourcePane, LyricSourceSelectionScroller, .body, MacLyricSourceSelectionScroller, Coordinator

### Community 64 - "SlideThumbnailView"
Cohesion: 0.29
Nodes (4): SlideThumbnailView, .body, .textInset, .thumbnailScale

### Community 65 - "BibleVersionRepository"
Cohesion: 0.10
Nodes (9): BibleVersionManifest, BibleVersionRepository, .importableContentTypes, BibleVersionRepositoryProtocol, String, .nilIfEmpty, .selectedBibleVersion, .versionHeader (+1 more)

### Community 66 - ".init"
Cohesion: 0.10
Nodes (15): PresentationAnimationQuality, .effectFrameInterval, live, preview, ProTextRenderQuality, live, preview, BoxFitSizePreferenceKey (+7 more)

### Community 68 - "TextStyle"
Cohesion: 0.32
Nodes (11): TextStyle, .alignBottom, .alignCenter, .alignLeft, .alignMiddle, .alignRight, .alignTop, .weightBold (+3 more)

### Community 69 - "MainView"
Cohesion: 0.07
Nodes (23): ContentView, .body, LvoqShowApp, .body, CenterPanelView, .body, WorkspaceDisplayToolbar, .displayButtonAccessibilityLabel (+15 more)

### Community 70 - "Source"
Cohesion: 0.40
Nodes (5): Source, liveContainer, liveWindow, sceneCoordinateSpace, screenBounds

### Community 71 - "BibleSearchEngine"
Cohesion: 0.21
Nodes (5): BibleVersionIndex, BibleSearchEngine, BibleSearchIndex, BibleSearchIndexEntry, .searchBinding

### Community 72 - "BibleVersionDisplayFormatter"
Cohesion: 0.35
Nodes (4): BibleVersionDisplayFormatter, .prettyDisplayName, String, .nilIfEmpty

### Community 73 - "BibleXMLParserError"
Cohesion: 0.33
Nodes (5): BibleXMLParser, BibleXMLParserError, .errorDescription, invalidFormat, parseFailed

### Community 75 - "SlideTransitionTextContainer"
Cohesion: 0.06
Nodes (20): LyricPlaySyncServer, State, failed, ready, starting, stopped, LyricPlaySyncTransportError, emptyResponse (+12 more)

### Community 76 - ".init"
Cohesion: 0.12
Nodes (5): LyricRepository, .storageDirectoryURL, LyricRepositoryProtocol, SettingsRepository, SettingsRepositoryProtocol

### Community 77 - "LyricsLibraryPanelView"
Cohesion: 0.18
Nodes (5): Layout, .trailingControlInset, LyricCardView, .footerShape, .overflowActions

### Community 79 - "DefaultBackgroundSettings"
Cohesion: 0.17
Nodes (9): DefaultBackgroundPreset, daylightWaves, .id, .isAdaptive, .label, meshWaves, morningHaze, twilightWaves (+1 more)

### Community 80 - "BibleXMLDocumentPicker"
Cohesion: 0.13
Nodes (6): BibleImportPresentation, BibleImportRootModifier, BibleXMLDocumentPicker, Coordinator, UIViewController, View

### Community 81 - "MetalTextEffectRenderer"
Cohesion: 0.07
Nodes (11): MetalTextEffectParameters, .isActive, MetalTextEffectRenderer, TextEffectUniformsMetal, MetalTextEffectSupport, MetalTextEffectContainer, .body, MetalTextEffectRepresentable (+3 more)

### Community 82 - "CodingKeys"
Cohesion: 0.14
Nodes (14): CodingKeys, animationProfile, backgroundMediaAssetID, id, importedBackgroundMediaAssetID, order, proPresenterLabel, simplePlaySectionID (+6 more)

### Community 84 - "ClearerAnchorView"
Cohesion: 0.23
Nodes (3): NavigationSplitViewBackgroundClearer, ClearerAnchorView, View

### Community 85 - "String"
Cohesion: 0.14
Nodes (8): ProPresenterImportSummary, PickedImageFile, .transferRepresentation, PickedVideoFile, .transferRepresentation, MediaImportToolbarButton, .body, .photoPickerSelection

### Community 86 - "SlideTypographyDirection"
Cohesion: 0.33
Nodes (6): LineTypographyTreatment, SlideTypographyDirection, WordTypographyPose, Phase, lyrics, media

### Community 87 - "LyricTheme"
Cohesion: 0.06
Nodes (24): LyricTheme, ThemeRepository, ThemeRepositoryProtocol, .recentBibleThemes, BibleThemeQuickPicker, .body, BibleTransitionStyleSection, .body (+16 more)

### Community 88 - "LyricPlaySyncMessageKind"
Cohesion: 0.13
Nodes (15): LyricPlaySyncMessageKind, airFrame, catalogRequest, catalogResponse, error, linkSection, linkSectionAck, mediaCatalogRequest (+7 more)

### Community 89 - "ArtDirection"
Cohesion: 0.20
Nodes (12): ArtDirection, .cancel, .customStyleNote, .generateHelp, .inspectEmpty, .inspectHelp, .joyful, .moodMessage (+4 more)

### Community 90 - "SlideDetailEditorView"
Cohesion: 0.14
Nodes (8): LyricStyleProfile, .activeThemeName, SlideDetailEditorView, .activeStyle, .animationProfileBinding, .body, .previewAnimationProfile, .resolvedStyleForWordSizing

### Community 91 - "AppLocalization"
Cohesion: 0.21
Nodes (5): AppLocaleEnvironmentModifier, AppLocalization, .environmentLocale, .resolvedLocale, View

### Community 92 - "PresentationTextHorizontalAlignment"
Cohesion: 0.20
Nodes (8): PresentationTextHorizontalAlignment, center, .id, .label, leading, .swiftUI, .textAlignment, trailing

### Community 93 - "StickyPreviewEditorLayout"
Cohesion: 0.40
Nodes (3): StickyPreviewEditorLayout, .body, .stickyBackground

### Community 95 - "ParsedSlideText"
Cohesion: 0.16
Nodes (5): ParsedSlideText, .isEmpty, .totalWordCount, SlideTextTokenizer, TextAnimationSelectionResolver

### Community 96 - "PlaylistGlassModal.swift"
Cohesion: 0.09
Nodes (22): .body, PlaylistGlassColumn, .body, PlaylistGlassEmptyState, .body, PlaylistGlassNameField, .body, PlaylistGlassRowButton (+14 more)

### Community 98 - "PlayerLayerView"
Cohesion: 0.13
Nodes (7): AVPlayerLayerRepresentable, PlayerLayerView, .layerClass, .playerLayer, AVPlayerLayerView, .body, AVPlayerViewRepresentable

### Community 99 - "DefaultBackgroundMeshStyle"
Cohesion: 0.18
Nodes (7): DefaultBackgroundMeshStyle, .colors, daylightWaves, morningHaze, twilightWaves, violetDusk, .wavePoints

### Community 100 - "GlobalStyleEditorView"
Cohesion: 0.23
Nodes (4): KeyboardDismissal, GlobalStyleEditorView, .body, .hasStyleChanges

### Community 101 - "ThemePrompt"
Cohesion: 0.35
Nodes (10): ThemePrompt, .defaultName, .dontSave, .exitMessage, .lyricMessage, .name, .namePlaceholder, .save (+2 more)

### Community 102 - "VideoPlaybackMode"
Cohesion: 0.12
Nodes (10): VideoPlaybackMode, loop, .loopsVideo, playOnce, .toggled, Constants, PresentationActionsToolbar, .body (+2 more)

### Community 103 - "MediaAssetKind"
Cohesion: 0.11
Nodes (11): .index, MediaAsset, .listLabel, MediaAssetKind, image, video, MediaIndexEntry, MediaRepository (+3 more)

### Community 104 - "PresentationBackgroundView"
Cohesion: 0.18
Nodes (10): ConfigurableDefaultGradientView, .scheme, BiblePresentationFooterView, .body, .body, .body, .body, PresentationBackgroundView (+2 more)

### Community 106 - "WorkspaceMediaBundle"
Cohesion: 0.29
Nodes (3): WorkspaceMediaBundle, .isEmpty, .totalCount

### Community 108 - "BibleSlideGridView"
Cohesion: 0.13
Nodes (11): BibleSlideGridView, .body, .canGoNext, .slideCounterLabel, .thumbnailWidth, BibleSlideThumbnailView, .borderColor, .borderWidth (+3 more)

### Community 109 - "LyricImportParser"
Cohesion: 0.14
Nodes (10): LyricImportError, empty, .errorDescription, notText, unsupportedContent, LyricImportParser, ParsedSections, LyricImportResult (+2 more)

### Community 112 - "PresentationFontFamily"
Cohesion: 0.07
Nodes (27): PresentationFontFamily, americanTypewriter, arial, avenirNext, baskerville, courierNew, didot, futura (+19 more)

### Community 115 - "PresentationPreviewView"
Cohesion: 0.17
Nodes (10): PresentationContentView, .textConfiguration, PresentationPreviewView, .isVideoBackground, .previewMetadataBar, .previewStage, .showsSlidePlaceholder, .showsVideoControls (+2 more)

### Community 117 - "ProPresenterPresentationParser"
Cohesion: 0.16
Nodes (6): ProPresenterParsedPresentation, .hasImportableContent, ProPresenterPresentationCue, .displayName, ProPresenterPresentationParser, ProPresenterPresentationParserTests

### Community 119 - "VideoAssetMetadataLoader"
Cohesion: 0.21
Nodes (3): VideoAssetMetadataLoader, Metadata, VideoDurationFormatter

### Community 121 - "Image"
Cohesion: 0.16
Nodes (10): LocalFileImageBackground, SlideWorkspaceMissingMediaTile, .body, Image, .body, PlaylistImagePreview, .body, .body (+2 more)

### Community 122 - "CodingKeys"
Cohesion: 0.29
Nodes (7): CodingKeys, linkedSectionID, order, preview, slideID, tag, text

### Community 123 - "SettingsSheet"
Cohesion: 0.12
Nodes (9): AppTourStore, .hasCompleted, DefaultBackgroundPreviewCard, .body, SettingsSheet, .appTourSection, .defaultBackgroundSection, .languagePickerSelection (+1 more)

### Community 124 - ".videoID"
Cohesion: 0.14
Nodes (4): CharacterSet, MediaDisplayName, YouTubeLinkParser, .embedOrigin

### Community 125 - "Equatable"
Cohesion: 0.11
Nodes (16): BibleBookIndex, BibleChapterIndex, .verseCount, BiblePresentationSlide, BibleReadingSession, .canGoPreviousInStrip, .previewSlide, BibleSearchHintKind (+8 more)

### Community 128 - "LyricSlideLivePreview"
Cohesion: 0.07
Nodes (19): LyricPreviewBackgroundStyle, borderOnly, settingsDefault, LyricSlideLivePreview, .artDirectionOverlay, .body, .compactCanvasPreview, .compactHeight (+11 more)

### Community 129 - "AdaptivePresentationText"
Cohesion: 0.12
Nodes (10): content, Alignment, AdaptivePresentationText, .body, .lines, .body, .body, SlideTextBlockPosition (+2 more)

### Community 131 - "BackgroundFitToolbar"
Cohesion: 0.20
Nodes (10): BackgroundFitBadgeLabel, .body, BackgroundFitToggleLabel, .body, BackgroundFitToolbar, .body, Constants, .expandedOptions (+2 more)

### Community 132 - "DisplayInfoSheet"
Cohesion: 0.14
Nodes (5): ExternalDisplayInfo, .resolutionDescription, DisplayInfoSheet, .body, .statusDescription

### Community 134 - "ZipError"
Cohesion: 0.17
Nodes (11): ImportError, emptyPlaylist, .errorDescription, missingIndex, ZipError, entryTooLarge, .errorDescription, invalidArchive (+3 more)

### Community 135 - "TransitionSpeedControl"
Cohesion: 0.18
Nodes (5): .defaultTransitionControls, .transitionAssignmentControls, TransitionSpeedControl, .body, .durationLabel

### Community 137 - "Settings"
Cohesion: 0.33
Nodes (5): Settings, .languageFooter, .languageSection, .languageSystem, .languageSection

### Community 139 - "Foundation"
Cohesion: 0.06
Nodes (15): CoreGraphics, Foundation, ImageIO, LvoqShow, AppBranding, .displayName, ResolvedBackgroundContentMode, fill (+7 more)

### Community 140 - "content"
Cohesion: 0.14
Nodes (12): .body, GlassPanel, .body, .panelShape, GlassToolbarIconSize, .frameSize, .iconFont, prominent (+4 more)

### Community 141 - "MediaThumbnailLayoutStyle"
Cohesion: 0.27
Nodes (4): GlassMorphAnimation, MediaThumbnailLayoutStyle, expandedGrid, listRail

### Community 144 - "CodingKey"
Cohesion: 0.20
Nodes (9): CodingKeys, centerX, centerY, isCustomPlacement, widthRatio, CodingKeys, defaultAnimationProfile, defaultStyle (+1 more)

### Community 146 - ".showPresentation"
Cohesion: 0.10
Nodes (6): ExternalPresentationWindow, .canBecomeKey, .canBecomeMain, ExternalPresentationContainerViewController, ExternalPresentationView, .body

### Community 151 - "GlassIconButton"
Cohesion: 0.27
Nodes (4): GlassIconButton, .body, .foregroundColor, Action

### Community 160 - "PresentationVideoControls"
Cohesion: 0.28
Nodes (6): .body, PresentationVideoControls, .activeDuration, .displayedCurrentTime, .sliderBinding, .usesYouTubePlayback

### Community 161 - "ThemeSavePromptSheet"
Cohesion: 0.20
Nodes (3): ThemeSavePromptSheet, .header, .trimmedThemeName

### Community 167 - "Kind"
Cohesion: 0.33
Nodes (6): Kind, blank, lowerThirdLabel, lyrics, mediaFile, other

### Community 169 - ".shadowColor"
Cohesion: 0.31
Nodes (5): .body, GlassControlChrome, .expandedSearchField, .themeNameField, .body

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
Cohesion: 0.13
Nodes (9): BibleSearchHint, BiblePresentationSheet, .availableVerseCount, .body, .filteredBooks, .hintsSection, .manualPassageCard, .manualReferencePreview (+1 more)

### Community 183 - "LyricEditorHeaderBar"
Cohesion: 0.19
Nodes (11): LyricEditorChrome, LyricEditorHeaderBar, .body, LyricEditorHeaderButton, .body, LyricEditorNavRow, .body, MacLyricEditorHeaderChrome (+3 more)

### Community 187 - "LyricSlideTag"
Cohesion: 0.08
Nodes (23): LyricSectionSource, LyricLanguage, .displayName, english, .id, spanish, unknown, LyricSlideTag (+15 more)

### Community 191 - "MediaLibraryLayout"
Cohesion: 0.15
Nodes (6): MediaLibraryGridToggle, MediaLibraryLayout, .expandedGridColumns, .overlayPopTransition, .overlayScrimTransition, .expandedThumbSize

### Community 192 - "PresentationTextConfiguration"
Cohesion: 0.13
Nodes (6): PresentationTextConfiguration, .contentAlignment, SlideTextStyle, PresentationTextMeasurer, .emptyLinePlaceholder, .resolvedConfiguration

### Community 197 - "SlideStyleControlsView"
Cohesion: 0.17
Nodes (7): SlideStyleControlsView, .fontSizeBinding, .horizontalMarginBinding, .layoutControls, .shadowControls, .verticalMarginBinding, .wordSizeSection

### Community 215 - "DefaultBackgroundSettings"
Cohesion: 0.11
Nodes (14): PresentationBackground, .isYouTube, DocPresentationCue, AppBackgroundAnimation, .transition, AppBackgroundView, .layerIdentity, .shellBackground (+6 more)

### Community 238 - "WorkspaceCompactLayout.swift"
Cohesion: 0.33
Nodes (5): EnvironmentValues, .workspaceCompactLayout, WorkspaceDevice, .isPad, .isPhone

## Knowledge Gaps
- **669 isolated node(s):** `catalogRequest`, `catalogResponse`, `showSlide`, `linkSection`, `linkSectionAck` (+664 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1058 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **37 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AppViewModel` connect `AppViewModel` to `LyricEditorView`, `LyricSlide`, `Treatment`, `SimplePlaySyncDisplayState`, `.showPresentation`, `SwiftUI`, `VideoPlaybackController`, `PlaylistEditorSheet`, `MediaThumbnailView`, `SlideGridView`, `.scaleToFit`, `.activateBackgroundAsset`, `Identifiable`, `Sendable`, `PresentationVideoControls`, `GlobalStyleEditorContent`, `LibraryPlaylist`, `YouTubePlaybackController`, `BiblePresentationSheet`, `.showPresentation`, `LyricSlideTag`, `BibleVersionRepository`, `PresentationState`, `MainView`, `BibleSearchEngine`, `SlideTransitionTextContainer`, `.init`, `BibleXMLDocumentPicker`, `String`, `LyricTheme`, `DefaultBackgroundSettings`, `GlobalStyleEditorView`, `VideoPlaybackMode`, `MediaAssetKind`, `.importLyricsFromClipboard`, `BibleSlideGridView`, `PresentationPreviewView`, `SettingsSheet`, `.videoID`, `Equatable`?**
  _High betweenness centrality (0.185) - this node is a cross-community bridge._
- **Are the 19 inferred relationships involving `AppViewModel` (e.g. with `.body` and `LvoqShowApp`) actually correct?**
  _`AppViewModel` has 19 INFERRED edges - model-reasoned connections that need verification._
- **What connects `catalogRequest`, `catalogResponse`, `showSlide` to the rest of the system?**
  _669 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `TextFrameEditorCanvas` be split into smaller, more focused modules?**
  _Cohesion score 0.1310344827586207 - nodes in this community are weakly interconnected._
- **Why does `SwiftUI` connect `SwiftUI` to `LyricSlideLivePreview`, `AdaptivePresentationText`, `MediaSectionKind`, `BackgroundFitToolbar`, `TextFrameEditorCanvas`, `DisplayInfoSheet`, `LyricEditorView`, `TransitionSpeedControl`, `Treatment`, `Foundation`, `SequentialWordTransitionModifier`, `MediaThumbnailLayoutStyle`, `content`, `SimplePlaySyncDisplayState`, `AppTourStep`, `SlideWorkspaceMediaTile`, `SlideGridView`, `ExplicitLinePresentationText`, `ThemeSavePromptSheet`, `.configure`, `LibraryMorphSearchHeader`, `ProbeView`, `TypewriterRevealText`, `LibraryPlaylist`, `LyricEditorSlideRail`, `.normalize`, `YouTubePlaybackController`, `TextAnimationStylePreset`, `BiblePresentationSheet`, `LyricEditorHeaderBar`, `ProTextSegmentView`, `BlurredBackgroundLayer`, `MediaLibraryLayout`, `IOSLyricSourceSelectionScroller`, `.init`, `MainView`, `SlideStyleControlsView`, `SlideTransitionTextContainer`, `LyricsLibraryPanelView`, `BibleXMLDocumentPicker`, `MetalTextEffectRenderer`, `ClearerAnchorView`, `LyricTheme`, `DefaultBackgroundSettings`, `SlideDetailEditorView`, `AppLocalization`, `StickyPreviewEditorLayout`, `PlaylistGlassModal.swift`, `MacWindowConfigurator`, `GlobalStyleEditorView`, `VideoPlaybackMode`, `BibleSlideGridView`, `PresentationFontFamily`, `ViewModifier`, `.linearGradient`, `SlideAttachedMediaCueView`, `Image`, `SettingsSheet`?**
  _High betweenness centrality (0.085) - this node is a cross-community bridge._
- **Are the 33 inferred relationships involving `LyricSlide` (e.g. with `.rebuildAttachedMediaAssetIDs()` and `.refreshAttachedMediaAssetIDs()`) actually correct?**
  _`LyricSlide` has 33 INFERRED edges - model-reasoned connections that need verification._
- **Should `LyricEditorView` be split into smaller, more focused modules?**
  _Cohesion score 0.052083333333333336 - nodes in this community are weakly interconnected._