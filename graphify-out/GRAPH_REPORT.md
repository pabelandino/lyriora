# Graph Report - LvoqShow  (2026-12-21)

## Corpus Check
- 186 files · ~98,867 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 14 file(s) not represented in the graph (top: .xml 3, (none) 2, .xcstrings 2)

## Summary
- 3711 nodes · 8946 edges · 207 communities (138 shown, 69 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 732 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `32a877e1`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- PresentationTextConfiguration
- LyricSlide
- SlideTransitionTextContainer
- Entry
- TextFrameEditorCanvas
- LyricEditorView
- .resolvedMetrics
- .resolved
- AppViewModel
- ExternalDisplaySceneCoordinator
- Treatment
- Bible
- SequentialWordTransitionModifier
- TestError
- BibleThemeQuickPicker
- RichTextSlide
- AppTourStep
- TextAnimationEditorSection
- VideoPlaybackController
- SwiftUI
- Equatable
- .linearGradient
- SlideGridView
- AppTour
- TextAnimationTarget
- TextFrameGeometry
- AdaptivePresentationText
- .scaleToFit
- PresentationContentView
- AppLocalization
- String
- Handle
- .mediaAsset
- Sendable
- BackgroundContentMode
- DefaultBackgroundPreset
- ProbeView
- GlobalStyleEditorContent
- LyricTheme
- TextEffectUniforms
- IOSLyricSourceSelectionScroller
- LibraryPlaylist
- .normalize
- SettingsSheet
- Settings
- LyricDocument
- CodableColor
- View
- BiblePresentationSlide
- LyricEditor
- TextAnimationStylePreset
- SlideWorkspaceMediaTile
- .referenceHints
- Identifiable
- LocalFileImageBackground
- LyrioraUITests
- .showPresentation
- TextAnimationKind
- CenterPanelView
- ProTextSegmentView
- String
- SlideDetailEditorView
- .matches
- LyricEditorSlideRail
- ClearerAnchorView
- Identifiable
- .init
- TextStyle
- MainView
- Source
- SlideTextStyle
- PresentationPreviewView
- BackgroundFitToolbar
- SimplePlaySyncDisplayState
- TextStyleSlidePreviewNavigator
- CodingKeys
- YouTubeEmbedBackgroundView.swift
- AppLocale
- BibleXMLDocumentPicker
- SlideThumbnailView
- .passageMenu
- PresentationFontPickerSheet
- PresentationAnimationQuality
- CodingKeys
- LibraryMorphSearchHeader
- ZipError
- LyricPlaySyncMessageKind
- ArtDirection
- ThemeSavePromptSheet
- MediaSectionKind
- DefaultBackgroundCreditLabel
- MetalTextEffectRenderer
- .parse
- ParsedSlideText
- PlaylistGlassModal.swift
- AppTourStore
- PlayerLayerView
- .body
- PresentationTextVerticalAlignment
- ThemePrompt
- GlassIconButton
- MediaAsset
- SlideWorkspaceItem
- .readImportPayload
- PlaylistEditorSheet
- LyricImportError
- BibleSlideGridView
- LyricImportParser
- GlassIconButton
- Kind
- PresentationFontFamily
- TextAnimationAssignment
- BlurredBackgroundLayer
- .manualPassageCard
- LyricCardView
- ProPresenterPresentationParser
- PresentationFontWeight
- VideoAssetMetadataLoader
- PresentationTextHorizontalAlignment
- .pixelSize
- Orientation
- YouTubeEmbedWebViewRepresentable
- CLAUDE.md
- .claude/CLAUDE.md
- LyricSlideLivePreview
- .inflateDeflate
- PlaylistPickerSheet
- ExternalDisplayInfo
- .range
- PlaylistMediaPreview
- .text
- PresentationVideoControls
- Equatable
- TransitionSpeedControl
- Codable
- MediaImportToolbarButton
- SlideWorkspaceMissingMediaTile
- .parse
- SlideTextFrame
- .init
- WorkspaceDevice
- .showPresentation
- MediaThumbnailView
- BibleVersionDisplayFormatter
- Foundation
- PresentationBackgroundPreference
- DefaultBackgroundSettings
- LyricEditorLifecycleModifier
- CodingKeys
- LvoqShowApp
- BiblePresentationSheet
- LyricSlideTag
- MediaLibraryLayout
- ArtDirectionMoodSheet
- .makeSlides
- SlideStyleControlsView
- .parse
- DefaultBackgroundSettings
- ContentView
- MacWindowConfigurator
- GlassMorphAnimation.swift
- PresentationBackgroundView

## God Nodes (most connected - your core abstractions)
1. `AppViewModel` - 255 edges
2. `LyricSlide` - 105 edges
3. `TextAnimationKind` - 81 edges
4. `Image` - 71 edges
5. `LyricEditorView` - 70 edges
6. `SlideAnimationProfile` - 69 edges
7. `GlobalStyleEditorContent` - 51 edges
8. `PresentationTextConfiguration` - 51 edges
9. `ExternalDisplayManager` - 51 edges
10. `AnimatedPresentationText` - 50 edges

## Surprising Connections (you probably didn't know these)
- `.availableVerseCount` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Bible/BiblePresentationSheet.swift → LvoqShow/ViewModels/AppViewModel.swift
- `.indexedVerses` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Bible/BiblePresentationSheet.swift → LvoqShow/ViewModels/AppViewModel.swift
- `.visibleBibleVersions` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Bible/BiblePresentationSheet.swift → LvoqShow/ViewModels/AppViewModel.swift
- `.activeTheme` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Modals/LyricEditorView.swift → LvoqShow/ViewModels/AppViewModel.swift
- `.allItemIDs` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Modals/PlaylistSheets.swift → LvoqShow/ViewModels/AppViewModel.swift

## Import Cycles
- None detected.

## Communities (207 total, 69 thin omitted)

### Community 0 - "PresentationTextConfiguration"
Cohesion: 0.14
Nodes (5): PresentationTextConfiguration, .contentAlignment, SlideTextStyle, PresentationTextMeasurer, .resolvedConfiguration

### Community 1 - "LyricSlide"
Cohesion: 0.09
Nodes (9): .slides, slow, upbeat, LyricSlide, .selectedSlide, KineticTypographyDirectorTests, .aliveLyric, .longLine (+1 more)

### Community 2 - "SlideTransitionTextContainer"
Cohesion: 0.05
Nodes (25): LyricPlaySyncServer, State, failed, ready, starting, stopped, LyricPlaySyncTransportError, emptyResponse (+17 more)

### Community 3 - "Entry"
Cohesion: 0.17
Nodes (15): LocalImageCache, BoxedEntry, CacheKey, Entry, .body, SlideWorkspaceMediaThumbnailImage, .body, .mediaPreview (+7 more)

### Community 4 - "TextFrameEditorCanvas"
Cohesion: 0.14
Nodes (9): TextFrameEditorCanvas, .editGesture, .guideColor, Interaction, move, resize, .screenScale, .selectionChrome (+1 more)

### Community 5 - "LyricEditorView"
Cohesion: 0.05
Nodes (29): sourceSections, LyricEditorNavigationOption, .id, lyrics, .systemImage, .title, typography, LyricEditorView (+21 more)

### Community 7 - ".resolved"
Cohesion: 0.25
Nodes (5): ResolvedBackgroundContentMode, fill, fit, .resolvedMode, .resolvedContentMode

### Community 8 - "AppViewModel"
Cohesion: 0.04
Nodes (26): .lyrics, AppViewModel, .airSignature, .bibleSlides, .canRestoreImportedSlideBackground, .canRestoreSlideBackgroundCue, .hasControllableVideoBackgroundSelected, .hasCustomBackgroundSelected (+18 more)

### Community 10 - "Treatment"
Cohesion: 0.10
Nodes (22): LyricMotionMood, KineticTypographyDirector, PassStyle, .contrastHeroEntrance, .contrastQuietEntrance, .marqueeEntrance, .posterEntrance, .reversed (+14 more)

### Community 11 - "Bible"
Cohesion: 0.16
Nodes (22): Bible, .allLanguages, .book, .chapter, .close, .emptyLibrary, .goToPassage, .importPrompt (+14 more)

### Community 12 - "SequentialWordTransitionModifier"
Cohesion: 0.08
Nodes (17): AnimatedTextSegmentModifier, SequentialWordTransitionModifier, .animatableData, .layoutSegmentIndex, .layoutTotalWords, SlideTransitionModifier, .animatableData, TextAnimationEffects (+9 more)

### Community 13 - "TestError"
Cohesion: 0.13
Nodes (11): MediaRepositoryError, invalidYouTubeLink, MetadataError, cancelled, thumbnailFailed, LocalImageDecoderTests, TestError, failedToCreateContext (+3 more)

### Community 14 - "BibleThemeQuickPicker"
Cohesion: 0.24
Nodes (4): BibleThemeQuickPicker, .body, BibleTransitionStyleSection, .body

### Community 16 - "AppTourStep"
Cohesion: 0.05
Nodes (32): AppTourAnchorID, bible, clear, display, effects, lyrics, media, preview (+24 more)

### Community 17 - "TextAnimationEditorSection"
Cohesion: 0.11
Nodes (16): .label, TextAnimationEditorSection, .activeEffectKind, .activeTransitionKind, .animationResetToolbar, .animationStatusSummary, .body, .effectAssignmentControls (+8 more)

### Community 19 - "SwiftUI"
Cohesion: 0.19
Nodes (5): AppKit, AVFoundation, AVKit, SwiftUI, UIKit

### Community 20 - "Equatable"
Cohesion: 0.29
Nodes (5): BibleBookIndex, BibleChapterIndex, .verseCount, BibleVerseIndex, ParserDelegate

### Community 22 - "SlideGridView"
Cohesion: 0.11
Nodes (14): SlideGridView, .body, .canStepBackward, .canStepForward, .currentNavigationIndex, .isSearching, .orderedSlides, .slideCounterLabel (+6 more)

### Community 23 - "AppTour"
Cohesion: 0.12
Nodes (31): AppTour, .bibleBody, .bibleHighlight, .bibleTitle, .clearBody, .clearHighlight, .clearTitle, .displayBody (+23 more)

### Community 24 - "TextAnimationTarget"
Cohesion: 0.10
Nodes (17): AnimationApplyScope, allSlides, currentSlide, .id, .label, CodingKeys, assignments, effectAssignments (+9 more)

### Community 25 - "TextFrameGeometry"
Cohesion: 0.16
Nodes (8): TextFrameGeometry, Guide, .id, Metrics, .boxRect, ResizeDraft, SnapCandidate, TextFrameGeometryTests

### Community 26 - "AdaptivePresentationText"
Cohesion: 0.07
Nodes (23): .body, AdaptivePresentationText, .body, .lines, .body, EditorAdaptivePresentationText, .body, .displayText (+15 more)

### Community 27 - ".scaleToFit"
Cohesion: 0.15
Nodes (8): PresentationLayout, .presentationLayoutCanvasSize, .canvasAspectRatio, .canvasSize, StickyPreviewEditorLayout, .body, .previewSection, .stickyBackground

### Community 28 - "PresentationContentView"
Cohesion: 0.14
Nodes (10): BibleCitationDragSpace, BiblePresentationFooterView, .body, .citation, .dragGesture, ExternalPresentationView, .body, PresentationContentView (+2 more)

### Community 29 - "AppLocalization"
Cohesion: 0.16
Nodes (7): AppLocaleEnvironmentModifier, AppLocalization, .environmentLocale, .resolvedLocale, Bundle, View, ObjectiveC

### Community 30 - "String"
Cohesion: 0.15
Nodes (6): PendingLyricMediaLinks, ProPresenterImportOptions, ProPresenterImportProgress, ProPresenterPlaylistImporter, LoadedPresentation, ProPresenterPlaylistImportResult

### Community 31 - "Handle"
Cohesion: 0.12
Nodes (16): Handle, .accessibilityName, bottom, bottomLeading, bottomTrailing, .id, leading, .resizeMode (+8 more)

### Community 32 - ".mediaAsset"
Cohesion: 0.17
Nodes (4): .activePresentationBackground, .resolvedPresentationBackgroundAsset, .selectedBackgroundAsset, .slideCueBackgroundAsset

### Community 33 - "Sendable"
Cohesion: 0.11
Nodes (21): LinkSectionCommand, LyricAirSnapshot, LyricPlaySync, LyricPlaySyncCodec, LyricPlaySyncMediaKind, image, video, LyricPlaySyncMessage (+13 more)

### Community 34 - "BackgroundContentMode"
Cohesion: 0.12
Nodes (8): VideoSeekRequest, VideoProgressReporter, LoopingVideoBackground, .body, LoopingVideoBackgroundRepresentable, Coordinator, LoopingVideoPlayerView, VideoPlayerConfigurator

### Community 35 - "DefaultBackgroundPreset"
Cohesion: 0.09
Nodes (16): DefaultBackgroundMeshStyle, .colors, daylightWaves, morningHaze, twilightWaves, violetDusk, .wavePoints, DefaultBackgroundPreset (+8 more)

### Community 36 - "ProbeView"
Cohesion: 0.15
Nodes (9): .body, DefaultBackgroundMeshView, .body, IOSWindowAppearanceProbe, ProbeView, MacWindowAppearanceProbe, ProbeView, WindowAppearanceProbe (+1 more)

### Community 37 - "GlobalStyleEditorContent"
Cohesion: 0.07
Nodes (21): KeyboardDismissal, GlobalStyleEditorContent, .animationProfileBinding, .body, .currentSlide, .displayedAnimationProfile, .displayedTypographyDirection, .editsSharedStyle (+13 more)

### Community 38 - "LyricTheme"
Cohesion: 0.08
Nodes (20): LyricTheme, ThemeRepository, ThemeRepositoryProtocol, .recentBibleThemes, ThemeGalleryView, .body, ThemeMiniPreview, .body (+12 more)

### Community 39 - "TextEffectUniforms"
Cohesion: 0.13
Nodes (10): lyricTextFragment(), lyricTextVertex(), TextEffectUniforms, chromaticStrength, glitchStrength, glowStrength, scanlineStrength, time (+2 more)

### Community 40 - "IOSLyricSourceSelectionScroller"
Cohesion: 0.08
Nodes (18): LyricEditorActionButton, LyricEditorChrome, LyricEditorHeaderBar, .body, LyricEditorHeaderButton, LyricEditorNavRow, .body, MacLyricEditorHeaderChrome (+10 more)

### Community 41 - "LibraryPlaylist"
Cohesion: 0.09
Nodes (15): LibraryPlaylist, LibraryPlaylistKind, image, lyric, .systemImage, video, PlaylistRepository, PlaylistRepositoryProtocol (+7 more)

### Community 43 - "SettingsSheet"
Cohesion: 0.09
Nodes (11): .styleSection, Metrics, SettingsSheet, .appTourSection, .bibleCitationSection, .body, .defaultBackgroundSection, .languagePickerSelection (+3 more)

### Community 44 - "Settings"
Cohesion: 0.25
Nodes (12): Settings, .bibleCitationDragHelp, .bibleCitationFooter, .bibleCitationReset, .bibleCitationSection, .bibleCitationToggle, .defaultBackgroundChooseLoaded, .defaultBackgroundEmpty (+4 more)

### Community 45 - "LyricDocument"
Cohesion: 0.07
Nodes (23): LyricDocument, .attachedMediaCount, CodingKeys, attachedMediaAssetIDs, colorSeed, createdAt, defaultBackgroundMediaAssetID, id (+15 more)

### Community 46 - "CodableColor"
Cohesion: 0.17
Nodes (5): WordColorCue, CodableColor, .color, WordColorMotion, WordColorMotionTests

### Community 47 - "View"
Cohesion: 0.16
Nodes (11): AnimatedPresentationText, .allowsEffectTimelineUpdates, .animatedBody, .hasWordColorMotion, .kineticWords, .proRenderQuality, .shouldRenderAnimatedContent, .shouldRunEffectTimeline (+3 more)

### Community 48 - "BiblePresentationSlide"
Cohesion: 0.16
Nodes (10): BiblePresentationSlide, BibleReadingSession, .canGoPreviousInStrip, .previewSlide, BibleSearchHintKind, reference, textMatch, BibleVerseLocation (+2 more)

### Community 49 - "LyricEditor"
Cohesion: 0.15
Nodes (22): LyricEditor, .artist, .artistPlaceholder, .customSlide, .customStyle, .editTitle, .emptySlide, .importError (+14 more)

### Community 50 - "TextAnimationStylePreset"
Cohesion: 0.18
Nodes (5): TextAnimationStylePreset, .localizedName, .localizedSubtitle, TextAnimationPresetPicker, .body

### Community 51 - "SlideWorkspaceMediaTile"
Cohesion: 0.25
Nodes (4): SlideWorkspaceMediaTile, .body, .kindIcon, .kindLabel

### Community 52 - ".referenceHints"
Cohesion: 0.14
Nodes (8): BibleBookCatalog, BibleBookInfo, .id, .localizedName, BibleSearchHint, BibleSearchEngine, BibleSearchIndex, BibleSearchIndexEntry

### Community 53 - "Identifiable"
Cohesion: 0.10
Nodes (12): LyricEditorLaunch, PresentationFontDesign, `default`, .id, .label, monospaced, rounded, serif (+4 more)

### Community 54 - "LocalFileImageBackground"
Cohesion: 0.25
Nodes (5): DefaultBackgroundFilePhoto, .body, DefaultBackgroundPhoto, .body, LocalFileImageBackground

### Community 55 - "LyrioraUITests"
Cohesion: 0.15
Nodes (4): LyrioraUITests, LyrioraUITestsLaunchTests, .runsForEachTargetApplicationUIConfiguration, XCTest

### Community 56 - ".showPresentation"
Cohesion: 0.16
Nodes (3): ExternalDisplayManager, .displayMonitorInterval, .isExternalDisplayConnected

### Community 57 - "TextAnimationKind"
Cohesion: 0.04
Nodes (47): TextAnimationKind, assemble, .basicCases, blink, blinkSemiRotate, bounce, chromaticShift, echoTrail (+39 more)

### Community 58 - "CenterPanelView"
Cohesion: 0.25
Nodes (7): CenterPanelView, .presentationToolbar, .slideGridSection, WorkspaceDisplayToolbar, .displayButtonAccessibilityLabel, .iPadPortraitDetailWorkspace, .iPhoneLandscapeDetailWorkspace

### Community 60 - "String"
Cohesion: 0.17
Nodes (6): ProPresenterZipEntry, ProPresenterZipReader, CentralDirectoryRecord, EndOfCentralDirectory, Zip64EndOfCentralDirectory, Zip64ExtraField

### Community 61 - "SlideDetailEditorView"
Cohesion: 0.09
Nodes (14): LyricLanguage, .displayName, english, .id, spanish, unknown, LyricStyleProfile, .activeThemeName (+6 more)

### Community 62 - ".matches"
Cohesion: 0.14
Nodes (8): LibrarySearch, LyricDocument, .searchableText, MediaAsset, LibrarySearchHighlight, HighlightedSearchSnippetText, .body, .body

### Community 63 - "LyricEditorSlideRail"
Cohesion: 0.12
Nodes (12): tagStyles, LyricEditorSlideRail, .body, .emptyState, .header, .marksCustomStyle, .refreshID, .rows (+4 more)

### Community 64 - "ClearerAnchorView"
Cohesion: 0.23
Nodes (3): NavigationSplitViewBackgroundClearer, ClearerAnchorView, View

### Community 65 - "Identifiable"
Cohesion: 0.14
Nodes (8): BibleVersionManifest, BibleVersionRepository, .importableContentTypes, BibleVersionRepositoryProtocol, String, .nilIfEmpty, .prettyDisplayName, .selectedBibleVersion

### Community 66 - ".init"
Cohesion: 0.19
Nodes (8): BoxFitSizePreferenceKey, ScaledToFitBoxModifier, .scaleAmount, ScaledToFitWidthModifier, .fittedSize, .scaleAmount, View, WidthFitSizePreferenceKey

### Community 68 - "TextStyle"
Cohesion: 0.32
Nodes (11): TextStyle, .alignBottom, .alignCenter, .alignLeft, .alignMiddle, .alignRight, .alignTop, .weightBold (+3 more)

### Community 69 - "MainView"
Cohesion: 0.18
Nodes (8): MainView, .adaptiveWorkspace, .iPadPortraitWorkspace, .iPhoneLandscapeWorkspace, .iPhonePortraitPrompt, .landscapeWorkspace, WorkspaceLayout, .iPhoneLyricsPanelWidth

### Community 70 - "Source"
Cohesion: 0.40
Nodes (5): Source, liveContainer, liveWindow, sceneCoordinateSpace, screenBounds

### Community 72 - "PresentationPreviewView"
Cohesion: 0.13
Nodes (10): PresentationState, PresentationPreviewView, .canDragCitation, .isVideoBackground, .previewMetadataBar, .previewStage, .showsSlidePlaceholder, .showsVideoControls (+2 more)

### Community 74 - "BackgroundFitToolbar"
Cohesion: 0.11
Nodes (20): BackgroundContentMode, auto, fill, fit, .id, .label, landscape, portrait (+12 more)

### Community 75 - "SimplePlaySyncDisplayState"
Cohesion: 0.11
Nodes (17): SimplePlayConnectionIndicator, .body, .shouldAnimateGlow, SimplePlayConnectionInfoSheet, .body, .manualModeBinding, .state, .statusFooter (+9 more)

### Community 76 - "TextStyleSlidePreviewNavigator"
Cohesion: 0.23
Nodes (4): TextStyleSlidePreviewNavigator, .body, .positionTitle, .wandPresented

### Community 77 - "CodingKeys"
Cohesion: 0.05
Nodes (38): CodingKeys, centerX, centerY, isCustomPlacement, widthRatio, CodingKeys, defaultAnimationProfile, defaultStyle (+30 more)

### Community 78 - "YouTubeEmbedBackgroundView.swift"
Cohesion: 0.16
Nodes (12): YouTubeEmbedBackgroundView, .body, .playbackRequest, YouTubeEmbedLoader, YouTubeEmbedPlaybackRequest, YouTubeEmbedSession, YouTubeEmbedWebView, .body (+4 more)

### Community 79 - "AppLocale"
Cohesion: 0.17
Nodes (9): AppLocale, english, .id, .languageCode, .localizedName, portuguese, spanish, AppLocaleCatalog (+1 more)

### Community 80 - "BibleXMLDocumentPicker"
Cohesion: 0.09
Nodes (8): MacFileImportPanel, BibleImportPresentation, BibleImportRootModifier, BibleXMLDocumentPicker, Coordinator, UIViewController, View, UniformTypeIdentifiers

### Community 81 - "SlideThumbnailView"
Cohesion: 0.33
Nodes (4): SlideThumbnailView, .body, .textInset, .thumbnailScale

### Community 83 - "PresentationFontPickerSheet"
Cohesion: 0.28
Nodes (6): PresentationFontPicker, .body, PresentationFontPickerMetrics, PresentationFontPickerSheet, .body, .body

### Community 84 - "PresentationAnimationQuality"
Cohesion: 0.22
Nodes (7): PresentationAnimationQuality, .effectFrameInterval, live, preview, ProTextRenderQuality, live, preview

### Community 85 - "CodingKeys"
Cohesion: 0.14
Nodes (14): CodingKeys, animationProfile, backgroundMediaAssetID, id, importedBackgroundMediaAssetID, order, proPresenterLabel, simplePlaySectionID (+6 more)

### Community 86 - "LibraryMorphSearchHeader"
Cohesion: 0.12
Nodes (17): GlassCircleIcon, Layout, LibraryMorphSearchHeader, .body, .collapsedSearchButton, .controlSize, .isSearchActive, .localizedPlaceholder (+9 more)

### Community 87 - "ZipError"
Cohesion: 0.29
Nodes (7): ZipError, entryTooLarge, .errorDescription, invalidArchive, missingEntry, unreadableEntry, unsupportedCompression

### Community 88 - "LyricPlaySyncMessageKind"
Cohesion: 0.13
Nodes (15): LyricPlaySyncMessageKind, airFrame, catalogRequest, catalogResponse, error, linkSection, linkSectionAck, mediaCatalogRequest (+7 more)

### Community 89 - "ArtDirection"
Cohesion: 0.21
Nodes (15): ArtDirection, .cancel, .customStyleNote, .generateHelp, .inspectEmpty, .inspectHelp, .joyful, .moodMessage (+7 more)

### Community 90 - "ThemeSavePromptSheet"
Cohesion: 0.25
Nodes (3): ThemeSavePromptSheet, .header, .trimmedThemeName

### Community 91 - "MediaSectionKind"
Cohesion: 0.31
Nodes (5): MediaSectionFramesKey, .defaultValue, MediaSectionKind, images, videos

### Community 93 - "MetalTextEffectRenderer"
Cohesion: 0.08
Nodes (11): MetalTextEffectParameters, .isActive, MetalTextEffectRenderer, TextEffectUniformsMetal, MetalTextEffectSupport, MetalTextEffectContainer, .body, MetalTextEffectRepresentable (+3 more)

### Community 95 - "ParsedSlideText"
Cohesion: 0.09
Nodes (16): SlideAnimationProfile, .hasAnimations, .hasPersistentEffects, .hasProPersistentEffects, .hasTransition, .transitionsOnly, TextAnimationTarget, all (+8 more)

### Community 96 - "PlaylistGlassModal.swift"
Cohesion: 0.08
Nodes (27): content, .body, .body, .body, .body, PlaylistGlassColumn, .body, PlaylistGlassEmptyState (+19 more)

### Community 97 - "AppTourStore"
Cohesion: 0.21
Nodes (4): AppBranding, .displayName, AppTourStore, .hasCompleted

### Community 98 - "PlayerLayerView"
Cohesion: 0.12
Nodes (8): AVPlayerLayerRepresentable, PlayerLayerView, .layerClass, .playerLayer, AVPlayerLayerView, .body, AVPlayerViewRepresentable, .backgroundContent

### Community 99 - ".body"
Cohesion: 0.13
Nodes (11): .body, GlassPanel, .panelShape, LibrarySearchEmptyState, .body, PlaylistFilterBar, .body, MediaLibraryGridToggle (+3 more)

### Community 100 - "PresentationTextVerticalAlignment"
Cohesion: 0.12
Nodes (10): Alignment, PresentationTextVerticalAlignment, bottom, center, .id, .label, .swiftUI, top (+2 more)

### Community 101 - "ThemePrompt"
Cohesion: 0.35
Nodes (10): ThemePrompt, .defaultName, .dontSave, .exitMessage, .lyricMessage, .name, .namePlaceholder, .save (+2 more)

### Community 102 - "GlassIconButton"
Cohesion: 0.07
Nodes (22): .body, GlassCapsuleToolbar, .body, GlassControlBorderModifier, GlassControlChrome, GlassIconButton, .body, .foregroundColor (+14 more)

### Community 103 - "MediaAsset"
Cohesion: 0.06
Nodes (21): .index, MediaAsset, .listLabel, MediaAssetKind, image, video, WorkspaceMediaBundle, .isEmpty (+13 more)

### Community 104 - "SlideWorkspaceItem"
Cohesion: 0.33
Nodes (4): SlideWorkspaceItem, .id, media, slide

### Community 106 - "PlaylistEditorSheet"
Cohesion: 0.19
Nodes (8): PlaylistEditorSheet, .allItemIDs, .availableItems, .availableSearchPlaceholder, .body, .filteredAvailableItems, .resolvedPlaylist, .showsMediaPreview

### Community 107 - "LyricImportError"
Cohesion: 0.40
Nodes (5): LyricImportError, empty, .errorDescription, notText, unsupportedContent

### Community 108 - "BibleSlideGridView"
Cohesion: 0.15
Nodes (9): BibleSlideGridView, .canGoNext, .slideCounterLabel, .thumbnailWidth, BibleSlideThumbnailView, .borderColor, .borderWidth, .textConfiguration (+1 more)

### Community 109 - "LyricImportParser"
Cohesion: 0.20
Nodes (4): LyricImportParser, ParsedSections, LyricImportResult, LyricSectionParseResult

### Community 110 - "GlassIconButton"
Cohesion: 0.12
Nodes (10): VideoPlaybackMode, loop, .loopsVideo, playOnce, .toggled, Constants, PresentationActionsToolbar, .body (+2 more)

### Community 111 - "Kind"
Cohesion: 0.33
Nodes (6): Kind, blank, lowerThirdLabel, lyrics, mediaFile, other

### Community 112 - "PresentationFontFamily"
Cohesion: 0.09
Nodes (21): PresentationFontFamily, americanTypewriter, arial, avenirNext, baskerville, courierNew, didot, futura (+13 more)

### Community 113 - "TextAnimationAssignment"
Cohesion: 0.18
Nodes (8): .preferredEffectSelectionTarget, .preferredTransitionSelectionTarget, SlideTransitionState, .showsPersistentEffects, SlideTransitionTiming, TextAnimationAssignment, .appliesToGroup, .enterDuration

### Community 114 - "BlurredBackgroundLayer"
Cohesion: 0.33
Nodes (3): BlurredBackgroundLayer, BlurredBackgroundModifier, View

### Community 116 - "LyricCardView"
Cohesion: 0.13
Nodes (10): Layout, .trailingControlInset, LyricCardView, .footerShape, .overflowActions, LyricsLibraryPanelView, .deleteAlertBinding, .filteredLyrics (+2 more)

### Community 117 - "ProPresenterPresentationParser"
Cohesion: 0.16
Nodes (6): ProPresenterParsedPresentation, .hasImportableContent, ProPresenterPresentationCue, .displayName, ProPresenterPresentationParser, ProPresenterPresentationParserTests

### Community 118 - "PresentationFontWeight"
Cohesion: 0.11
Nodes (11): PresentationFontWeight, bold, .id, .label, medium, regular, semibold, .nsWeight (+3 more)

### Community 119 - "VideoAssetMetadataLoader"
Cohesion: 0.19
Nodes (4): VideoAssetMetadataLoader, Metadata, VideoDurationFormatter, .body

### Community 120 - "PresentationTextHorizontalAlignment"
Cohesion: 0.17
Nodes (8): PresentationTextHorizontalAlignment, center, .id, .label, leading, .swiftUI, .textAlignment, trailing

### Community 121 - ".pixelSize"
Cohesion: 0.22
Nodes (6): LocalImageDecoder, Tier, .maxPixelSize, presentation, thumbnail, .body

### Community 122 - "Orientation"
Cohesion: 0.67
Nodes (3): Orientation, horizontal, vertical

### Community 125 - "YouTubeEmbedWebViewRepresentable"
Cohesion: 0.19
Nodes (3): YouTubePlaybackController, YouTubeEmbedWebViewRepresentable, Coordinator

### Community 128 - "LyricSlideLivePreview"
Cohesion: 0.10
Nodes (16): LyricPreviewBackgroundStyle, borderOnly, settingsDefault, LyricSlideLivePreview, .body, .compactCanvasPreview, .compactHeight, .cornerRadius (+8 more)

### Community 131 - "PlaylistPickerSheet"
Cohesion: 0.14
Nodes (9): PlaylistPickerSheet, .createPlaylistCard, .filteredPlaylists, .importErrorBinding, .importSuccessBinding, .isSearching, .lyricsOnlyImportBinding, .proPresenterAllowedTypes (+1 more)

### Community 132 - "ExternalDisplayInfo"
Cohesion: 0.14
Nodes (5): ExternalDisplayInfo, .resolutionDescription, DisplayInfoSheet, .body, .statusDescription

### Community 134 - "PlaylistMediaPreview"
Cohesion: 0.39
Nodes (5): PlaylistImagePreview, PlaylistMediaPreview, .body, PlaylistVideoPreview, .body

### Community 135 - ".text"
Cohesion: 0.10
Nodes (23): L10n, App, .displayName, Background, .photoCredit, .photoCreditVisit, .photoCreditVisitHelp, Common (+15 more)

### Community 136 - "PresentationVideoControls"
Cohesion: 0.28
Nodes (6): .body, PresentationVideoControls, .activeDuration, .displayedCurrentTime, .sliderBinding, .usesYouTubePlayback

### Community 137 - "Equatable"
Cohesion: 0.16
Nodes (7): AppSettings, BibleCitationPlacement, .isStandard, PresentationTextSettings, BiblePresentationSettings, SettingsRepository, SettingsRepositoryProtocol

### Community 138 - "TransitionSpeedControl"
Cohesion: 0.20
Nodes (4): .defaultTransitionControls, TransitionSpeedControl, .body, .durationLabel

### Community 139 - "Codable"
Cohesion: 0.18
Nodes (9): LineTypographyTreatment, SlideTypographyDirection, TypographyComposition, contrast, flow, marquee, overlap, poster (+1 more)

### Community 140 - "MediaImportToolbarButton"
Cohesion: 0.10
Nodes (13): PhotosPickerDisplayNameResolver, .selectedPhotoItems, .selectedVideoItems, PickedImageFile, .transferRepresentation, PickedVideoFile, .transferRepresentation, VideoControlsReveal (+5 more)

### Community 142 - ".parse"
Cohesion: 0.14
Nodes (6): BibleXMLParser, BibleXMLParserError, .errorDescription, invalidFormat, parseFailed, LvoqShowTests

### Community 144 - ".init"
Cohesion: 0.24
Nodes (3): LyricRepository, .storageDirectoryURL, LyricRepositoryProtocol

### Community 145 - "WorkspaceDevice"
Cohesion: 0.33
Nodes (5): EnvironmentValues, .workspaceCompactLayout, WorkspaceDevice, .isPad, .isPhone

### Community 146 - ".showPresentation"
Cohesion: 0.11
Nodes (4): ExternalPresentationWindow, .canBecomeKey, .canBecomeMain, ExternalPresentationContainerViewController

### Community 148 - "MediaThumbnailView"
Cohesion: 0.06
Nodes (37): MediaLibraryExpandedOverlay, ClipboardLinkReader, .string, ImageLibrarySection, .imageAssetList, .isPlaylistFiltered, LocalFileThumbnailImage, LocalFileVideoThumbnail (+29 more)

### Community 152 - "BibleVersionDisplayFormatter"
Cohesion: 0.40
Nodes (3): BibleVersionDisplayFormatter, String, .nilIfEmpty

### Community 153 - "Foundation"
Cohesion: 0.12
Nodes (8): CoreGraphics, Foundation, ImageIO, LvoqShow, TextFrameGeometry.ResizeDraft, .boxRect, Observation, Testing

### Community 154 - "PresentationBackgroundPreference"
Cohesion: 0.33
Nodes (4): PresentationBackgroundPreference, followSlideCue, manual, none

### Community 166 - "DefaultBackgroundSettings"
Cohesion: 0.15
Nodes (5): DefaultBackgroundSettings, .customImageURL, .showsPhotoCredit, .usesBundledPhoto, DefaultBackgroundSettingsTests

### Community 169 - "LyricEditorLifecycleModifier"
Cohesion: 0.20
Nodes (5): LyricEditorLifecycleModifier, .importErrorPresented, .iosEditorRoot, .lyricIdentityBar, .macEditorRoot

### Community 174 - "CodingKeys"
Cohesion: 0.10
Nodes (21): CodingKeys, fontDesign, fontFamily, fontWeight, horizontalAlignment, horizontalPaddingRatio, isAdaptiveScalingEnabled, lineSpacing (+13 more)

### Community 182 - "BiblePresentationSheet"
Cohesion: 0.10
Nodes (16): BiblePresentationSheet, .availableVerseCount, .bibleAnimationBinding, .bibleStyleBinding, .hintsSection, .indexedVerses, .manualReferencePreview, .noVersesMessage (+8 more)

### Community 187 - "LyricSlideTag"
Cohesion: 0.10
Nodes (19): LyricSectionSource, LyricSlideTag, bridge, chorus, .displayName, .id, instrumental, .interfaceName (+11 more)

### Community 191 - "MediaLibraryLayout"
Cohesion: 0.16
Nodes (5): MediaLibraryLayout, .expandedGridColumns, .overlayPopTransition, .overlayScrimTransition, .expandedThumbSize

### Community 194 - "ArtDirectionMoodSheet"
Cohesion: 0.13
Nodes (7): ArtDirectionMoodSheet, .body, .artDirectionOverlay, TextStyleArtDirectionControls, .body, WordColorCheckbox, .body

### Community 197 - "SlideStyleControlsView"
Cohesion: 0.13
Nodes (9): WordFontSizeOverride, WordFontSizeResolver, SlideStyleControlsView, .fontSizeBinding, .horizontalMarginBinding, .layoutControls, .shadowControls, .verticalMarginBinding (+1 more)

### Community 207 - ".parse"
Cohesion: 0.16
Nodes (5): SlideTextMarkup, .presentationState, .navigationSlides, .parsedSampleText, .scopeTargets

### Community 215 - "DefaultBackgroundSettings"
Cohesion: 0.11
Nodes (13): PresentationBackground, .isYouTube, AppBackgroundAnimation, .transition, AppBackgroundView, .body, .layerIdentity, .shellBackground (+5 more)

### Community 233 - "PresentationBackgroundView"
Cohesion: 0.20
Nodes (8): ConfigurableDefaultGradientView, .scheme, .body, .body, PresentationBackgroundView, .body, DefaultBackgroundPreviewCard, .body

## Knowledge Gaps
- **682 isolated node(s):** `flow`, `poster`, `marquee`, `overlap`, `contrast` (+677 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1115 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **69 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AppViewModel` connect `AppViewModel` to `LyricSlide`, `SlideTransitionTextContainer`, `PlaylistPickerSheet`, `LyricEditorView`, `PresentationVideoControls`, `Equatable`, `MediaImportToolbarButton`, `.init`, `.showPresentation`, `VideoPlaybackController`, `MediaThumbnailView`, `SlideGridView`, `PresentationBackgroundPreference`, `.scaleToFit`, `PresentationContentView`, `.mediaAsset`, `Sendable`, `GlobalStyleEditorContent`, `LyricTheme`, `LibraryPlaylist`, `SettingsSheet`, `LvoqShowApp`, `BiblePresentationSlide`, `.referenceHints`, `Identifiable`, `BiblePresentationSheet`, `.showPresentation`, `CenterPanelView`, `Identifiable`, `MediaAsset`, `MainView`, `PresentationPreviewView`, `SimplePlaySyncDisplayState`, `.parse`, `BibleXMLDocumentPicker`, `DefaultBackgroundSettings`, `ContentView`, `.body`, `MediaAsset`, `PlaylistEditorSheet`, `BibleSlideGridView`, `GlassIconButton`, `LyricCardView`, `YouTubeEmbedWebViewRepresentable`?**
  _High betweenness centrality (0.168) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `AppViewModel` (e.g. with `.body` and `LvoqShowApp`) actually correct?**
  _`AppViewModel` has 21 INFERRED edges - model-reasoned connections that need verification._
- **What connects `flow`, `poster`, `marquee` to the rest of the system?**
  _682 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `PresentationTextConfiguration` be split into smaller, more focused modules?**
  _Cohesion score 0.14482758620689656 - nodes in this community are weakly interconnected._
- **Why does `LyricSlide` connect `LyricSlide` to `LyricSlideLivePreview`, `.range`, `LyricEditorView`, `AppViewModel`, `Equatable`, `Treatment`, `Codable`, `SlideGridView`, `TextAnimationTarget`, `Foundation`, `String`, `.mediaAsset`, `Sendable`, `GlobalStyleEditorContent`, `LyricDocument`, `Identifiable`, `LyricSlideTag`, `SlideDetailEditorView`, `LyricEditorSlideRail`, `.makeSlides`, `SlideStyleControlsView`, `TextStyleSlidePreviewNavigator`, `.parse`, `.slideStepButton`, `SlideThumbnailView`, `CodingKeys`, `.parse`, `ParsedSlideText`, `MediaAsset`, `SlideWorkspaceItem`, `LyricImportParser`?**
  _High betweenness centrality (0.075) - this node is a cross-community bridge._
- **Are the 41 inferred relationships involving `LyricSlide` (e.g. with `.rebuildAttachedMediaAssetIDs()` and `.refreshAttachedMediaAssetIDs()`) actually correct?**
  _`LyricSlide` has 41 INFERRED edges - model-reasoned connections that need verification._
- **Should `LyricSlide` be split into smaller, more focused modules?**
  _Cohesion score 0.09042553191489362 - nodes in this community are weakly interconnected._