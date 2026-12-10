# Graph Report - LvoqShow  (2026-12-10)

## Corpus Check
- 172 files · ~88,976 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 11 file(s) not represented in the graph (top: (none) 2, .xcstrings 2, .pro 2)

## Summary
- 3319 nodes · 8020 edges · 182 communities (127 shown, 55 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 674 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `f1c15904`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- L10n
- .resolveAssetID
- LyricTheme
- Entry
- BibleChapterIndex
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
- .apply
- TextAnimationEditorSection
- VideoPlaybackController
- SwiftUI
- MetalTextEffectRenderer
- PlaylistEditorSheet
- MediaAsset
- TextAnimationTarget
- TextFrameGeometry
- ExplicitLinePresentationText
- .scaleToFit
- SlideAnimationProfile
- BackgroundContentMode
- TextStyleSlidePreviewNavigator
- ZipError
- SlideTextStyle
- Sendable
- LoopingVideoBackgroundRepresentable
- GlassCircleIcon
- String
- GlobalStyleEditorContent
- TypewriterRevealText
- TextEffectUniforms
- MetalTextEffectRepresentable
- LibraryPlaylist
- GlassPanel.swift
- ExternalPresentationContainerViewController
- LyricRepository
- String
- YouTubePlaybackController
- View
- ClearerAnchorView
- LyricEditor
- TextAnimationStylePreset
- .body
- VideoLibrarySection
- BibleXMLDocumentPicker
- LyricDocument
- LyrioraUITests
- .showPresentation
- TextAnimationKind
- BibleVersionIndex
- ProTextSegmentView
- ProPresenterZipReader
- AppLocale
- BlurredBackgroundLayer
- IOSLyricSourceSelectionScroller
- CGSize
- BibleVersionRepository
- SimplePlaySyncDisplayState
- .measureSingleLine
- TextStyle
- CenterPanelView
- Source
- AppLocalization
- BibleVersionDisplayFormatter
- CodingKeys
- PresentationFontWeight
- SlideTransitionTextContainer
- BackgroundFitToolbar
- LyricsLibraryPanelView
- MediaSectionKind
- DefaultBackgroundMeshStyle
- BibleBookInfo
- HighlightedSearchSnippetText
- AVPlayerLayerView
- .range
- WordFontSizeOverride
- GlassIconButton
- LibrarySearchHighlight
- PresentationFontWeight
- GlobalStyleEditorView
- ArtDirection
- ViewModifier
- SettingsSheet
- .showPresentation
- PresentationAnimationQuality
- String
- ParsedSlideText
- PlaylistEditorSheet
- PlaylistMediaPreview
- PlayerLayerView
- String
- PresentationBackgroundView
- ThemePrompt
- TransitionSpeedControl
- MediaAssetKind
- BibleChapterIndex
- DisplayInfoSheet
- .resolve
- MediaLibraryPanelView.swift
- BibleSlideGridView
- LyricImportParser
- content
- MediaImportToolbarButton
- PresentationFontFamily
- .resetEffects
- MediaThumbnailView
- PresentationPreviewView
- MetalTextEffectRenderer.swift
- ProPresenterPresentationParser
- AppBranding
- VideoAssetMetadataLoader
- PresentationBackgroundPreference
- .inflateDeflate
- WorkspaceMediaBundle
- LyricLanguage
- CLAUDE.md
- .claude/CLAUDE.md
- LyricSlideLivePreview
- AdaptivePresentationText
- TextStyleArtDirectionControls
- LvoqShowApp
- ContentView
- Foundation
- .init
- GlassMorphAnimation.swift
- ThemeSavePromptSheet
- SlideTypographyDirection
- BibleBookInfo
- Kind
- .shadowColor
- LyricEditorSlideRail
- CodingKeys
- PresentationVideoControls
- RichTextSlide
- AppViewModel.swift
- CodingKeys
- BiblePresentationSheet
- LyricEditorHeaderBar
- LyricSlideTag
- MainView
- MediaLibraryLayout
- PresentationTextConfiguration
- .makeSlides
- String
- SlideStyleControlsView
- LyricPlaySyncMessageKind
- .videoID
- PresentationBackgroundLayer
- MacWindowConfigurator
- WorkspaceCompactLayout.swift
- SlideAttachedMediaCueView
- SlideWorkspaceMissingMediaTile

## God Nodes (most connected - your core abstractions)
1. `AppViewModel` - 244 edges
2. `LyricSlide` - 95 edges
3. `MediaAsset` - 85 edges
4. `TextAnimationKind` - 81 edges
5. `LyricEditorView` - 70 edges
6. `SlideAnimationProfile` - 69 edges
7. `Image` - 62 edges
8. `ExternalDisplayManager` - 51 edges
9. `GlobalStyleEditorContent` - 49 edges
10. `PresentationTextConfiguration` - 49 edges

## Surprising Connections (you probably didn't know these)
- `.marksCustomStyle` --references--> `LyricSlide`  [INFERRED]
  LvoqShow/Views/Components/LyricEditorSlideRail.swift → LvoqShow/Models/LyricSlide.swift
- `.refreshID` --references--> `LyricSlide`  [INFERRED]
  LvoqShow/Views/Components/LyricEditorSlideRail.swift → LvoqShow/Models/LyricSlide.swift
- `.header` --calls--> `Image`  [INFERRED]
  LvoqShow/Views/Components/ThemeSavePromptSheet.swift → LvoqShow/Views/Components/YouTubeEmbedBackgroundView.swift
- `.activeTheme` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Modals/LyricEditorView.swift → LvoqShow/ViewModels/AppViewModel.swift
- `.searchCard` --calls--> `Image`  [INFERRED]
  LvoqShow/Views/Bible/BiblePresentationSheet.swift → LvoqShow/Views/Components/YouTubeEmbedBackgroundView.swift

## Import Cycles
- None detected.

## Communities (182 total, 55 thin omitted)

### Community 0 - "L10n"
Cohesion: 0.21
Nodes (10): L10n, App, .displayName, Common, .cancel, .ok, .save, Main (+2 more)

### Community 2 - "LyricTheme"
Cohesion: 0.06
Nodes (24): LyricTheme, ThemeRepository, ThemeRepositoryProtocol, .recentBibleThemes, BibleThemeQuickPicker, .body, BibleTransitionStyleSection, .body (+16 more)

### Community 3 - "Entry"
Cohesion: 0.30
Nodes (6): LocalImageCache, BoxedEntry, CacheKey, Entry, .body, .body

### Community 4 - "BibleChapterIndex"
Cohesion: 0.18
Nodes (10): BibleBookIndex, BibleChapterIndex, .verseCount, BibleVerseIndex, BibleXMLParser, BibleXMLParserError, .errorDescription, invalidFormat (+2 more)

### Community 5 - "LyricEditorView"
Cohesion: 0.05
Nodes (33): KeyboardDismissal, LyricEditorNavigationOption, .id, lyrics, .systemImage, .title, typography, LyricEditorLifecycleModifier (+25 more)

### Community 7 - "LyricSlide"
Cohesion: 0.13
Nodes (6): .slides, LyricSlide, KineticTypographyDirectorTests, .aliveLyric, .longLine, .verse

### Community 8 - "AppViewModel"
Cohesion: 0.04
Nodes (31): AppViewModel, .airSignature, .bibleSlides, .canRestoreImportedSlideBackground, .canRestoreSlideBackgroundCue, .hasControllableVideoBackgroundSelected, .hasCustomBackgroundSelected, .hasVideoBackgroundSelected (+23 more)

### Community 10 - "Treatment"
Cohesion: 0.06
Nodes (34): LyricMotionMood, .displayName, slow, upbeat, TypographyComposition, contrast, flow, marquee (+26 more)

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
Cohesion: 0.10
Nodes (12): SlideGridView, .slideZoomControl, .thumbnailWidth, .workspaceHasTimelineContent, SlideThumbnailView, .body, .textInset, .thumbnailScale (+4 more)

### Community 15 - "LocalFileImageBackground"
Cohesion: 0.16
Nodes (9): LocalImageDecoder, Tier, .maxPixelSize, presentation, thumbnail, LocalFileImageBackground, .body, .body (+1 more)

### Community 17 - "TextAnimationEditorSection"
Cohesion: 0.13
Nodes (14): TextAnimationEditorSection, .activeEffectKind, .activeTransitionKind, .animationStatusSummary, .body, .effectAssignmentControls, .previewWordCount, .proEffectSection (+6 more)

### Community 19 - "SwiftUI"
Cohesion: 0.19
Nodes (5): AppKit, AVFoundation, AVKit, SwiftUI, UIKit

### Community 21 - "PlaylistEditorSheet"
Cohesion: 0.07
Nodes (16): LyricGradient, PlaylistEditorSheet, .allItemIDs, .availableItems, .availableSearchPlaceholder, .resolvedPlaylist, .showsMediaPreview, PlaylistPickerSheet (+8 more)

### Community 22 - "MediaAsset"
Cohesion: 0.10
Nodes (4): MediaAsset, .listLabel, .isYouTubeLink, .activePresentationBackground

### Community 24 - "TextAnimationTarget"
Cohesion: 0.10
Nodes (18): CodingKeys, assignments, effectAssignments, effectFallback, effectIntensity, effectSpeed, fallbackAnimation, transitionAssignments (+10 more)

### Community 25 - "TextFrameGeometry"
Cohesion: 0.05
Nodes (41): SlideTextFrame, TextFrameGeometry, Guide, .id, Orientation, horizontal, vertical, Handle (+33 more)

### Community 26 - "ExplicitLinePresentationText"
Cohesion: 0.13
Nodes (14): .body, .body, EditorAdaptivePresentationText, .lines, EditorPreviewSizing, exact, scaledApproximation, EnvironmentValues (+6 more)

### Community 27 - ".scaleToFit"
Cohesion: 0.15
Nodes (8): PresentationLayout, .presentationLayoutCanvasSize, .canvasAspectRatio, .canvasSize, StickyPreviewEditorLayout, .body, .previewSection, .stickyBackground

### Community 28 - "SlideAnimationProfile"
Cohesion: 0.13
Nodes (13): SlideAnimationProfile, .hasAnimations, .hasPersistentEffects, .hasProPersistentEffects, .hasTransition, .preferredEffectSelectionTarget, .preferredTransitionSelectionTarget, .transitionsOnly (+5 more)

### Community 29 - "BackgroundContentMode"
Cohesion: 0.08
Nodes (24): BackgroundContentMode, auto, fill, fit, .id, .label, landscape, portrait (+16 more)

### Community 30 - "TextStyleSlidePreviewNavigator"
Cohesion: 0.23
Nodes (4): TextStyleSlidePreviewNavigator, .body, .positionTitle, .wandPresented

### Community 31 - "ZipError"
Cohesion: 0.17
Nodes (11): ImportError, emptyPlaylist, .errorDescription, missingIndex, ZipError, entryTooLarge, .errorDescription, invalidArchive (+3 more)

### Community 32 - "SlideTextStyle"
Cohesion: 0.07
Nodes (21): Alignment, PresentationTextHorizontalAlignment, center, .id, .label, leading, .swiftUI, .textAlignment (+13 more)

### Community 33 - "Sendable"
Cohesion: 0.13
Nodes (17): LinkSectionCommand, LyricAirSnapshot, LyricPlaySync, LyricPlaySyncCodec, LyricPlaySyncMediaKind, image, video, LyricPlaySyncMessage (+9 more)

### Community 34 - "LoopingVideoBackgroundRepresentable"
Cohesion: 0.10
Nodes (8): VideoSeekRequest, VideoProgressReporter, LoopingVideoBackground, .body, LoopingVideoBackgroundRepresentable, Coordinator, LoopingVideoPlayerView, VideoPlayerConfigurator

### Community 35 - "GlassCircleIcon"
Cohesion: 0.11
Nodes (21): GlassCircleIcon, Layout, LibraryMorphSearchHeader, .body, .collapsedSearchButton, .controlSize, .isSearchActive, .resolvedHorizontalPadding (+13 more)

### Community 36 - "String"
Cohesion: 0.14
Nodes (6): ProPresenterImportSummary, PickedImageFile, .transferRepresentation, PickedVideoFile, .transferRepresentation, .filteredAvailableItems

### Community 37 - "GlobalStyleEditorContent"
Cohesion: 0.10
Nodes (17): GlobalStyleEditorContent, .animationProfileBinding, .currentSlide, .displayedAnimationProfile, .displayedTypographyDirection, .editsSharedStyle, .lyricDefaultAnimationBinding, .lyricSlides (+9 more)

### Community 38 - "TypewriterRevealText"
Cohesion: 0.21
Nodes (7): TypewriterRevealText, .body, .cursorVisible, .visibleCharacterCount, TypewriterTransitionModifier, .animatableData, View

### Community 39 - "TextEffectUniforms"
Cohesion: 0.13
Nodes (10): lyricTextFragment(), lyricTextVertex(), TextEffectUniforms, chromaticStrength, glitchStrength, glowStrength, scanlineStrength, time (+2 more)

### Community 40 - "MetalTextEffectRepresentable"
Cohesion: 0.18
Nodes (7): MetalTextEffectParameters, .isActive, TextEffectUniformsMetal, MetalTextEffectContainer, .body, MetalTextEffectRepresentable, ContainerView

### Community 41 - "LibraryPlaylist"
Cohesion: 0.08
Nodes (16): LibraryPlaylist, LibraryPlaylistKind, image, lyric, .systemImage, .title, video, PlaylistRepository (+8 more)

### Community 42 - "GlassPanel.swift"
Cohesion: 0.12
Nodes (11): GlassCapsuleToolbar, .body, GlassControlBorderModifier, GlassToolbarIconSize, .frameSize, .iconFont, prominent, regular (+3 more)

### Community 44 - "LyricRepository"
Cohesion: 0.15
Nodes (3): LyricRepository, .storageDirectoryURL, LyricRepositoryProtocol

### Community 46 - "YouTubePlaybackController"
Cohesion: 0.08
Nodes (17): YouTubeMetadataLoader, OEmbedResponse, YouTubePlaybackController, YouTubeEmbedBackgroundView, .body, .playbackRequest, YouTubeEmbedLoader, YouTubeEmbedPlaybackRequest (+9 more)

### Community 47 - "View"
Cohesion: 0.19
Nodes (10): AnimatedPresentationText, .allowsEffectTimelineUpdates, .animatedBody, .kineticWords, .proRenderQuality, .shouldRenderAnimatedContent, .shouldRunEffectTimeline, .widthFill (+2 more)

### Community 48 - "ClearerAnchorView"
Cohesion: 0.23
Nodes (3): NavigationSplitViewBackgroundClearer, ClearerAnchorView, View

### Community 49 - "LyricEditor"
Cohesion: 0.16
Nodes (23): LyricEditor, .artist, .artistPlaceholder, .customSlide, .customStyle, .editTitle, .emptySlide, .importError (+15 more)

### Community 50 - "TextAnimationStylePreset"
Cohesion: 0.22
Nodes (3): TextAnimationStylePreset, TextAnimationPresetPicker, .body

### Community 52 - "VideoLibrarySection"
Cohesion: 0.21
Nodes (10): ImageLibrarySection, .filteredAssets, .isPlaylistFiltered, MediaLibraryPanelView, .body, .mediaImportErrorPresented, VideoLibrarySection, .filteredAssets (+2 more)

### Community 53 - "BibleXMLDocumentPicker"
Cohesion: 0.14
Nodes (5): BibleImportPresentation, BibleXMLDocumentPicker, Coordinator, UIViewController, View

### Community 54 - "LyricDocument"
Cohesion: 0.16
Nodes (6): LyricDocument, .attachedMediaCount, .hasAttachedMedia, .previewSnippet, .resolvedAttachedMediaAssetIDs, .slides

### Community 55 - "LyrioraUITests"
Cohesion: 0.15
Nodes (4): LyrioraUITests, LyrioraUITestsLaunchTests, .runsForEachTargetApplicationUIConfiguration, XCTest

### Community 56 - ".showPresentation"
Cohesion: 0.12
Nodes (6): ExternalDisplayManager, .displayMonitorInterval, ExternalPresentationWindow, .canBecomeKey, .canBecomeMain, .isExternalDisplayConnected

### Community 57 - "TextAnimationKind"
Cohesion: 0.04
Nodes (48): TextAnimationKind, assemble, .basicCases, blink, blinkSemiRotate, bounce, chromaticShift, .displayName (+40 more)

### Community 60 - "ProPresenterZipReader"
Cohesion: 0.17
Nodes (6): ProPresenterZipEntry, ProPresenterZipReader, CentralDirectoryRecord, EndOfCentralDirectory, Zip64EndOfCentralDirectory, Zip64ExtraField

### Community 61 - "AppLocale"
Cohesion: 0.25
Nodes (8): AppLocale, english, .id, .languageCode, .localizedName, portuguese, spanish, AppLocaleCatalog

### Community 62 - "BlurredBackgroundLayer"
Cohesion: 0.21
Nodes (8): ConfigurableDefaultGradientView, .layerIdentity, .body, .body, BlurredBackgroundLayer, BlurredBackgroundModifier, View, .body

### Community 63 - "IOSLyricSourceSelectionScroller"
Cohesion: 0.14
Nodes (7): IOSLyricSourceSelectionScroller, Coordinator, .lyricSourcePane, LyricSourceSelectionScroller, .body, MacLyricSourceSelectionScroller, Coordinator

### Community 64 - "CGSize"
Cohesion: 0.17
Nodes (8): BoxFitSizePreferenceKey, ScaledToFitBoxModifier, .scaleAmount, ScaledToFitWidthModifier, .fittedSize, .scaleAmount, View, WidthFitSizePreferenceKey

### Community 65 - "BibleVersionRepository"
Cohesion: 0.11
Nodes (8): BibleVersionManifest, BibleVersionRepository, .importableContentTypes, BibleVersionRepositoryProtocol, String, .nilIfEmpty, .selectedBibleVersion, .versionHeader

### Community 66 - "SimplePlaySyncDisplayState"
Cohesion: 0.10
Nodes (18): .slideGridHeader, SimplePlayConnectionIndicator, .body, .shouldAnimateGlow, SimplePlayConnectionInfoSheet, .body, .manualModeBinding, .state (+10 more)

### Community 68 - "TextStyle"
Cohesion: 0.32
Nodes (11): TextStyle, .alignBottom, .alignCenter, .alignLeft, .alignMiddle, .alignRight, .alignTop, .weightBold (+3 more)

### Community 69 - "CenterPanelView"
Cohesion: 0.25
Nodes (7): CenterPanelView, .presentationToolbar, .slideGridSection, WorkspaceDisplayToolbar, .displayButtonAccessibilityLabel, .iPadPortraitDetailWorkspace, .iPhoneLandscapeDetailWorkspace

### Community 70 - "Source"
Cohesion: 0.40
Nodes (5): Source, liveContainer, liveWindow, sceneCoordinateSpace, screenBounds

### Community 71 - "AppLocalization"
Cohesion: 0.21
Nodes (5): AppLocaleEnvironmentModifier, AppLocalization, .environmentLocale, .resolvedLocale, View

### Community 72 - "BibleVersionDisplayFormatter"
Cohesion: 0.35
Nodes (4): BibleVersionDisplayFormatter, .prettyDisplayName, String, .nilIfEmpty

### Community 73 - "CodingKeys"
Cohesion: 0.09
Nodes (20): CodingKeys, animationProfile, backgroundMediaAssetID, id, importedBackgroundMediaAssetID, order, proPresenterLabel, simplePlaySectionID (+12 more)

### Community 74 - "PresentationFontWeight"
Cohesion: 0.17
Nodes (10): PresentationFontWeight, bold, .id, .label, medium, regular, semibold, .nsWeight (+2 more)

### Community 75 - "SlideTransitionTextContainer"
Cohesion: 0.06
Nodes (22): LyricPlaySyncServer, State, failed, ready, starting, stopped, LyricPlaySyncTransportError, emptyResponse (+14 more)

### Community 76 - "BackgroundFitToolbar"
Cohesion: 0.20
Nodes (10): BackgroundFitBadgeLabel, .body, BackgroundFitToggleLabel, .body, BackgroundFitToolbar, .body, Constants, .expandedOptions (+2 more)

### Community 77 - "LyricsLibraryPanelView"
Cohesion: 0.13
Nodes (10): Layout, .trailingControlInset, LyricCardView, .footerShape, .overflowActions, LyricsLibraryPanelView, .deleteAlertBinding, .filteredLyrics (+2 more)

### Community 78 - "MediaSectionKind"
Cohesion: 0.21
Nodes (6): MediaLibraryExpandedOverlay, MediaSectionFramesKey, .defaultValue, MediaSectionKind, images, videos

### Community 79 - "DefaultBackgroundMeshStyle"
Cohesion: 0.08
Nodes (21): .body, DefaultBackgroundMeshStyle, .colors, daylightWaves, morningHaze, twilightWaves, violetDusk, .wavePoints (+13 more)

### Community 80 - "BibleBookInfo"
Cohesion: 0.36
Nodes (3): BibleBookCatalog, BibleBookInfo, .id

### Community 82 - "AVPlayerLayerView"
Cohesion: 0.25
Nodes (5): AVPlayerLayerView, .body, .resolvedMode, .backgroundContent, .resolvedContentMode

### Community 85 - "GlassIconButton"
Cohesion: 0.12
Nodes (10): VideoPlaybackMode, loop, .loopsVideo, playOnce, .toggled, Constants, PresentationActionsToolbar, .body (+2 more)

### Community 86 - "LibrarySearchHighlight"
Cohesion: 0.30
Nodes (3): LibrarySearch, LibrarySearchHighlight, .body

### Community 87 - "PresentationFontWeight"
Cohesion: 0.16
Nodes (6): AppSettings, PresentationTextSettings, BiblePresentationSettings, SettingsRepository, SettingsRepositoryProtocol, DefaultBackgroundSettings

### Community 88 - "GlobalStyleEditorView"
Cohesion: 0.29
Nodes (3): GlobalStyleEditorView, .body, .hasStyleChanges

### Community 89 - "ArtDirection"
Cohesion: 0.27
Nodes (12): ArtDirection, .cancel, .customStyleNote, .generateHelp, .inspectEmpty, .inspectHelp, .joyful, .moodMessage (+4 more)

### Community 91 - "SettingsSheet"
Cohesion: 0.29
Nodes (6): DefaultBackgroundPresetPreview, DefaultBackgroundPreviewCard, SettingsSheet, .defaultBackgroundSection, .languagePickerSelection, .lyricsLibrarySection

### Community 93 - "PresentationAnimationQuality"
Cohesion: 0.22
Nodes (7): PresentationAnimationQuality, .effectFrameInterval, live, preview, ProTextRenderQuality, live, preview

### Community 94 - "String"
Cohesion: 0.23
Nodes (5): Settings, .languageFooter, .languageSection, .languageSystem, .languageSection

### Community 95 - "ParsedSlideText"
Cohesion: 0.13
Nodes (7): ParsedSlideText, .isEmpty, .totalWordCount, SlideTextTokenizer, TextAnimationSelectionResolver, .parsedSampleText, .scopeTargets

### Community 96 - "PlaylistEditorSheet"
Cohesion: 0.10
Nodes (20): .body, PlaylistGlassColumn, .body, PlaylistGlassEmptyState, .body, PlaylistGlassNameField, .body, PlaylistGlassRowButton (+12 more)

### Community 97 - "PlaylistMediaPreview"
Cohesion: 0.31
Nodes (7): Image, PlaylistImagePreview, .body, PlaylistMediaPreview, .body, PlaylistVideoPreview, .body

### Community 98 - "PlayerLayerView"
Cohesion: 0.15
Nodes (5): AVPlayerLayerRepresentable, PlayerLayerView, .layerClass, .playerLayer, AVPlayerViewRepresentable

### Community 99 - "String"
Cohesion: 0.09
Nodes (25): CodingKeys, centerX, centerY, isCustomPlacement, widthRatio, CodingKeys, defaultAnimationProfile, defaultStyle (+17 more)

### Community 100 - "PresentationBackgroundView"
Cohesion: 0.22
Nodes (5): BiblePresentationFooterView, .body, .body, PresentationBackgroundView, .body

### Community 101 - "ThemePrompt"
Cohesion: 0.35
Nodes (10): ThemePrompt, .defaultName, .dontSave, .exitMessage, .lyricMessage, .name, .namePlaceholder, .save (+2 more)

### Community 102 - "TransitionSpeedControl"
Cohesion: 0.20
Nodes (4): .defaultTransitionControls, TransitionSpeedControl, .body, .durationLabel

### Community 103 - "MediaAssetKind"
Cohesion: 0.15
Nodes (9): .index, MediaAssetKind, image, video, MediaIndexEntry, MediaRepository, MediaRepositoryProtocol, PhotosPickerDisplayNameResolver (+1 more)

### Community 104 - "BibleChapterIndex"
Cohesion: 0.18
Nodes (9): BiblePresentationSlide, BibleReadingSession, .canGoPreviousInStrip, .previewSlide, BibleSearchHint, BibleSearchHintKind, reference, textMatch (+1 more)

### Community 105 - "DisplayInfoSheet"
Cohesion: 0.14
Nodes (5): ExternalDisplayInfo, .resolutionDescription, DisplayInfoSheet, .body, .statusDescription

### Community 107 - "MediaLibraryPanelView.swift"
Cohesion: 0.26
Nodes (8): ClipboardLinkReader, .string, LocalFileThumbnailImage, LocalFileVideoThumbnail, MediaImportContentTypes, .videosAndAudio, View, YouTubeLinkToolbarButton

### Community 108 - "BibleSlideGridView"
Cohesion: 0.11
Nodes (13): BibleSlideGridView, .body, .canGoNext, .slideCounterLabel, .thumbnailWidth, BibleSlideThumbnailView, .borderColor, .borderWidth (+5 more)

### Community 109 - "LyricImportParser"
Cohesion: 0.12
Nodes (11): LyricClipboardImporter, LyricImportError, empty, .errorDescription, notText, unsupportedContent, LyricImportParser, ParsedSections (+3 more)

### Community 110 - "content"
Cohesion: 0.25
Nodes (8): content, .body, .body, .body, PlaylistModalScrim, .body, PlaylistModalShell, .body

### Community 111 - "MediaImportToolbarButton"
Cohesion: 0.28
Nodes (6): PlaylistFilterBar, MediaLibraryGridToggle, .body, MediaImportToolbarButton, .photoPickerSelection, .body

### Community 112 - "PresentationFontFamily"
Cohesion: 0.07
Nodes (27): PresentationFontFamily, americanTypewriter, arial, avenirNext, baskerville, courierNew, didot, futura (+19 more)

### Community 114 - "MediaThumbnailView"
Cohesion: 0.10
Nodes (16): MediaThumbnailLayoutStyle, expandedGrid, listRail, MediaThumbnailView, .body, .cornerRadius, .expandedGridBody, .listRailBody (+8 more)

### Community 115 - "PresentationPreviewView"
Cohesion: 0.12
Nodes (11): PresentationState, PresentationContentView, .textConfiguration, PresentationPreviewView, .isVideoBackground, .previewMetadataBar, .previewStage, .showsSlidePlaceholder (+3 more)

### Community 116 - "MetalTextEffectRenderer.swift"
Cohesion: 0.40
Nodes (3): MetalTextEffectSupport, Metal, MetalKit

### Community 117 - "ProPresenterPresentationParser"
Cohesion: 0.15
Nodes (6): ProPresenterParsedPresentation, .hasImportableContent, ProPresenterPresentationCue, .displayName, ProPresenterPresentationParser, ProPresenterPresentationParserTests

### Community 119 - "VideoAssetMetadataLoader"
Cohesion: 0.19
Nodes (4): VideoAssetMetadataLoader, Metadata, VideoDurationFormatter, .body

### Community 120 - "PresentationBackgroundPreference"
Cohesion: 0.33
Nodes (4): PresentationBackgroundPreference, followSlideCue, manual, none

### Community 124 - "WorkspaceMediaBundle"
Cohesion: 0.29
Nodes (3): WorkspaceMediaBundle, .isEmpty, .totalCount

### Community 125 - "LyricLanguage"
Cohesion: 0.16
Nodes (6): SlideDetailEditorView, .activeStyle, .animationProfileBinding, .body, .previewAnimationProfile, .resolvedStyleForWordSizing

### Community 128 - "LyricSlideLivePreview"
Cohesion: 0.10
Nodes (16): LyricPreviewBackgroundStyle, borderOnly, settingsDefault, LyricSlideLivePreview, .body, .compactCanvasPreview, .compactHeight, .cornerRadius (+8 more)

### Community 130 - "TextStyleArtDirectionControls"
Cohesion: 0.33
Nodes (3): .artDirectionOverlay, TextStyleArtDirectionControls, .body

### Community 139 - "Foundation"
Cohesion: 0.09
Nodes (10): CoreGraphics, Foundation, ImageIO, LvoqShow, ResolvedBackgroundContentMode, fill, fit, TextFrameGeometry.ResizeDraft (+2 more)

### Community 161 - "ThemeSavePromptSheet"
Cohesion: 0.20
Nodes (3): ThemeSavePromptSheet, .header, .trimmedThemeName

### Community 162 - "SlideTypographyDirection"
Cohesion: 0.57
Nodes (3): LineTypographyTreatment, SlideTypographyDirection, WordTypographyPose

### Community 166 - "BibleBookInfo"
Cohesion: 0.23
Nodes (3): BibleSearchEngine, BibleSearchIndex, BibleSearchIndexEntry

### Community 167 - "Kind"
Cohesion: 0.33
Nodes (6): Kind, blank, lowerThirdLabel, lyrics, mediaFile, other

### Community 169 - ".shadowColor"
Cohesion: 0.14
Nodes (10): .body, GlassControlChrome, GlassIconButton, .body, .foregroundColor, Action, GlassToolbarIconStyle, .expandedSearchField (+2 more)

### Community 171 - "LyricEditorSlideRail"
Cohesion: 0.11
Nodes (13): LyricStyleProfile, tagStyles, LyricEditorSlideRail, .body, .emptyState, .header, .marksCustomStyle, .refreshID (+5 more)

### Community 174 - "CodingKeys"
Cohesion: 0.10
Nodes (21): CodingKeys, fontDesign, fontFamily, fontWeight, horizontalAlignment, horizontalPaddingRatio, isAdaptiveScalingEnabled, lineSpacing (+13 more)

### Community 175 - "PresentationVideoControls"
Cohesion: 0.28
Nodes (6): .body, PresentationVideoControls, .activeDuration, .displayedCurrentTime, .sliderBinding, .usesYouTubePlayback

### Community 179 - "AppViewModel.swift"
Cohesion: 0.13
Nodes (6): MacFileImportPanel, VideoControlsReveal, Observation, Photos, PhotosUI, UniformTypeIdentifiers

### Community 181 - "CodingKeys"
Cohesion: 0.11
Nodes (18): CodingKeys, attachedMediaAssetIDs, colorSeed, createdAt, defaultBackgroundMediaAssetID, id, importedDefaultBackgroundMediaAssetID, language (+10 more)

### Community 182 - "BiblePresentationSheet"
Cohesion: 0.12
Nodes (11): BiblePresentationSheet, .availableVerseCount, .bibleAnimationBinding, .bibleStyleBinding, .body, .filteredBooks, .hintsSection, .manualPassageCard (+3 more)

### Community 183 - "LyricEditorHeaderBar"
Cohesion: 0.20
Nodes (10): LyricEditorChrome, LyricEditorHeaderBar, .body, LyricEditorHeaderButton, LyricEditorNavRow, .body, MacLyricEditorHeaderChrome, .body (+2 more)

### Community 187 - "LyricSlideTag"
Cohesion: 0.11
Nodes (17): LyricSectionSource, LyricSlideTag, bridge, chorus, .displayName, .id, instrumental, intro (+9 more)

### Community 189 - "MainView"
Cohesion: 0.18
Nodes (8): MainView, .adaptiveWorkspace, .iPadPortraitWorkspace, .iPhoneLandscapeWorkspace, .iPhonePortraitPrompt, .landscapeWorkspace, WorkspaceLayout, .iPhoneLyricsPanelWidth

### Community 191 - "MediaLibraryLayout"
Cohesion: 0.17
Nodes (5): MediaLibraryLayout, .expandedGridColumns, .overlayPopTransition, .overlayScrimTransition, .expandedThumbSize

### Community 192 - "PresentationTextConfiguration"
Cohesion: 0.16
Nodes (5): PresentationTextConfiguration, .contentAlignment, SlideTextStyle, .emptyLinePlaceholder, .resolvedConfiguration

### Community 196 - "String"
Cohesion: 0.15
Nodes (5): PendingLyricMediaLinks, ProPresenterImportOptions, ProPresenterPlaylistImporter, LoadedPresentation, ProPresenterPlaylistImportResult

### Community 197 - "SlideStyleControlsView"
Cohesion: 0.17
Nodes (7): SlideStyleControlsView, .fontSizeBinding, .horizontalMarginBinding, .layoutControls, .shadowControls, .verticalMarginBinding, .wordSizeSection

### Community 200 - "LyricPlaySyncMessageKind"
Cohesion: 0.14
Nodes (14): LyricPlaySyncMessageKind, airFrame, catalogRequest, catalogResponse, error, linkSection, linkSectionAck, mediaCatalogRequest (+6 more)

### Community 209 - ".videoID"
Cohesion: 0.30
Nodes (3): YouTubeLinkParser, .embedOrigin, .body

### Community 215 - "PresentationBackgroundLayer"
Cohesion: 0.12
Nodes (12): PresentationBackground, .isYouTube, AppBackgroundAnimation, .transition, AppBackgroundView, .layerIdentity, .shellBackground, PresentationBackgroundLayer (+4 more)

### Community 238 - "WorkspaceCompactLayout.swift"
Cohesion: 0.29
Nodes (6): EnvironmentValues, .workspaceCompactLayout, WorkspaceCompactLayoutKey, WorkspaceDevice, .isPad, .isPhone

## Knowledge Gaps
- **643 isolated node(s):** `.displayName`, `.rotateIPhoneTitle`, `.rotateIPhoneBody`, `.languageSection`, `.languageSystem` (+638 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1028 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **55 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AppViewModel` connect `AppViewModel` to `.resolveAssetID`, `LyricTheme`, `LvoqShowApp`, `LyricEditorView`, `LyricSlide`, `ContentView`, `Treatment`, `SlideGridView`, `VideoPlaybackController`, `PlaylistEditorSheet`, `MediaAsset`, `.scaleToFit`, `BackgroundContentMode`, `Sendable`, `String`, `GlobalStyleEditorContent`, `BibleBookInfo`, `LibraryPlaylist`, `LyricRepository`, `YouTubePlaybackController`, `PresentationVideoControls`, `AppViewModel.swift`, `VideoLibrarySection`, `BiblePresentationSheet`, `.showPresentation`, `BibleVersionIndex`, `LyricSlideTag`, `MainView`, `BibleVersionRepository`, `SimplePlaySyncDisplayState`, `CenterPanelView`, `SlideTransitionTextContainer`, `LyricsLibraryPanelView`, `GlassIconButton`, `PresentationBackgroundLayer`, `PresentationFontWeight`, `GlobalStyleEditorView`, `SettingsSheet`, `.showPresentation`, `MediaAssetKind`, `BibleChapterIndex`, `BibleSlideGridView`, `LyricImportParser`, `MediaImportToolbarButton`, `PresentationPreviewView`, `PresentationBackgroundPreference`?**
  _High betweenness centrality (0.167) - this node is a cross-community bridge._
- **Are the 19 inferred relationships involving `AppViewModel` (e.g. with `.body` and `LvoqShowApp`) actually correct?**
  _`AppViewModel` has 19 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.displayName`, `.rotateIPhoneTitle`, `.rotateIPhoneBody` to the rest of the system?**
  _643 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `LyricTheme` be split into smaller, more focused modules?**
  _Cohesion score 0.06127946127946128 - nodes in this community are weakly interconnected._
- **Why does `LyricSlide` connect `LyricSlide` to `LyricSlideLivePreview`, `LyricEditorView`, `AppViewModel`, `Treatment`, `Foundation`, `SlideGridView`, `.apply`, `MediaAsset`, `SlideAnimationProfile`, `BackgroundContentMode`, `TextStyleSlidePreviewNavigator`, `Sendable`, `SlideTypographyDirection`, `GlobalStyleEditorContent`, `LyricEditorSlideRail`, `.body`, `LyricDocument`, `LyricSlideTag`, `.makeSlides`, `String`, `CodingKeys`, `.range`, `WordFontSizeOverride`, `MediaAssetKind`, `BibleChapterIndex`, `LyricImportParser`, `LyricLanguage`?**
  _High betweenness centrality (0.087) - this node is a cross-community bridge._
- **Are the 33 inferred relationships involving `LyricSlide` (e.g. with `.rebuildAttachedMediaAssetIDs()` and `.refreshAttachedMediaAssetIDs()`) actually correct?**
  _`LyricSlide` has 33 INFERRED edges - model-reasoned connections that need verification._
- **Should `LyricEditorView` be split into smaller, more focused modules?**
  _Cohesion score 0.04929895974672094 - nodes in this community are weakly interconnected._