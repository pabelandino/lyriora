# Graph Report - LvoqShow  (2026-12-14)

## Corpus Check
- 179 files · ~93,379 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 14 file(s) not represented in the graph (top: .xml 3, (none) 2, .xcstrings 2)

## Summary
- 3509 nodes · 8453 edges · 186 communities (135 shown, 51 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 694 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `bc2900ff`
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
- ThemeMiniPreview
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
- LibrarySearchHighlight
- PlaylistEditorSheet
- .activateBackgroundAsset
- AppTour
- TextAnimationTarget
- TextFrameGeometry
- ExplicitLinePresentationText
- .scaleToFit
- TextAnimationTarget
- ZipError
- String
- Handle
- Identifiable
- Sendable
- LoopingVideoBackgroundRepresentable
- BibleBookInfo
- ProbeView
- GlobalStyleEditorContent
- SlideAnimationProfile
- TextEffectUniforms
- IOSLyricSourceSelectionScroller
- LibraryPlaylist
- AppSettings
- MetalTextEffectRenderer
- BackgroundContentMode
- CodingKeys
- YouTubePlaybackController
- View
- .configure
- LyricEditor
- TextAnimationStylePreset
- TypewriterRevealText
- .referenceHints
- DefaultBackgroundPreset
- LyricDocument
- LyrioraUITests
- .showPresentation
- TextAnimationKind
- BibleVersionIndex
- ProTextSegmentView
- String
- SlideDetailEditorView
- LibrarySearchHighlight
- .measureSingleLine
- TextStyleSlidePreviewNavigator
- BibleVersionManifest
- .init
- BackgroundFitToolbar
- TextStyle
- MainView
- Source
- BibleThemeQuickPicker
- BibleVersionDisplayFormatter
- Equatable
- ClearerAnchorView
- CodingKey
- .normalize
- LyricsLibraryPanelView
- Bible
- MediaSectionKind
- BibleXMLDocumentPicker
- MetalTextEffectRepresentable
- AppSettings
- .range
- PresentationAnimationQuality
- CenterPanelView
- LibraryMorphSearchHeader
- LyricTheme
- LyricPlaySyncMessageKind
- ArtDirection
- GlassIconButton
- PresentationBackgroundView
- .init
- BibleSearchHint
- ThemeSavePromptSheet
- ParsedSlideText
- PlaylistGlassModal.swift
- .linearGradient
- PlayerLayerView
- ViewModifier
- .displayText
- ThemePrompt
- Edition
- MediaAssetKind
- AdaptivePresentationText
- PresentationTextHorizontalAlignment
- L10n
- GlobalStyleEditorView
- BibleSlideGridView
- LyricImportParser
- VideoPlaybackMode
- GlassToolbarIconSize
- PresentationFontFamily
- CodingKeys
- BlurredBackgroundLayer
- PresentationPreviewView
- .resolve
- ProPresenterPresentationParser
- DefaultBackgroundMeshStyle
- VideoAssetMetadataLoader
- .readImportPayload
- .init
- .textHints
- SettingsSheet
- .videoID
- TextStyleArtDirectionControls
- CLAUDE.md
- .claude/CLAUDE.md
- LyricSlideLivePreview
- .saveTheme
- LvoqShowApp
- AppBackgroundAnimation
- DisplayInfoSheet
- content
- .resolve
- TextFrameGeometryTests
- .shadowColor
- TransitionSpeedControl
- PresentationBackground
- PresentationBackgroundPreference
- MetalTextEffectRenderer.swift
- ProPresenterImportProgress
- SlideTextFrame
- AppLocale
- SlideWorkspaceMissingMediaTile
- .showPresentation
- PlaylistMediaPreview
- MediaThumbnailView
- GlassPanel.swift
- AppBranding
- WorkspaceMediaBundle
- AppTourStore
- Foundation
- SlideTextBlockPosition
- GlassMorphAnimation.swift
- SlideTypographyDirection
- LyricStyleProfile
- Kind
- .inflateDeflate
- LyricEditorSlideRail
- CodingKeys
- RichTextSlide
- CodingKeys
- BiblePresentationSheet
- LyricEditorHeaderBar
- LyricSlideTag
- MediaLibraryLayout
- .makeSlides
- SlideStyleControlsView
- PresentationBackgroundLayer
- MacWindowConfigurator
- WorkspaceCompactLayout.swift
- SlideAttachedMediaCueView

## God Nodes (most connected - your core abstractions)
1. `AppViewModel` - 251 edges
2. `LyricSlide` - 95 edges
3. `MediaAsset` - 85 edges
4. `TextAnimationKind` - 81 edges
5. `LyricEditorView` - 70 edges
6. `SlideAnimationProfile` - 69 edges
7. `Image` - 67 edges
8. `ExternalDisplayManager` - 51 edges
9. `PresentationTextConfiguration` - 49 edges
10. `GlobalStyleEditorContent` - 49 edges

## Surprising Connections (you probably didn't know these)
- `.preferredLanguageCode` --calls--> `AppLocale`  [INFERRED]
  LvoqShow/Services/BundledBibleCatalog.swift → LvoqShow/Localization/AppLocale.swift
- `.availableVerseCount` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Bible/BiblePresentationSheet.swift → LvoqShow/ViewModels/AppViewModel.swift
- `.indexedVerses` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Bible/BiblePresentationSheet.swift → LvoqShow/ViewModels/AppViewModel.swift
- `.visibleBibleVersions` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Bible/BiblePresentationSheet.swift → LvoqShow/ViewModels/AppViewModel.swift
- `.activeTheme` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Modals/LyricEditorView.swift → LvoqShow/ViewModels/AppViewModel.swift

## Import Cycles
- None detected.

## Communities (186 total, 51 thin omitted)

### Community 0 - "PresentationTextConfiguration"
Cohesion: 0.16
Nodes (5): PresentationTextConfiguration, .contentAlignment, SlideTextStyle, .emptyLinePlaceholder, .resolvedConfiguration

### Community 1 - "LyricSlide"
Cohesion: 0.09
Nodes (8): slow, upbeat, LyricSlide, LyricSlideMetadataPreservation, KineticTypographyDirectorTests, .aliveLyric, .longLine, .verse

### Community 2 - "SlideTransitionTextContainer"
Cohesion: 0.06
Nodes (21): LyricPlaySyncServer, State, failed, ready, starting, stopped, LyricPlaySyncTransportError, emptyResponse (+13 more)

### Community 3 - "Entry"
Cohesion: 0.28
Nodes (6): LocalImageCache, BoxedEntry, CacheKey, Entry, .body, .body

### Community 4 - "TextFrameEditorCanvas"
Cohesion: 0.13
Nodes (10): TextFrameEditorCanvas, .body, .editGesture, .guideColor, Interaction, move, resize, .screenScale (+2 more)

### Community 5 - "LyricEditorView"
Cohesion: 0.05
Nodes (32): LyricEditorNavigationOption, .id, lyrics, .systemImage, .title, typography, LyricEditorLifecycleModifier, .importErrorPresented (+24 more)

### Community 7 - "ThemeMiniPreview"
Cohesion: 0.15
Nodes (14): ThemeGalleryView, .body, ThemeMiniPreview, .body, ThemePickerCard, .body, ThemePickerMenu, .body (+6 more)

### Community 8 - "AppViewModel"
Cohesion: 0.04
Nodes (29): BibleVersionRepositoryProtocol, AppViewModel, .airSignature, .bibleSlides, .canRestoreImportedSlideBackground, .canRestoreSlideBackgroundCue, .hasControllableVideoBackgroundSelected, .hasCustomBackgroundSelected (+21 more)

### Community 10 - "Treatment"
Cohesion: 0.10
Nodes (22): LyricMotionMood, .displayName, KineticTypographyDirector, PassStyle, .contrastHeroEntrance, .contrastQuietEntrance, .marqueeEntrance, .posterEntrance (+14 more)

### Community 11 - "SlideWorkspaceMediaTile"
Cohesion: 0.21
Nodes (7): SlideWorkspaceMediaThumbnailImage, SlideWorkspaceMediaTile, .body, .kindIcon, .kindLabel, .mediaPreview, SlideWorkspaceMediaVideoThumbnail

### Community 12 - "SequentialWordTransitionModifier"
Cohesion: 0.14
Nodes (10): AnimatedTextSegmentModifier, SequentialWordTransitionModifier, .animatableData, .layoutSegmentIndex, .layoutTotalWords, SlideTransitionModifier, .animatableData, TextAnimationEffects (+2 more)

### Community 13 - "TestError"
Cohesion: 0.13
Nodes (11): MediaRepositoryError, invalidYouTubeLink, MetadataError, cancelled, thumbnailFailed, LocalImageDecoderTests, TestError, failedToCreateContext (+3 more)

### Community 14 - "SlideGridView"
Cohesion: 0.05
Nodes (30): SlideGridView, .slideGridHeader, .slideZoomControl, .thumbnailWidth, .workspaceHasTimelineContent, SlideThumbnailView, .body, .textInset (+22 more)

### Community 15 - "LocalFileImageBackground"
Cohesion: 0.16
Nodes (12): LocalImageDecoder, Tier, .maxPixelSize, presentation, thumbnail, .body, LocalFileImageBackground, .body (+4 more)

### Community 16 - "AppTourStep"
Cohesion: 0.05
Nodes (32): AppTourAnchorID, bible, clear, display, effects, lyrics, media, preview (+24 more)

### Community 17 - "TextAnimationEditorSection"
Cohesion: 0.13
Nodes (14): TextAnimationEditorSection, .activeEffectKind, .activeTransitionKind, .animationStatusSummary, .body, .effectAssignmentControls, .previewWordCount, .proEffectSection (+6 more)

### Community 19 - "SwiftUI"
Cohesion: 0.20
Nodes (5): AppKit, AVFoundation, AVKit, SwiftUI, UIKit

### Community 21 - "PlaylistEditorSheet"
Cohesion: 0.19
Nodes (8): PlaylistEditorSheet, .allItemIDs, .availableItems, .availableSearchPlaceholder, .body, .filteredAvailableItems, .resolvedPlaylist, .showsMediaPreview

### Community 23 - "AppTour"
Cohesion: 0.12
Nodes (31): AppTour, .bibleBody, .bibleHighlight, .bibleTitle, .clearBody, .clearHighlight, .clearTitle, .displayBody (+23 more)

### Community 24 - "TextAnimationTarget"
Cohesion: 0.10
Nodes (18): CodingKeys, assignments, effectAssignments, effectFallback, effectIntensity, effectSpeed, fallbackAnimation, transitionAssignments (+10 more)

### Community 25 - "TextFrameGeometry"
Cohesion: 0.20
Nodes (9): TextFrameGeometry, Guide, .id, Metrics, .boxRect, ResizeDraft, SnapCandidate, .body (+1 more)

### Community 26 - "ExplicitLinePresentationText"
Cohesion: 0.14
Nodes (13): .body, EditorAdaptivePresentationText, .displayText, EditorPreviewSizing, exact, scaledApproximation, EnvironmentValues, .previewContainerSize (+5 more)

### Community 27 - ".scaleToFit"
Cohesion: 0.15
Nodes (8): PresentationLayout, .presentationLayoutCanvasSize, .canvasAspectRatio, .canvasSize, StickyPreviewEditorLayout, .body, .previewSection, .stickyBackground

### Community 28 - "TextAnimationTarget"
Cohesion: 0.20
Nodes (7): .preferredEffectSelectionTarget, .preferredTransitionSelectionTarget, SlideTransitionState, .showsPersistentEffects, SlideTransitionTiming, TextAnimationAssignment, .appliesToGroup

### Community 29 - "ZipError"
Cohesion: 0.18
Nodes (9): BibleXMLParser, BibleXMLParserError, .errorDescription, invalidFormat, parseFailed, ImportError, emptyPlaylist, .errorDescription (+1 more)

### Community 30 - "String"
Cohesion: 0.16
Nodes (4): PendingLyricMediaLinks, ProPresenterImportOptions, ProPresenterPlaylistImporter, LoadedPresentation

### Community 31 - "Handle"
Cohesion: 0.12
Nodes (16): Handle, .accessibilityName, bottom, bottomLeading, bottomTrailing, .id, leading, .resizeMode (+8 more)

### Community 32 - "Identifiable"
Cohesion: 0.08
Nodes (22): AppLocale, english, .id, .languageCode, .localizedName, portuguese, spanish, AppLocaleCatalog (+14 more)

### Community 33 - "Sendable"
Cohesion: 0.13
Nodes (18): LinkSectionCommand, LyricAirSnapshot, LyricPlaySync, LyricPlaySyncCodec, LyricPlaySyncMediaKind, image, video, LyricPlaySyncMessage (+10 more)

### Community 34 - "LoopingVideoBackgroundRepresentable"
Cohesion: 0.16
Nodes (6): VideoSeekRequest, LoopingVideoBackground, .body, LoopingVideoBackgroundRepresentable, Coordinator, LoopingVideoPlayerView

### Community 35 - "BibleBookInfo"
Cohesion: 0.25
Nodes (6): BibleBookCatalog, BibleBookInfo, .id, .localizedName, .manualReferencePreview, .selectedBook

### Community 36 - "ProbeView"
Cohesion: 0.16
Nodes (8): .body, DefaultBackgroundMeshView, IOSWindowAppearanceProbe, ProbeView, MacWindowAppearanceProbe, ProbeView, WindowAppearanceProbe, .body

### Community 37 - "GlobalStyleEditorContent"
Cohesion: 0.09
Nodes (18): GlobalStyleEditorContent, .animationProfileBinding, .body, .currentSlide, .displayedAnimationProfile, .displayedTypographyDirection, .editsSharedStyle, .lyricDefaultAnimationBinding (+10 more)

### Community 38 - "SlideAnimationProfile"
Cohesion: 0.10
Nodes (9): SlideAnimationProfile, .hasAnimations, .hasPersistentEffects, .hasProPersistentEffects, .hasTransition, .transitionsOnly, BibleTransitionStyleSection, .body (+1 more)

### Community 39 - "TextEffectUniforms"
Cohesion: 0.13
Nodes (10): lyricTextFragment(), lyricTextVertex(), TextEffectUniforms, chromaticStrength, glitchStrength, glowStrength, scanlineStrength, time (+2 more)

### Community 40 - "IOSLyricSourceSelectionScroller"
Cohesion: 0.15
Nodes (7): IOSLyricSourceSelectionScroller, Coordinator, .lyricSourcePane, LyricSourceSelectionScroller, .body, MacLyricSourceSelectionScroller, Coordinator

### Community 41 - "LibraryPlaylist"
Cohesion: 0.06
Nodes (26): LibraryPlaylist, LibraryPlaylistKind, image, lyric, .systemImage, .title, video, PlaylistRepository (+18 more)

### Community 42 - "AppSettings"
Cohesion: 0.14
Nodes (9): AppSettings, PresentationTextSettings, BiblePresentationSettings, SettingsRepository, SettingsRepositoryProtocol, DefaultBackgroundSettings, Orientation, horizontal (+1 more)

### Community 44 - "BackgroundContentMode"
Cohesion: 0.10
Nodes (18): BackgroundContentMode, auto, fill, fit, .id, .label, landscape, portrait (+10 more)

### Community 45 - "CodingKeys"
Cohesion: 0.11
Nodes (18): CodingKeys, attachedMediaAssetIDs, colorSeed, createdAt, defaultBackgroundMediaAssetID, id, importedDefaultBackgroundMediaAssetID, language (+10 more)

### Community 46 - "YouTubePlaybackController"
Cohesion: 0.08
Nodes (17): YouTubeMetadataLoader, OEmbedResponse, YouTubePlaybackController, YouTubeEmbedBackgroundView, .body, .playbackRequest, YouTubeEmbedLoader, YouTubeEmbedPlaybackRequest (+9 more)

### Community 47 - "View"
Cohesion: 0.16
Nodes (10): AnimatedPresentationText, .allowsEffectTimelineUpdates, .animatedBody, .kineticWords, .proRenderQuality, .shouldRenderAnimatedContent, .shouldRunEffectTimeline, .widthFill (+2 more)

### Community 49 - "LyricEditor"
Cohesion: 0.16
Nodes (23): LyricEditor, .artist, .artistPlaceholder, .customSlide, .customStyle, .editTitle, .emptySlide, .importError (+15 more)

### Community 50 - "TextAnimationStylePreset"
Cohesion: 0.22
Nodes (3): TextAnimationStylePreset, TextAnimationPresetPicker, .body

### Community 51 - "TypewriterRevealText"
Cohesion: 0.21
Nodes (7): TypewriterRevealText, .body, .cursorVisible, .visibleCharacterCount, TypewriterTransitionModifier, .animatableData, View

### Community 53 - "DefaultBackgroundPreset"
Cohesion: 0.12
Nodes (12): .body, DefaultBackgroundPhoto, .body, DefaultBackgroundPreset, daylightWaves, .id, .isAdaptive, .label (+4 more)

### Community 54 - "LyricDocument"
Cohesion: 0.15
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

### Community 58 - "BibleVersionIndex"
Cohesion: 0.20
Nodes (8): BiblePresentationSlide, BibleReadingSession, .canGoPreviousInStrip, .previewSlide, BibleVersionIndex, BibleSlideBuilder, .header, .body

### Community 60 - "String"
Cohesion: 0.13
Nodes (13): ProPresenterZipEntry, ProPresenterZipReader, CentralDirectoryRecord, EndOfCentralDirectory, Zip64EndOfCentralDirectory, Zip64ExtraField, ZipError, entryTooLarge (+5 more)

### Community 61 - "SlideDetailEditorView"
Cohesion: 0.10
Nodes (12): LyricLanguage, .displayName, english, .id, spanish, unknown, SlideDetailEditorView, .activeStyle (+4 more)

### Community 62 - "LibrarySearchHighlight"
Cohesion: 0.21
Nodes (4): LibrarySearch, LibrarySearchHighlight, HighlightedSearchSnippetText, .body

### Community 63 - ".measureSingleLine"
Cohesion: 0.27
Nodes (4): PresentationTextMeasurer, .lines, .body, .lines

### Community 64 - "TextStyleSlidePreviewNavigator"
Cohesion: 0.22
Nodes (4): TextStyleSlidePreviewNavigator, .body, .positionTitle, .wandPresented

### Community 65 - "BibleVersionManifest"
Cohesion: 0.16
Nodes (5): BibleVersionManifest, BibleVersionRepository, .importableContentTypes, .selectedBibleVersion, .selectedVersionTitle

### Community 66 - ".init"
Cohesion: 0.20
Nodes (8): BoxFitSizePreferenceKey, ScaledToFitBoxModifier, .scaleAmount, ScaledToFitWidthModifier, .fittedSize, .scaleAmount, View, WidthFitSizePreferenceKey

### Community 67 - "BackgroundFitToolbar"
Cohesion: 0.20
Nodes (10): BackgroundFitBadgeLabel, .body, BackgroundFitToggleLabel, .body, BackgroundFitToolbar, .body, Constants, .expandedOptions (+2 more)

### Community 68 - "TextStyle"
Cohesion: 0.32
Nodes (11): TextStyle, .alignBottom, .alignCenter, .alignLeft, .alignMiddle, .alignRight, .alignTop, .weightBold (+3 more)

### Community 69 - "MainView"
Cohesion: 0.16
Nodes (9): ContentView, .body, MainView, .adaptiveWorkspace, .iPadPortraitWorkspace, .iPhoneLandscapeWorkspace, .iPhonePortraitPrompt, WorkspaceLayout (+1 more)

### Community 70 - "Source"
Cohesion: 0.40
Nodes (5): Source, liveContainer, liveWindow, sceneCoordinateSpace, screenBounds

### Community 71 - "BibleThemeQuickPicker"
Cohesion: 0.40
Nodes (3): .styleSection, BibleThemeQuickPicker, .body

### Community 72 - "BibleVersionDisplayFormatter"
Cohesion: 0.18
Nodes (5): BibleVersionDisplayFormatter, .prettyDisplayName, String, .nilIfEmpty, LvoqShowTests

### Community 73 - "Equatable"
Cohesion: 0.27
Nodes (6): BibleBookIndex, BibleChapterIndex, .verseCount, BibleVerseIndex, BibleVerseLocation, ParserDelegate

### Community 74 - "ClearerAnchorView"
Cohesion: 0.23
Nodes (3): NavigationSplitViewBackgroundClearer, ClearerAnchorView, View

### Community 75 - "CodingKey"
Cohesion: 0.20
Nodes (9): CodingKeys, centerX, centerY, isCustomPlacement, widthRatio, CodingKeys, defaultAnimationProfile, defaultStyle (+1 more)

### Community 77 - "LyricsLibraryPanelView"
Cohesion: 0.13
Nodes (10): Layout, .trailingControlInset, LyricCardView, .footerShape, .overflowActions, LyricsLibraryPanelView, .deleteAlertBinding, .filteredLyrics (+2 more)

### Community 78 - "Bible"
Cohesion: 0.16
Nodes (22): Bible, .allLanguages, .book, .chapter, .close, .emptyLibrary, .goToPassage, .importPrompt (+14 more)

### Community 79 - "MediaSectionKind"
Cohesion: 0.31
Nodes (5): MediaSectionFramesKey, .defaultValue, MediaSectionKind, images, videos

### Community 80 - "BibleXMLDocumentPicker"
Cohesion: 0.09
Nodes (7): MacFileImportPanel, BibleImportPresentation, BibleImportRootModifier, BibleXMLDocumentPicker, Coordinator, UIViewController, View

### Community 81 - "MetalTextEffectRepresentable"
Cohesion: 0.17
Nodes (7): MetalTextEffectParameters, .isActive, TextEffectUniformsMetal, MetalTextEffectContainer, .body, MetalTextEffectRepresentable, ContainerView

### Community 82 - "AppSettings"
Cohesion: 0.13
Nodes (5): LyricRepository, .storageDirectoryURL, LyricRepositoryProtocol, LibrarySearchEmptyState, .body

### Community 84 - "PresentationAnimationQuality"
Cohesion: 0.22
Nodes (7): PresentationAnimationQuality, .effectFrameInterval, live, preview, ProTextRenderQuality, live, preview

### Community 85 - "CenterPanelView"
Cohesion: 0.25
Nodes (7): CenterPanelView, .presentationToolbar, .slideGridSection, WorkspaceDisplayToolbar, .displayButtonAccessibilityLabel, .iPadPortraitDetailWorkspace, .iPhoneLandscapeDetailWorkspace

### Community 86 - "LibraryMorphSearchHeader"
Cohesion: 0.13
Nodes (15): GlassCircleIcon, Layout, LibraryMorphSearchHeader, .body, .collapsedSearchButton, .controlSize, .isSearchActive, .resolvedHorizontalPadding (+7 more)

### Community 87 - "LyricTheme"
Cohesion: 0.22
Nodes (4): LyricTheme, .recentBibleThemes, .selectedTheme, .previewText

### Community 88 - "LyricPlaySyncMessageKind"
Cohesion: 0.13
Nodes (15): LyricPlaySyncMessageKind, airFrame, catalogRequest, catalogResponse, error, linkSection, linkSectionAck, mediaCatalogRequest (+7 more)

### Community 89 - "ArtDirection"
Cohesion: 0.27
Nodes (12): ArtDirection, .cancel, .customStyleNote, .generateHelp, .inspectEmpty, .inspectHelp, .joyful, .moodMessage (+4 more)

### Community 90 - "GlassIconButton"
Cohesion: 0.13
Nodes (9): GlassIconButton, .body, .foregroundColor, Action, Constants, PresentationActionsToolbar, .body, .clearActionsCapsule (+1 more)

### Community 91 - "PresentationBackgroundView"
Cohesion: 0.18
Nodes (9): ConfigurableDefaultGradientView, .scheme, BiblePresentationFooterView, .body, .body, .body, PresentationBackgroundView, .backgroundContent (+1 more)

### Community 93 - "BibleSearchHint"
Cohesion: 0.26
Nodes (4): BibleSearchHint, BibleSearchHintKind, reference, textMatch

### Community 94 - "ThemeSavePromptSheet"
Cohesion: 0.20
Nodes (3): ThemeSavePromptSheet, .header, .trimmedThemeName

### Community 95 - "ParsedSlideText"
Cohesion: 0.11
Nodes (8): ParsedSlideText, .isEmpty, .totalWordCount, SlideTextTokenizer, TextAnimationSelectionResolver, .wordCount, .parsedSampleText, .scopeTargets

### Community 96 - "PlaylistGlassModal.swift"
Cohesion: 0.09
Nodes (23): .body, PlaylistGlassColumn, .body, PlaylistGlassEmptyState, .body, PlaylistGlassNameField, .body, PlaylistGlassRowButton (+15 more)

### Community 98 - "PlayerLayerView"
Cohesion: 0.15
Nodes (5): AVPlayerLayerRepresentable, PlayerLayerView, .layerClass, .playerLayer, AVPlayerViewRepresentable

### Community 100 - ".displayText"
Cohesion: 0.18
Nodes (9): CodingKeys, linkedSectionID, order, preview, slideID, tag, text, SlideTextMarkup (+1 more)

### Community 101 - "ThemePrompt"
Cohesion: 0.35
Nodes (10): ThemePrompt, .defaultName, .dontSave, .exitMessage, .lyricMessage, .name, .namePlaceholder, .save (+2 more)

### Community 102 - "Edition"
Cohesion: 0.27
Nodes (4): BundledBibleCatalog, Edition, .bundleURL, .preferredLanguageCode

### Community 103 - "MediaAssetKind"
Cohesion: 0.09
Nodes (14): .index, MediaAsset, .listLabel, MediaAssetKind, image, video, MediaIndexEntry, MediaRepository (+6 more)

### Community 105 - "PresentationTextHorizontalAlignment"
Cohesion: 0.07
Nodes (20): Alignment, PresentationTextHorizontalAlignment, center, .id, .label, leading, .swiftUI, .textAlignment (+12 more)

### Community 106 - "L10n"
Cohesion: 0.12
Nodes (15): L10n, App, .displayName, Common, .cancel, .ok, .save, Main (+7 more)

### Community 107 - "GlobalStyleEditorView"
Cohesion: 0.23
Nodes (4): KeyboardDismissal, GlobalStyleEditorView, .body, .hasStyleChanges

### Community 108 - "BibleSlideGridView"
Cohesion: 0.15
Nodes (9): BibleSlideGridView, .canGoNext, .slideCounterLabel, .thumbnailWidth, BibleSlideThumbnailView, .borderColor, .borderWidth, .textConfiguration (+1 more)

### Community 109 - "LyricImportParser"
Cohesion: 0.17
Nodes (8): LyricImportError, empty, .errorDescription, notText, unsupportedContent, LyricImportParser, ParsedSections, LyricSectionParseResult

### Community 110 - "VideoPlaybackMode"
Cohesion: 0.29
Nodes (5): VideoPlaybackMode, loop, .loopsVideo, playOnce, .toggled

### Community 111 - "GlassToolbarIconSize"
Cohesion: 0.14
Nodes (12): .body, .body, GlassPanel, .panelShape, GlassToolbarIconSize, .frameSize, .iconFont, prominent (+4 more)

### Community 112 - "PresentationFontFamily"
Cohesion: 0.05
Nodes (37): PresentationFontWeight, bold, .id, .label, medium, regular, semibold, PresentationFontFamily (+29 more)

### Community 113 - "CodingKeys"
Cohesion: 0.33
Nodes (6): CodingKeys, assetID, hideLyrics, kind, projectID, sectionID

### Community 114 - "BlurredBackgroundLayer"
Cohesion: 0.33
Nodes (3): BlurredBackgroundLayer, BlurredBackgroundModifier, View

### Community 115 - "PresentationPreviewView"
Cohesion: 0.09
Nodes (17): PresentationState, PresentationContentView, .textConfiguration, PresentationPreviewView, .body, .isVideoBackground, .previewMetadataBar, .previewStage (+9 more)

### Community 117 - "ProPresenterPresentationParser"
Cohesion: 0.16
Nodes (6): ProPresenterParsedPresentation, .hasImportableContent, ProPresenterPresentationCue, .displayName, ProPresenterPresentationParser, ProPresenterPresentationParserTests

### Community 118 - "DefaultBackgroundMeshStyle"
Cohesion: 0.20
Nodes (7): DefaultBackgroundMeshStyle, .colors, daylightWaves, morningHaze, twilightWaves, violetDusk, .wavePoints

### Community 119 - "VideoAssetMetadataLoader"
Cohesion: 0.19
Nodes (4): VideoAssetMetadataLoader, Metadata, VideoDurationFormatter, .body

### Community 123 - "SettingsSheet"
Cohesion: 0.15
Nodes (10): DefaultBackgroundPreviewCard, .body, Metrics, SettingsSheet, .appTourSection, .defaultBackgroundSection, .languagePickerSelection, .lyricsLibrarySection (+2 more)

### Community 124 - ".videoID"
Cohesion: 0.21
Nodes (6): YouTubeLinkParser, .embedOrigin, PlaylistFilterBar, MediaLibraryGridToggle, .body, .body

### Community 125 - "TextStyleArtDirectionControls"
Cohesion: 0.33
Nodes (3): .artDirectionOverlay, TextStyleArtDirectionControls, .body

### Community 128 - "LyricSlideLivePreview"
Cohesion: 0.09
Nodes (16): LyricPreviewBackgroundStyle, borderOnly, settingsDefault, LyricSlideLivePreview, .body, .compactCanvasPreview, .compactHeight, .cornerRadius (+8 more)

### Community 132 - "DisplayInfoSheet"
Cohesion: 0.15
Nodes (5): ExternalDisplayInfo, .resolutionDescription, DisplayInfoSheet, .body, .statusDescription

### Community 134 - "content"
Cohesion: 0.29
Nodes (6): content, .body, .body, GlassCapsuleToolbar, .body, .body

### Community 135 - ".resolve"
Cohesion: 0.11
Nodes (12): String, .nilIfEmpty, PhotosPickerDisplayNameResolver, DocPresentationCue, PickedImageFile, .transferRepresentation, PickedVideoFile, .transferRepresentation (+4 more)

### Community 137 - ".shadowColor"
Cohesion: 0.29
Nodes (5): .body, GlassControlChrome, .expandedSearchField, .themeNameField, .body

### Community 138 - "TransitionSpeedControl"
Cohesion: 0.20
Nodes (4): .defaultTransitionControls, TransitionSpeedControl, .body, .durationLabel

### Community 140 - "PresentationBackgroundPreference"
Cohesion: 0.33
Nodes (4): PresentationBackgroundPreference, followSlideCue, manual, none

### Community 141 - "MetalTextEffectRenderer.swift"
Cohesion: 0.40
Nodes (3): MetalTextEffectSupport, Metal, MetalKit

### Community 142 - "ProPresenterImportProgress"
Cohesion: 0.40
Nodes (4): ProPresenterImportProgress, Phase, lyrics, media

### Community 144 - "AppLocale"
Cohesion: 0.21
Nodes (5): AppLocaleEnvironmentModifier, AppLocalization, .environmentLocale, .resolvedLocale, View

### Community 146 - ".showPresentation"
Cohesion: 0.10
Nodes (6): ExternalPresentationWindow, .canBecomeKey, .canBecomeMain, ExternalPresentationContainerViewController, ExternalPresentationView, .body

### Community 147 - "PlaylistMediaPreview"
Cohesion: 0.39
Nodes (5): PlaylistImagePreview, PlaylistMediaPreview, .body, PlaylistVideoPreview, .body

### Community 148 - "MediaThumbnailView"
Cohesion: 0.06
Nodes (39): MediaLibraryExpandedOverlay, ClipboardLinkReader, .string, ImageLibrarySection, .filteredAssets, .imageAssetList, .isPlaylistFiltered, LocalFileThumbnailImage (+31 more)

### Community 151 - "WorkspaceMediaBundle"
Cohesion: 0.29
Nodes (3): WorkspaceMediaBundle, .isEmpty, .totalCount

### Community 153 - "Foundation"
Cohesion: 0.11
Nodes (8): CoreGraphics, Foundation, ImageIO, LvoqShow, TextFrameGeometry.ResizeDraft, .boxRect, Observation, Testing

### Community 163 - "SlideTypographyDirection"
Cohesion: 0.25
Nodes (9): LineTypographyTreatment, SlideTypographyDirection, TypographyComposition, contrast, flow, marquee, overlap, poster (+1 more)

### Community 164 - "LyricStyleProfile"
Cohesion: 0.23
Nodes (4): LyricStyleProfile, LyricImportResult, MarkdownLyricParser, .activeThemeName

### Community 165 - "Kind"
Cohesion: 0.33
Nodes (6): Kind, blank, lowerThirdLabel, lyrics, mediaFile, other

### Community 171 - "LyricEditorSlideRail"
Cohesion: 0.12
Nodes (12): tagStyles, LyricEditorSlideRail, .body, .emptyState, .header, .marksCustomStyle, .refreshID, .rows (+4 more)

### Community 174 - "CodingKeys"
Cohesion: 0.10
Nodes (21): CodingKeys, fontDesign, fontFamily, fontWeight, horizontalAlignment, horizontalPaddingRatio, isAdaptiveScalingEnabled, lineSpacing (+13 more)

### Community 181 - "CodingKeys"
Cohesion: 0.14
Nodes (14): CodingKeys, animationProfile, backgroundMediaAssetID, id, importedBackgroundMediaAssetID, order, proPresenterLabel, simplePlaySectionID (+6 more)

### Community 182 - "BiblePresentationSheet"
Cohesion: 0.09
Nodes (17): BiblePresentationSheet, .availableVerseCount, .bibleAnimationBinding, .bibleStyleBinding, .body, .hintsSection, .indexedVerses, .languageFilterMenu (+9 more)

### Community 183 - "LyricEditorHeaderBar"
Cohesion: 0.20
Nodes (10): LyricEditorChrome, LyricEditorHeaderBar, .body, LyricEditorHeaderButton, LyricEditorNavRow, .body, MacLyricEditorHeaderChrome, .body (+2 more)

### Community 187 - "LyricSlideTag"
Cohesion: 0.11
Nodes (17): LyricSectionSource, LyricSlideTag, bridge, chorus, .displayName, .id, instrumental, intro (+9 more)

### Community 191 - "MediaLibraryLayout"
Cohesion: 0.16
Nodes (5): MediaLibraryLayout, .expandedGridColumns, .overlayPopTransition, .overlayScrimTransition, .expandedThumbSize

### Community 197 - "SlideStyleControlsView"
Cohesion: 0.13
Nodes (9): WordFontSizeOverride, WordFontSizeResolver, SlideStyleControlsView, .fontSizeBinding, .horizontalMarginBinding, .layoutControls, .shadowControls, .verticalMarginBinding (+1 more)

### Community 215 - "PresentationBackgroundLayer"
Cohesion: 0.22
Nodes (9): AppBackgroundView, .body, .layerIdentity, .shellBackground, PresentationBackgroundLayer, .layerIdentity, ToggleablePresentationBackgroundLayer, .body (+1 more)

### Community 238 - "WorkspaceCompactLayout.swift"
Cohesion: 0.29
Nodes (6): EnvironmentValues, .workspaceCompactLayout, WorkspaceCompactLayoutKey, WorkspaceDevice, .isPad, .isPhone

## Knowledge Gaps
- **673 isolated node(s):** `english`, `spanish`, `portuguese`, `.id`, `.languageCode` (+668 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1065 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **51 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AppViewModel` connect `AppViewModel` to `LyricSlide`, `LvoqShowApp`, `SlideTransitionTextContainer`, `.saveTheme`, `LyricEditorView`, `content`, `.resolve`, `PresentationBackground`, `PresentationBackgroundPreference`, `SlideGridView`, `.showPresentation`, `VideoPlaybackController`, `MediaThumbnailView`, `PlaylistEditorSheet`, `.activateBackgroundAsset`, `.scaleToFit`, `Identifiable`, `Sendable`, `LyricStyleProfile`, `GlobalStyleEditorContent`, `LibraryPlaylist`, `AppSettings`, `YouTubePlaybackController`, `BiblePresentationSheet`, `.showPresentation`, `BibleVersionIndex`, `BibleVersionManifest`, `MainView`, `BibleThemeQuickPicker`, `LyricsLibraryPanelView`, `BibleXMLDocumentPicker`, `AppSettings`, `CenterPanelView`, `LyricTheme`, `BibleSearchHint`, `.displayText`, `MediaAssetKind`, `GlobalStyleEditorView`, `BibleSlideGridView`, `VideoPlaybackMode`, `PresentationPreviewView`, `.textHints`, `SettingsSheet`, `.videoID`?**
  _High betweenness centrality (0.208) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `AppViewModel` (e.g. with `.body` and `LvoqShowApp`) actually correct?**
  _`AppViewModel` has 21 INFERRED edges - model-reasoned connections that need verification._
- **What connects `english`, `spanish`, `portuguese` to the rest of the system?**
  _673 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `LyricSlide` be split into smaller, more focused modules?**
  _Cohesion score 0.0919661733615222 - nodes in this community are weakly interconnected._
- **Why does `SwiftUI` connect `SwiftUI` to `LyricSlideLivePreview`, `LvoqShowApp`, `Entry`, `SlideTransitionTextContainer`, `TextFrameEditorCanvas`, `DisplayInfoSheet`, `.resolve`, `ThemeMiniPreview`, `LyricEditorView`, `TransitionSpeedControl`, `SlideWorkspaceMediaTile`, `SequentialWordTransitionModifier`, `MetalTextEffectRenderer.swift`, `SlideGridView`, `AppLocale`, `AppTourStep`, `SlideWorkspaceMissingMediaTile`, `TextAnimationEditorSection`, `MediaThumbnailView`, `PlaylistMediaPreview`, `Foundation`, `ExplicitLinePresentationText`, `GlassMorphAnimation.swift`, `SlideTextBlockPosition`, `.scaleToFit`, `SlideAnimationProfile`, `LyricEditorSlideRail`, `YouTubePlaybackController`, `RichTextSlide`, `TextAnimationStylePreset`, `TypewriterRevealText`, `BiblePresentationSheet`, `LyricEditorHeaderBar`, `ProTextSegmentView`, `SlideDetailEditorView`, `LibrarySearchHighlight`, `MediaLibraryLayout`, `TextStyleSlidePreviewNavigator`, `.init`, `BackgroundFitToolbar`, `MainView`, `SlideStyleControlsView`, `ClearerAnchorView`, `LyricsLibraryPanelView`, `MediaSectionKind`, `BibleXMLDocumentPicker`, `CenterPanelView`, `LibraryMorphSearchHeader`, `PresentationBackgroundLayer`, `GlassIconButton`, `ThemeSavePromptSheet`, `PlaylistGlassModal.swift`, `.linearGradient`, `ViewModifier`, `AdaptivePresentationText`, `GlobalStyleEditorView`, `BibleSlideGridView`, `WorkspaceCompactLayout.swift`, `GlassToolbarIconSize`, `PresentationFontFamily`, `BlurredBackgroundLayer`, `PresentationPreviewView`, `SlideAttachedMediaCueView`, `SettingsSheet`, `TextStyleArtDirectionControls`?**
  _High betweenness centrality (0.081) - this node is a cross-community bridge._
- **Are the 33 inferred relationships involving `LyricSlide` (e.g. with `.rebuildAttachedMediaAssetIDs()` and `.refreshAttachedMediaAssetIDs()`) actually correct?**
  _`LyricSlide` has 33 INFERRED edges - model-reasoned connections that need verification._
- **Should `SlideTransitionTextContainer` be split into smaller, more focused modules?**
  _Cohesion score 0.05764145954521417 - nodes in this community are weakly interconnected._