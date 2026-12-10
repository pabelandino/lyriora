# Graph Report - LvoqShow  (2026-12-10)

## Corpus Check
- 172 files · ~88,976 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 11 file(s) not represented in the graph (top: (none) 2, .xcstrings 2, .pro 2)

## Summary
- 3318 nodes · 8016 edges · 189 communities (137 shown, 52 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 670 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `1aebd9c6`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- L10n
- .resolveAssetID
- ThemeMiniPreview
- Entry
- TextFrameEditorCanvas
- LyricEditorView
- .resolvedMetrics
- LyricSlide
- AppViewModel
- ExternalDisplaySceneCoordinator
- String
- SlideWorkspaceMediaTile
- TypewriterRevealText
- TestError
- SlideGridView
- LocalFileImageBackground
- LyricStyleProfile
- TextAnimationEditorSection
- VideoPlaybackController
- SwiftUI
- MetalTextEffectRenderer
- PlaylistEditorSheet
- TextAnimationTarget
- TextFrameGeometry
- ExplicitLinePresentationText
- .scaleToFit
- SlideAnimationProfile
- PresentationFontDesign
- TextStyleSlidePreviewNavigator
- ZipError
- SlideTextStyle
- Sendable
- LoopingVideoBackgroundRepresentable
- GlassCircleIcon
- String
- GlobalStyleEditorContent
- YouTubeEmbedBackgroundView.swift
- TextEffectUniforms
- MetalTextEffectRepresentable
- LibraryPlaylist
- GlassPanel.swift
- ExternalPresentationContainerViewController
- LyricRepository
- LibrarySearchHighlight
- YouTubePlaybackController
- View
- ClearerAnchorView
- LyricEditor
- TextAnimationStylePreset
- PassStyle
- .fetchTitle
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
- Recipe
- BibleVersionDisplayFormatter
- CodingKeys
- Handle
- SlideTransitionTextContainer
- BackgroundFitToolbar
- LyricsLibraryPanelView
- MediaSectionKind
- DefaultBackgroundMeshStyle
- SimplePlayConnectionInfoSheet
- .linearGradient
- .resolved
- .range
- PresentationTextHorizontalAlignment
- GlassIconButton
- SlideThumbnailView
- PresentationFontWeight
- GlobalStyleEditorView
- ArtDirection
- CaseIterable
- SettingsSheet
- .showPresentation
- VideoPlaybackMode
- Settings
- ParsedSlideText
- PlaylistEditorSheet
- PlaylistMediaPreview
- PlayerLayerView
- CodingKeys
- LyricTheme
- ThemePrompt
- TransitionSpeedControl
- MediaAssetKind
- BibleChapterIndex
- DisplayInfoSheet
- .resolve
- .thumbnailContent
- BibleSlideGridView
- LyricImportParser
- content
- SlideTextFrame
- PresentationFontFamily
- SlideWorkspaceItem
- MediaAsset
- PresentationPreviewView
- StickyPreviewEditorLayout
- ProPresenterPresentationParser
- ThemeRepository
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
- Foundation
- AppViewModel.swift
- .init
- GlassMorphAnimation.swift
- ThemeSavePromptSheet
- SlideTypographyDirection
- BibleBookInfo
- Kind
- .shadowColor
- LyricEditorSlideRail
- BibleThemeQuickPicker
- CodingKeys
- PresentationVideoControls
- ExplicitLinePresentationText
- RichTextSlide
- AppViewModel.swift
- CodingKeys
- BiblePresentationSheet
- LyricEditorHeaderBar
- CodingKey
- LyricSlideTag
- CodingKeys
- MainView
- MediaLibraryLayout
- PresentationTextConfiguration
- .readImportPayload
- .makeSlides
- String
- SlideStyleControlsView
- LyricPlaySyncMessageKind
- Orientation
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
9. `PresentationTextConfiguration` - 49 edges
10. `GlobalStyleEditorContent` - 49 edges

## Surprising Connections (you probably didn't know these)
- `.selectedTheme` --references--> `LyricTheme`  [INFERRED]
  LvoqShow/Views/Components/ThemePreviewCard.swift → LvoqShow/Models/LyricTheme.swift
- `.searchCard` --calls--> `Image`  [INFERRED]
  LvoqShow/Views/Bible/BiblePresentationSheet.swift → LvoqShow/Views/Components/YouTubeEmbedBackgroundView.swift
- `.body` --calls--> `Image`  [INFERRED]
  LvoqShow/Views/Components/GlassPanel.swift → LvoqShow/Views/Components/YouTubeEmbedBackgroundView.swift
- `.titleLabel` --calls--> `Image`  [INFERRED]
  LvoqShow/Views/Components/LibrarySearchField.swift → LvoqShow/Views/Components/YouTubeEmbedBackgroundView.swift
- `.body` --calls--> `Image`  [INFERRED]
  LvoqShow/Views/Components/SlideAttachedMediaCueView.swift → LvoqShow/Views/Components/YouTubeEmbedBackgroundView.swift

## Import Cycles
- None detected.

## Communities (189 total, 52 thin omitted)

### Community 0 - "L10n"
Cohesion: 0.21
Nodes (10): L10n, App, .displayName, Common, .cancel, .ok, .save, Main (+2 more)

### Community 2 - "ThemeMiniPreview"
Cohesion: 0.14
Nodes (15): ThemeGalleryView, .body, ThemeMiniPreview, .body, ThemePickerCard, .body, ThemePickerMenu, .body (+7 more)

### Community 3 - "Entry"
Cohesion: 0.25
Nodes (7): LocalImageCache, BoxedEntry, CacheKey, Entry, .body, .body, .body

### Community 4 - "TextFrameEditorCanvas"
Cohesion: 0.13
Nodes (10): TextFrameEditorCanvas, .body, .editGesture, .guideColor, Interaction, move, resize, .screenScale (+2 more)

### Community 5 - "LyricEditorView"
Cohesion: 0.05
Nodes (32): LyricEditorNavigationOption, .id, lyrics, .systemImage, .title, typography, LyricEditorLifecycleModifier, .importErrorPresented (+24 more)

### Community 7 - "LyricSlide"
Cohesion: 0.11
Nodes (8): slow, upbeat, LyricSlide, LyricSlideMetadataPreservation, KineticTypographyDirectorTests, .aliveLyric, .longLine, .verse

### Community 8 - "AppViewModel"
Cohesion: 0.04
Nodes (34): BibleVersionRepositoryProtocol, AppViewModel, .airSignature, .bibleSlides, .canRestoreImportedSlideBackground, .canRestoreSlideBackgroundCue, .hasControllableVideoBackgroundSelected, .hasCustomBackgroundSelected (+26 more)

### Community 10 - "String"
Cohesion: 0.17
Nodes (11): LyricMotionMood, .displayName, TypographyComposition, contrast, flow, marquee, overlap, poster (+3 more)

### Community 11 - "SlideWorkspaceMediaTile"
Cohesion: 0.21
Nodes (7): SlideWorkspaceMediaThumbnailImage, SlideWorkspaceMediaTile, .body, .kindIcon, .kindLabel, .mediaPreview, SlideWorkspaceMediaVideoThumbnail

### Community 12 - "TypewriterRevealText"
Cohesion: 0.05
Nodes (24): AppLocaleEnvironmentModifier, AppLocalization, .environmentLocale, .resolvedLocale, View, AnimatedTextSegmentModifier, SequentialWordTransitionModifier, .animatableData (+16 more)

### Community 13 - "TestError"
Cohesion: 0.13
Nodes (11): MediaRepositoryError, invalidYouTubeLink, MetadataError, cancelled, thumbnailFailed, LocalImageDecoderTests, TestError, failedToCreateContext (+3 more)

### Community 14 - "SlideGridView"
Cohesion: 0.23
Nodes (5): SlideGridView, .slideGridHeader, .slideZoomControl, .thumbnailWidth, .workspaceHasTimelineContent

### Community 15 - "LocalFileImageBackground"
Cohesion: 0.15
Nodes (13): LocalImageDecoder, Tier, .maxPixelSize, presentation, thumbnail, .body, LocalFileImageBackground, .body (+5 more)

### Community 16 - "LyricStyleProfile"
Cohesion: 0.20
Nodes (5): LyricStyleProfile, LyricImportResult, MarkdownLyricParser, .activeThemeName, LvoqShowTests

### Community 17 - "TextAnimationEditorSection"
Cohesion: 0.11
Nodes (15): TextAnimationEditorSection, .activeEffectKind, .activeTransitionKind, .animationResetToolbar, .animationStatusSummary, .body, .effectAssignmentControls, .previewWordCount (+7 more)

### Community 19 - "SwiftUI"
Cohesion: 0.17
Nodes (5): AppKit, AVFoundation, AVKit, SwiftUI, UIKit

### Community 21 - "PlaylistEditorSheet"
Cohesion: 0.17
Nodes (8): PlaylistEditorSheet, .allItemIDs, .availableItems, .availableSearchPlaceholder, .body, .filteredAvailableItems, .resolvedPlaylist, .showsMediaPreview

### Community 24 - "TextAnimationTarget"
Cohesion: 0.17
Nodes (12): CodingKeys, assignments, effectAssignments, effectFallback, effectIntensity, effectSpeed, fallbackAnimation, transitionAssignments (+4 more)

### Community 25 - "TextFrameGeometry"
Cohesion: 0.17
Nodes (8): TextFrameGeometry, Guide, .id, Metrics, .boxRect, ResizeDraft, SnapCandidate, TextFrameGeometryTests

### Community 26 - "ExplicitLinePresentationText"
Cohesion: 0.16
Nodes (12): .body, EditorAdaptivePresentationText, .displayText, .lines, EditorPreviewSizing, exact, scaledApproximation, EnvironmentValues (+4 more)

### Community 27 - ".scaleToFit"
Cohesion: 0.24
Nodes (5): PresentationLayout, .presentationLayoutCanvasSize, .canvasAspectRatio, .canvasSize, .previewSection

### Community 28 - "SlideAnimationProfile"
Cohesion: 0.09
Nodes (20): SlideAnimationProfile, .hasAnimations, .hasPersistentEffects, .hasProPersistentEffects, .hasTransition, .preferredEffectSelectionTarget, .preferredTransitionSelectionTarget, .transitionsOnly (+12 more)

### Community 29 - "PresentationFontDesign"
Cohesion: 0.18
Nodes (8): LyricEditorLaunch, PresentationFontDesign, `default`, .id, .label, monospaced, rounded, serif

### Community 30 - "TextStyleSlidePreviewNavigator"
Cohesion: 0.23
Nodes (4): TextStyleSlidePreviewNavigator, .body, .positionTitle, .wandPresented

### Community 31 - "ZipError"
Cohesion: 0.17
Nodes (11): ImportError, emptyPlaylist, .errorDescription, missingIndex, ZipError, entryTooLarge, .errorDescription, invalidArchive (+3 more)

### Community 32 - "SlideTextStyle"
Cohesion: 0.12
Nodes (11): PresentationTextVerticalAlignment, bottom, center, .id, .label, .swiftUI, top, SlideTextStyle (+3 more)

### Community 33 - "Sendable"
Cohesion: 0.13
Nodes (17): LinkSectionCommand, LyricAirSnapshot, LyricPlaySync, LyricPlaySyncCodec, LyricPlaySyncMediaKind, image, video, LyricPlaySyncMessage (+9 more)

### Community 34 - "LoopingVideoBackgroundRepresentable"
Cohesion: 0.10
Nodes (8): VideoSeekRequest, VideoProgressReporter, LoopingVideoBackground, .body, LoopingVideoBackgroundRepresentable, Coordinator, LoopingVideoPlayerView, VideoPlayerConfigurator

### Community 35 - "GlassCircleIcon"
Cohesion: 0.13
Nodes (15): GlassCircleIcon, Layout, LibraryMorphSearchHeader, .body, .collapsedSearchButton, .controlSize, .isSearchActive, .resolvedHorizontalPadding (+7 more)

### Community 36 - "String"
Cohesion: 0.11
Nodes (8): ProPresenterImportSummary, PickedImageFile, .transferRepresentation, PickedVideoFile, .transferRepresentation, MediaImportToolbarButton, .body, .photoPickerSelection

### Community 37 - "GlobalStyleEditorContent"
Cohesion: 0.09
Nodes (18): GlobalStyleEditorContent, .animationProfileBinding, .body, .currentSlide, .displayedAnimationProfile, .displayedTypographyDirection, .editsSharedStyle, .lyricDefaultAnimationBinding (+10 more)

### Community 38 - "YouTubeEmbedBackgroundView.swift"
Cohesion: 0.22
Nodes (10): YouTubeEmbedBackgroundView, .body, .playbackRequest, YouTubeEmbedLoader, YouTubeEmbedPlaybackRequest, YouTubeEmbedSession, YouTubeEmbedWebView, .body (+2 more)

### Community 39 - "TextEffectUniforms"
Cohesion: 0.13
Nodes (10): lyricTextFragment(), lyricTextVertex(), TextEffectUniforms, chromaticStrength, glitchStrength, glowStrength, scanlineStrength, time (+2 more)

### Community 40 - "MetalTextEffectRepresentable"
Cohesion: 0.13
Nodes (10): MetalTextEffectParameters, .isActive, TextEffectUniformsMetal, MetalTextEffectSupport, MetalTextEffectContainer, .body, MetalTextEffectRepresentable, ContainerView (+2 more)

### Community 41 - "LibraryPlaylist"
Cohesion: 0.06
Nodes (30): LibraryPlaylist, LibraryPlaylistKind, image, lyric, .systemImage, .title, video, PlaylistRepository (+22 more)

### Community 42 - "GlassPanel.swift"
Cohesion: 0.12
Nodes (12): GlassCapsuleToolbar, .body, GlassControlBorderModifier, GlassControlChrome, GlassToolbarIconSize, .frameSize, .iconFont, prominent (+4 more)

### Community 44 - "LyricRepository"
Cohesion: 0.12
Nodes (4): LyricRepository, .storageDirectoryURL, LyricRepositoryProtocol, ThemeRepositoryProtocol

### Community 45 - "LibrarySearchHighlight"
Cohesion: 0.15
Nodes (6): LibrarySearch, LyricDocument, .searchableText, LibrarySearchHighlight, HighlightedSearchSnippetText, .body

### Community 46 - "YouTubePlaybackController"
Cohesion: 0.19
Nodes (3): YouTubePlaybackController, YouTubeEmbedWebViewRepresentable, Coordinator

### Community 47 - "View"
Cohesion: 0.19
Nodes (10): AnimatedPresentationText, .allowsEffectTimelineUpdates, .animatedBody, .kineticWords, .proRenderQuality, .shouldRenderAnimatedContent, .shouldRunEffectTimeline, .widthFill (+2 more)

### Community 48 - "ClearerAnchorView"
Cohesion: 0.23
Nodes (3): NavigationSplitViewBackgroundClearer, ClearerAnchorView, View

### Community 49 - "LyricEditor"
Cohesion: 0.16
Nodes (24): LyricEditor, .artist, .artistPlaceholder, .customSlide, .customStyle, .editTitle, .emptySlide, .importError (+16 more)

### Community 50 - "TextAnimationStylePreset"
Cohesion: 0.22
Nodes (3): TextAnimationStylePreset, TextAnimationPresetPicker, .body

### Community 51 - "PassStyle"
Cohesion: 0.15
Nodes (8): PassStyle, .contrastHeroEntrance, .contrastQuietEntrance, .marqueeEntrance, .posterEntrance, .reversed, .rotationSign, .shift

### Community 52 - ".fetchTitle"
Cohesion: 0.18
Nodes (4): YouTubeMetadataLoader, OEmbedResponse, YouTubeProgressParser, YouTubeProgressSnapshot

### Community 53 - "BibleXMLDocumentPicker"
Cohesion: 0.14
Nodes (5): BibleImportPresentation, BibleXMLDocumentPicker, Coordinator, UIViewController, View

### Community 54 - "LyricDocument"
Cohesion: 0.10
Nodes (7): LyricDocument, .attachedMediaCount, .hasAttachedMedia, .previewSnippet, .resolvedAttachedMediaAssetIDs, .slides, LyricSectionSource

### Community 55 - "LyrioraUITests"
Cohesion: 0.15
Nodes (4): LyrioraUITests, LyrioraUITestsLaunchTests, .runsForEachTargetApplicationUIConfiguration, XCTest

### Community 56 - ".showPresentation"
Cohesion: 0.12
Nodes (6): ExternalDisplayManager, .displayMonitorInterval, ExternalPresentationWindow, .canBecomeKey, .canBecomeMain, .isExternalDisplayConnected

### Community 57 - "TextAnimationKind"
Cohesion: 0.04
Nodes (48): TextAnimationKind, assemble, .basicCases, blink, blinkSemiRotate, bounce, chromaticShift, .displayName (+40 more)

### Community 59 - "ProTextSegmentView"
Cohesion: 0.16
Nodes (7): ProTextRenderQuality, live, preview, BibleTransitionStyleSection, .body, ProTextSegmentView, .body

### Community 60 - "ProPresenterZipReader"
Cohesion: 0.17
Nodes (6): ProPresenterZipEntry, ProPresenterZipReader, CentralDirectoryRecord, EndOfCentralDirectory, Zip64EndOfCentralDirectory, Zip64ExtraField

### Community 61 - "AppLocale"
Cohesion: 0.25
Nodes (8): AppLocale, english, .id, .languageCode, .localizedName, portuguese, spanish, AppLocaleCatalog

### Community 62 - "BlurredBackgroundLayer"
Cohesion: 0.29
Nodes (4): BlurredBackgroundLayer, .body, BlurredBackgroundModifier, View

### Community 63 - "IOSLyricSourceSelectionScroller"
Cohesion: 0.15
Nodes (7): IOSLyricSourceSelectionScroller, Coordinator, .lyricSourcePane, LyricSourceSelectionScroller, .body, MacLyricSourceSelectionScroller, Coordinator

### Community 64 - "CGSize"
Cohesion: 0.17
Nodes (8): BoxFitSizePreferenceKey, ScaledToFitBoxModifier, .scaleAmount, ScaledToFitWidthModifier, .fittedSize, .scaleAmount, View, WidthFitSizePreferenceKey

### Community 65 - "BibleVersionRepository"
Cohesion: 0.11
Nodes (9): BibleVersionManifest, BibleVersionRepository, .importableContentTypes, BibleXMLParser, BibleXMLParserError, .errorDescription, invalidFormat, parseFailed (+1 more)

### Community 66 - "SimplePlaySyncDisplayState"
Cohesion: 0.15
Nodes (12): SimplePlayConnectionIndicator, .body, .shouldAnimateGlow, SimplePlaySyncDisplayState, .accentColor, .accessibilityLabel, connected, disconnected (+4 more)

### Community 68 - "TextStyle"
Cohesion: 0.32
Nodes (11): TextStyle, .alignBottom, .alignCenter, .alignLeft, .alignMiddle, .alignRight, .alignTop, .weightBold (+3 more)

### Community 69 - "CenterPanelView"
Cohesion: 0.20
Nodes (8): CenterPanelView, .presentationToolbar, .slideGridSection, WorkspaceDisplayToolbar, .body, .displayButtonAccessibilityLabel, .iPadPortraitDetailWorkspace, .iPhoneLandscapeDetailWorkspace

### Community 70 - "Source"
Cohesion: 0.40
Nodes (5): Source, liveContainer, liveWindow, sceneCoordinateSpace, screenBounds

### Community 71 - "Recipe"
Cohesion: 0.18
Nodes (9): Recipe, breath, chorus, contrast, marquee, overlap, poster, tilt (+1 more)

### Community 72 - "BibleVersionDisplayFormatter"
Cohesion: 0.35
Nodes (4): BibleVersionDisplayFormatter, .prettyDisplayName, String, .nilIfEmpty

### Community 73 - "CodingKeys"
Cohesion: 0.14
Nodes (14): CodingKeys, animationProfile, backgroundMediaAssetID, id, importedBackgroundMediaAssetID, order, proPresenterLabel, simplePlaySectionID (+6 more)

### Community 74 - "Handle"
Cohesion: 0.12
Nodes (16): Handle, .accessibilityName, bottom, bottomLeading, bottomTrailing, .id, leading, .resizeMode (+8 more)

### Community 75 - "SlideTransitionTextContainer"
Cohesion: 0.06
Nodes (21): LyricPlaySyncServer, State, failed, ready, starting, stopped, LyricPlaySyncTransportError, emptyResponse (+13 more)

### Community 76 - "BackgroundFitToolbar"
Cohesion: 0.10
Nodes (21): BackgroundContentMode, auto, fill, fit, .id, .label, landscape, portrait (+13 more)

### Community 77 - "LyricsLibraryPanelView"
Cohesion: 0.13
Nodes (10): Layout, .trailingControlInset, LyricCardView, .footerShape, .overflowActions, LyricsLibraryPanelView, .deleteAlertBinding, .filteredLyrics (+2 more)

### Community 78 - "MediaSectionKind"
Cohesion: 0.24
Nodes (6): MediaLibraryExpandedOverlay, MediaSectionFramesKey, .defaultValue, MediaSectionKind, images, videos

### Community 79 - "DefaultBackgroundMeshStyle"
Cohesion: 0.08
Nodes (20): .body, DefaultBackgroundMeshStyle, .colors, daylightWaves, morningHaze, twilightWaves, violetDusk, .wavePoints (+12 more)

### Community 80 - "SimplePlayConnectionInfoSheet"
Cohesion: 0.25
Nodes (5): SimplePlayConnectionInfoSheet, .body, .manualModeBinding, .state, .statusFooter

### Community 84 - "PresentationTextHorizontalAlignment"
Cohesion: 0.14
Nodes (9): Alignment, PresentationTextHorizontalAlignment, center, .id, .label, leading, .swiftUI, .textAlignment (+1 more)

### Community 85 - "GlassIconButton"
Cohesion: 0.15
Nodes (8): GlassIconButton, .body, Action, Constants, PresentationActionsToolbar, .body, .clearActionsCapsule, .videoControlsCapsule

### Community 86 - "SlideThumbnailView"
Cohesion: 0.29
Nodes (4): SlideThumbnailView, .body, .textInset, .thumbnailScale

### Community 87 - "PresentationFontWeight"
Cohesion: 0.10
Nodes (15): AppSettings, PresentationFontWeight, bold, .id, .label, medium, regular, semibold (+7 more)

### Community 88 - "GlobalStyleEditorView"
Cohesion: 0.23
Nodes (4): KeyboardDismissal, GlobalStyleEditorView, .body, .hasStyleChanges

### Community 89 - "ArtDirection"
Cohesion: 0.21
Nodes (12): ArtDirection, .cancel, .customStyleNote, .generateHelp, .inspectEmpty, .inspectHelp, .joyful, .moodMessage (+4 more)

### Community 90 - "CaseIterable"
Cohesion: 0.29
Nodes (5): AnimationApplyScope, allSlides, currentSlide, .id, .label

### Community 91 - "SettingsSheet"
Cohesion: 0.23
Nodes (8): DefaultBackgroundPresetPreview, .body, DefaultBackgroundPreviewCard, .body, SettingsSheet, .defaultBackgroundSection, .languagePickerSelection, .lyricsLibrarySection

### Community 93 - "VideoPlaybackMode"
Cohesion: 0.29
Nodes (5): VideoPlaybackMode, loop, .loopsVideo, playOnce, .toggled

### Community 94 - "Settings"
Cohesion: 0.33
Nodes (5): Settings, .languageFooter, .languageSection, .languageSystem, .languageSection

### Community 95 - "ParsedSlideText"
Cohesion: 0.15
Nodes (7): ParsedSlideText, .isEmpty, .totalWordCount, SlideTextTokenizer, TextAnimationSelectionResolver, .parsedSampleText, .scopeTargets

### Community 96 - "PlaylistEditorSheet"
Cohesion: 0.09
Nodes (23): .body, PlaylistGlassColumn, .body, PlaylistGlassEmptyState, .body, PlaylistGlassNameField, .body, PlaylistGlassRowButton (+15 more)

### Community 97 - "PlaylistMediaPreview"
Cohesion: 0.40
Nodes (4): PlaylistMediaPreview, .body, PlaylistVideoPreview, .body

### Community 98 - "PlayerLayerView"
Cohesion: 0.13
Nodes (7): AVPlayerLayerRepresentable, PlayerLayerView, .layerClass, .playerLayer, AVPlayerLayerView, .body, AVPlayerViewRepresentable

### Community 99 - "CodingKeys"
Cohesion: 0.18
Nodes (9): CodingKeys, linkedSectionID, order, preview, slideID, tag, text, SlideTextMarkup (+1 more)

### Community 100 - "LyricTheme"
Cohesion: 0.24
Nodes (3): LyricTheme, .recentBibleThemes, .previewText

### Community 101 - "ThemePrompt"
Cohesion: 0.35
Nodes (10): ThemePrompt, .defaultName, .dontSave, .exitMessage, .lyricMessage, .name, .namePlaceholder, .save (+2 more)

### Community 102 - "TransitionSpeedControl"
Cohesion: 0.20
Nodes (4): .defaultTransitionControls, TransitionSpeedControl, .body, .durationLabel

### Community 103 - "MediaAssetKind"
Cohesion: 0.10
Nodes (12): .index, MediaAsset, .listLabel, MediaAssetKind, image, video, MediaIndexEntry, MediaRepository (+4 more)

### Community 104 - "BibleChapterIndex"
Cohesion: 0.12
Nodes (14): BibleBookIndex, BibleChapterIndex, .verseCount, BiblePresentationSlide, BibleReadingSession, .canGoPreviousInStrip, .previewSlide, BibleSearchHint (+6 more)

### Community 105 - "DisplayInfoSheet"
Cohesion: 0.14
Nodes (5): ExternalDisplayInfo, .resolutionDescription, DisplayInfoSheet, .body, .statusDescription

### Community 107 - ".thumbnailContent"
Cohesion: 0.53
Nodes (3): LocalFileThumbnailImage, LocalFileVideoThumbnail, .expandedGridBody

### Community 108 - "BibleSlideGridView"
Cohesion: 0.11
Nodes (13): BibleSlideGridView, .body, .canGoNext, .slideCounterLabel, .thumbnailWidth, BibleSlideThumbnailView, .borderColor, .borderWidth (+5 more)

### Community 109 - "LyricImportParser"
Cohesion: 0.16
Nodes (8): LyricImportError, empty, .errorDescription, notText, unsupportedContent, LyricImportParser, ParsedSections, LyricSectionParseResult

### Community 110 - "content"
Cohesion: 0.25
Nodes (6): content, .body, .body, .body, SlideTextBlockPosition, .body

### Community 112 - "PresentationFontFamily"
Cohesion: 0.07
Nodes (27): PresentationFontFamily, americanTypewriter, arial, avenirNext, baskerville, courierNew, didot, futura (+19 more)

### Community 113 - "SlideWorkspaceItem"
Cohesion: 0.33
Nodes (4): SlideWorkspaceItem, .id, media, slide

### Community 114 - "MediaAsset"
Cohesion: 0.07
Nodes (32): LibrarySearchEmptyState, ClipboardLinkReader, .string, ImageLibrarySection, .imageAssetList, .isPlaylistFiltered, MediaImportContentTypes, .videosAndAudio (+24 more)

### Community 115 - "PresentationPreviewView"
Cohesion: 0.12
Nodes (11): PresentationState, PresentationContentView, .textConfiguration, PresentationPreviewView, .isVideoBackground, .previewMetadataBar, .previewStage, .showsSlidePlaceholder (+3 more)

### Community 116 - "StickyPreviewEditorLayout"
Cohesion: 0.40
Nodes (3): StickyPreviewEditorLayout, .body, .stickyBackground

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
Cohesion: 0.09
Nodes (17): LyricPreviewBackgroundStyle, borderOnly, settingsDefault, LyricSlideLivePreview, .body, .compactCanvasPreview, .compactHeight, .cornerRadius (+9 more)

### Community 129 - "AdaptivePresentationText"
Cohesion: 0.12
Nodes (9): PresentationAnimationQuality, .effectFrameInterval, live, preview, BiblePresentationFooterView, .body, .body, AdaptivePresentationText (+1 more)

### Community 130 - "TextStyleArtDirectionControls"
Cohesion: 0.33
Nodes (3): .artDirectionOverlay, TextStyleArtDirectionControls, .body

### Community 139 - "Foundation"
Cohesion: 0.09
Nodes (12): CoreGraphics, Foundation, ImageIO, LvoqShow, AppBranding, .displayName, ResolvedBackgroundContentMode, fill (+4 more)

### Community 142 - "AppViewModel.swift"
Cohesion: 0.18
Nodes (4): String, .nilIfEmpty, MacFileImportPanel, UniformTypeIdentifiers

### Community 161 - "ThemeSavePromptSheet"
Cohesion: 0.25
Nodes (3): ThemeSavePromptSheet, .header, .trimmedThemeName

### Community 162 - "SlideTypographyDirection"
Cohesion: 0.57
Nodes (3): LineTypographyTreatment, SlideTypographyDirection, WordTypographyPose

### Community 166 - "BibleBookInfo"
Cohesion: 0.14
Nodes (6): BibleBookCatalog, BibleBookInfo, .id, BibleSearchEngine, BibleSearchIndex, BibleSearchIndexEntry

### Community 167 - "Kind"
Cohesion: 0.33
Nodes (6): Kind, blank, lowerThirdLabel, lyrics, mediaFile, other

### Community 169 - ".shadowColor"
Cohesion: 0.19
Nodes (6): .body, .foregroundColor, GlassToolbarIconStyle, .expandedSearchField, .themeNameField, .body

### Community 171 - "LyricEditorSlideRail"
Cohesion: 0.10
Nodes (16): CodingKeys, defaultAnimationProfile, defaultStyle, name, tagStyles, LyricEditorSlideRail, .body, .emptyState (+8 more)

### Community 174 - "CodingKeys"
Cohesion: 0.10
Nodes (21): CodingKeys, fontDesign, fontFamily, fontWeight, horizontalAlignment, horizontalPaddingRatio, isAdaptiveScalingEnabled, lineSpacing (+13 more)

### Community 175 - "PresentationVideoControls"
Cohesion: 0.28
Nodes (6): .body, PresentationVideoControls, .activeDuration, .displayedCurrentTime, .sliderBinding, .usesYouTubePlayback

### Community 176 - "ExplicitLinePresentationText"
Cohesion: 0.33
Nodes (4): .body, ExplicitLinePresentationText, .body, .renderedFontSize

### Community 179 - "AppViewModel.swift"
Cohesion: 0.25
Nodes (4): VideoControlsReveal, Observation, Photos, PhotosUI

### Community 181 - "CodingKeys"
Cohesion: 0.11
Nodes (18): CodingKeys, attachedMediaAssetIDs, colorSeed, createdAt, defaultBackgroundMediaAssetID, id, importedDefaultBackgroundMediaAssetID, language (+10 more)

### Community 182 - "BiblePresentationSheet"
Cohesion: 0.13
Nodes (11): BiblePresentationSheet, .availableVerseCount, .bibleAnimationBinding, .bibleStyleBinding, .body, .filteredBooks, .hintsSection, .manualPassageCard (+3 more)

### Community 183 - "LyricEditorHeaderBar"
Cohesion: 0.20
Nodes (10): LyricEditorChrome, LyricEditorHeaderBar, .body, LyricEditorHeaderButton, LyricEditorNavRow, .body, MacLyricEditorHeaderChrome, .body (+2 more)

### Community 185 - "CodingKey"
Cohesion: 0.33
Nodes (5): CodingKeys, centerX, centerY, isCustomPlacement, widthRatio

### Community 187 - "LyricSlideTag"
Cohesion: 0.08
Nodes (22): LyricLanguage, .displayName, english, .id, spanish, unknown, LyricSlideTag, bridge (+14 more)

### Community 188 - "CodingKeys"
Cohesion: 0.33
Nodes (6): CodingKeys, assetID, hideLyrics, kind, projectID, sectionID

### Community 189 - "MainView"
Cohesion: 0.15
Nodes (10): ContentView, .body, MainView, .adaptiveWorkspace, .iPadPortraitWorkspace, .iPhoneLandscapeWorkspace, .iPhonePortraitPrompt, .landscapeWorkspace (+2 more)

### Community 191 - "MediaLibraryLayout"
Cohesion: 0.15
Nodes (6): MediaLibraryGridToggle, MediaLibraryLayout, .expandedGridColumns, .overlayPopTransition, .overlayScrimTransition, .expandedThumbSize

### Community 192 - "PresentationTextConfiguration"
Cohesion: 0.16
Nodes (5): PresentationTextConfiguration, .contentAlignment, SlideTextStyle, .emptyLinePlaceholder, .resolvedConfiguration

### Community 196 - "String"
Cohesion: 0.13
Nodes (8): PendingLyricMediaLinks, ProPresenterImportOptions, ProPresenterImportProgress, Phase, lyrics, media, ProPresenterPlaylistImporter, LoadedPresentation

### Community 197 - "SlideStyleControlsView"
Cohesion: 0.13
Nodes (9): WordFontSizeOverride, WordFontSizeResolver, SlideStyleControlsView, .fontSizeBinding, .horizontalMarginBinding, .layoutControls, .shadowControls, .verticalMarginBinding (+1 more)

### Community 200 - "LyricPlaySyncMessageKind"
Cohesion: 0.14
Nodes (14): LyricPlaySyncMessageKind, airFrame, catalogRequest, catalogResponse, error, linkSection, linkSectionAck, mediaCatalogRequest (+6 more)

### Community 201 - "Orientation"
Cohesion: 0.67
Nodes (3): Orientation, horizontal, vertical

### Community 209 - ".videoID"
Cohesion: 0.30
Nodes (3): YouTubeLinkParser, .embedOrigin, .body

### Community 215 - "PresentationBackgroundLayer"
Cohesion: 0.09
Nodes (19): PresentationBackground, .isYouTube, ConfigurableDefaultGradientView, .layerIdentity, DefaultBackgroundSettings, AppBackgroundAnimation, .transition, AppBackgroundView (+11 more)

### Community 238 - "WorkspaceCompactLayout.swift"
Cohesion: 0.33
Nodes (5): EnvironmentValues, .workspaceCompactLayout, WorkspaceDevice, .isPad, .isPhone

## Knowledge Gaps
- **643 isolated node(s):** `poster`, `marquee`, `overlap`, `contrast`, `breath` (+638 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1027 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **52 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AppViewModel` connect `AppViewModel` to `LvoqShowApp`, `LyricEditorView`, `LyricSlide`, `SlideGridView`, `LyricStyleProfile`, `VideoPlaybackController`, `PlaylistEditorSheet`, `.activateBackgroundAsset`, `.scaleToFit`, `PresentationFontDesign`, `Sendable`, `String`, `GlobalStyleEditorContent`, `BibleBookInfo`, `LibraryPlaylist`, `LyricRepository`, `YouTubePlaybackController`, `PresentationVideoControls`, `AppViewModel.swift`, `BiblePresentationSheet`, `.showPresentation`, `BibleVersionIndex`, `MainView`, `BibleVersionRepository`, `SimplePlaySyncDisplayState`, `CenterPanelView`, `SlideTransitionTextContainer`, `LyricsLibraryPanelView`, `SimplePlayConnectionInfoSheet`, `PresentationBackgroundLayer`, `PresentationFontWeight`, `GlobalStyleEditorView`, `SettingsSheet`, `.showPresentation`, `VideoPlaybackMode`, `CodingKeys`, `LyricTheme`, `MediaAssetKind`, `BibleChapterIndex`, `BibleSlideGridView`, `MediaAsset`, `PresentationPreviewView`, `PresentationBackgroundPreference`?**
  _High betweenness centrality (0.199) - this node is a cross-community bridge._
- **Are the 19 inferred relationships involving `AppViewModel` (e.g. with `.body` and `LvoqShowApp`) actually correct?**
  _`AppViewModel` has 19 INFERRED edges - model-reasoned connections that need verification._
- **What connects `poster`, `marquee`, `overlap` to the rest of the system?**
  _643 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `ThemeMiniPreview` be split into smaller, more focused modules?**
  _Cohesion score 0.14285714285714285 - nodes in this community are weakly interconnected._
- **Why does `SwiftUI` connect `SwiftUI` to `LyricSlideLivePreview`, `AdaptivePresentationText`, `TextStyleArtDirectionControls`, `ThemeMiniPreview`, `LvoqShowApp`, `TextFrameEditorCanvas`, `LyricEditorView`, `Foundation`, `TypewriterRevealText`, `SlideWorkspaceMediaTile`, `AppViewModel.swift`, `ExplicitLinePresentationText`, `GlassMorphAnimation.swift`, `TextStyleSlidePreviewNavigator`, `ThemeSavePromptSheet`, `GlassCircleIcon`, `YouTubeEmbedBackgroundView.swift`, `MetalTextEffectRepresentable`, `GlassPanel.swift`, `LyricEditorSlideRail`, `LibrarySearchHighlight`, `BibleThemeQuickPicker`, `ClearerAnchorView`, `RichTextSlide`, `TextAnimationStylePreset`, `AppViewModel.swift`, `BiblePresentationSheet`, `LyricEditorHeaderBar`, `ProTextSegmentView`, `MainView`, `BlurredBackgroundLayer`, `MediaLibraryLayout`, `CGSize`, `SimplePlaySyncDisplayState`, `CenterPanelView`, `SlideStyleControlsView`, `SlideTransitionTextContainer`, `BackgroundFitToolbar`, `LyricsLibraryPanelView`, `MediaSectionKind`, `DefaultBackgroundMeshStyle`, `.linearGradient`, `GlassIconButton`, `PresentationBackgroundLayer`, `GlobalStyleEditorView`, `SettingsSheet`, `PlaylistEditorSheet`, `MacWindowConfigurator`, `TransitionSpeedControl`, `DisplayInfoSheet`, `BibleSlideGridView`, `content`, `PresentationFontFamily`, `SlideWorkspaceItem`, `MediaAsset`, `SlideAttachedMediaCueView`, `StickyPreviewEditorLayout`, `SlideWorkspaceMissingMediaTile`, `LyricLanguage`?**
  _High betweenness centrality (0.118) - this node is a cross-community bridge._
- **Are the 33 inferred relationships involving `LyricSlide` (e.g. with `.rebuildAttachedMediaAssetIDs()` and `.refreshAttachedMediaAssetIDs()`) actually correct?**
  _`LyricSlide` has 33 INFERRED edges - model-reasoned connections that need verification._
- **Should `TextFrameEditorCanvas` be split into smaller, more focused modules?**
  _Cohesion score 0.12903225806451613 - nodes in this community are weakly interconnected._