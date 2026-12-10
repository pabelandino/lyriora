# Graph Report - LvoqShow  (2026-12-10)

## Corpus Check
- 178 files · ~91,096 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 11 file(s) not represented in the graph (top: (none) 2, .xcstrings 2, .pro 2)

## Summary
- 3433 nodes · 8247 edges · 190 communities (131 shown, 59 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 680 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `868420d6`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- L10n
- .resolveAssetID
- SlideGridView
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
- PresentationBackgroundPreference
- PlaylistEditorSheet
- MediaThumbnailView
- TextAnimationTarget
- TextFrameGeometry
- ExplicitLinePresentationText
- .scaleToFit
- TextAnimationAssignment
- Equatable
- String
- Handle
- Identifiable
- Sendable
- LoopingVideoBackgroundRepresentable
- LibraryMorphSearchHeader
- AppViewModel.swift
- GlobalStyleEditorContent
- AppTour
- TextEffectUniforms
- LibraryPlaylist
- GlassPanel.swift
- ExternalPresentationContainerViewController
- LyricRepository
- .normalize
- YouTubePlaybackController
- View
- ClearerAnchorView
- LyricEditor
- TextAnimationStylePreset
- PresentationTextHorizontalAlignment
- GlassCircleIcon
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
- TypewriterRevealText
- BibleVersionRepository
- .init
- .measureSingleLine
- TextStyle
- CenterPanelView
- Source
- BibleSearchEngine
- BibleVersionDisplayFormatter
- .makeSlides
- SlideAnimationProfile
- SlideTransitionTextContainer
- BackgroundFitToolbar
- LyricsLibraryPanelView
- MediaSectionKind
- DefaultBackgroundPreset
- SlideTextStyle
- MetalTextEffectParameters
- ThemeRepository
- .range
- LocalFileImageBackground
- GlassIconButton
- SlideTypographyDirection
- LyricTheme
- LyricPlaySyncMessageKind
- ArtDirection
- SlideDetailEditorView
- SettingsSheet
- CodingKeys
- CodingKeys
- ParsedSlideText
- PlaylistEditorSheet
- PlayerLayerView
- MetalTextEffectRepresentable
- GlobalStyleEditorView
- ThemePrompt
- PresentationFontWeight
- MediaAssetKind
- BiblePresentationSlide
- ExternalDisplayInfo
- WorkspaceMediaBundle
- SlideTextFrame
- BibleSlideGridView
- LyricImportParser
- ProbeView
- DefaultBackgroundMeshStyle
- PresentationFontFamily
- ViewModifier
- ConfigurableDefaultGradientView
- PresentationPreviewView
- AppBranding
- ProPresenterPresentationParser
- AppLocale
- VideoAssetMetadataLoader
- content
- PresentationAnimationQuality
- DefaultBackgroundPreset.swift
- AppTourStore
- .videoID
- Equatable
- CLAUDE.md
- .claude/CLAUDE.md
- LyricSlideLivePreview
- AdaptivePresentationText
- MetalTextEffectRenderer
- .resolved
- DisplayInfoSheet
- BibleSearchIndex
- ZipError
- TransitionSpeedControl
- Foundation
- GlassToolbarIconSize
- VideoPlaybackMode
- .encode
- Settings
- .inflateDeflate
- .readImportPayload
- TextStyleArtDirectionControls
- TextFrameGeometryTests
- LyricImportError
- .playbackTime
- ThemeSavePromptSheet
- PlaylistImagePreview
- LvoqShowApp
- Kind
- .shadowColor
- LyricEditorSlideRail
- CodingKeys
- PresentationVideoControls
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
- `.body` --calls--> `ThemeMiniPreview`  [INFERRED]
  LvoqShow/Views/Bible/BibleTransitionStyleSection.swift → LvoqShow/Views/Components/ThemePreviewCard.swift
- `.marksCustomStyle` --references--> `LyricSlide`  [INFERRED]
  LvoqShow/Views/Components/LyricEditorSlideRail.swift → LvoqShow/Models/LyricSlide.swift
- `.refreshID` --references--> `LyricSlide`  [INFERRED]
  LvoqShow/Views/Components/LyricEditorSlideRail.swift → LvoqShow/Models/LyricSlide.swift
- `.headerRow` --references--> `LyricSlide`  [INFERRED]
  LvoqShow/Views/Components/LyricSlideLivePreview.swift → LvoqShow/Models/LyricSlide.swift

## Import Cycles
- None detected.

## Communities (190 total, 59 thin omitted)

### Community 0 - "L10n"
Cohesion: 0.21
Nodes (10): L10n, App, .displayName, Common, .cancel, .ok, .save, Main (+2 more)

### Community 2 - "SlideGridView"
Cohesion: 0.11
Nodes (11): SlideGridView, .thumbnailWidth, .workspaceHasTimelineContent, SlideThumbnailView, .body, .textInset, .thumbnailScale, SlideWorkspaceItem (+3 more)

### Community 3 - "Entry"
Cohesion: 0.24
Nodes (12): LocalImageCache, BoxedEntry, CacheKey, Entry, .body, .body, .body, Image (+4 more)

### Community 4 - "TextFrameEditorCanvas"
Cohesion: 0.14
Nodes (10): TextFrameEditorCanvas, .body, .editGesture, .guideColor, Interaction, move, resize, .screenScale (+2 more)

### Community 5 - "LyricEditorView"
Cohesion: 0.05
Nodes (33): LyricEditorNavigationOption, .id, lyrics, .systemImage, .title, typography, LyricEditorLifecycleModifier, .importErrorPresented (+25 more)

### Community 7 - "LyricSlide"
Cohesion: 0.12
Nodes (10): .slides, slow, upbeat, LyricSlide, .selectedLyricSlides, .selectedSlide, KineticTypographyDirectorTests, .aliveLyric (+2 more)

### Community 8 - "AppViewModel"
Cohesion: 0.04
Nodes (31): AppViewModel, .airSignature, .bibleSlides, .canRestoreImportedSlideBackground, .canRestoreSlideBackgroundCue, .hasControllableVideoBackgroundSelected, .hasCustomBackgroundSelected, .hasVideoBackgroundSelected (+23 more)

### Community 10 - "Treatment"
Cohesion: 0.05
Nodes (37): LyricMotionMood, .displayName, TypographyComposition, contrast, flow, marquee, overlap, poster (+29 more)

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
Cohesion: 0.10
Nodes (18): .slideGridHeader, SimplePlayConnectionIndicator, .body, .shouldAnimateGlow, SimplePlayConnectionInfoSheet, .body, .manualModeBinding, .state (+10 more)

### Community 15 - "LocalFileImageBackground"
Cohesion: 0.24
Nodes (5): LocalImageDecoder, Tier, .maxPixelSize, presentation, thumbnail

### Community 16 - "AppTourStep"
Cohesion: 0.05
Nodes (33): AppTourAnchorID, bible, clear, display, effects, lyrics, media, preview (+25 more)

### Community 17 - "TextAnimationEditorSection"
Cohesion: 0.12
Nodes (14): TextAnimationEditorSection, .activeEffectKind, .activeTransitionKind, .animationStatusSummary, .body, .effectAssignmentControls, .previewWordCount, .proEffectSection (+6 more)

### Community 19 - "SwiftUI"
Cohesion: 0.18
Nodes (7): AppKit, AVFoundation, AVKit, GlassMorphAnimation, WorkspaceCompactLayoutKey, SwiftUI, UIKit

### Community 20 - "PresentationBackgroundPreference"
Cohesion: 0.33
Nodes (4): PresentationBackgroundPreference, followSlideCue, manual, none

### Community 21 - "PlaylistEditorSheet"
Cohesion: 0.08
Nodes (16): PlaylistEditorSheet, .allItemIDs, .availableItems, .availableSearchPlaceholder, .body, .resolvedPlaylist, .showsMediaPreview, PlaylistMediaPreview (+8 more)

### Community 22 - "MediaThumbnailView"
Cohesion: 0.05
Nodes (38): MediaLibraryExpandedOverlay, ClipboardLinkReader, .string, ImageLibrarySection, .body, .isPlaylistFiltered, LocalFileThumbnailImage, LocalFileVideoThumbnail (+30 more)

### Community 24 - "TextAnimationTarget"
Cohesion: 0.10
Nodes (18): CodingKeys, assignments, effectAssignments, effectFallback, effectIntensity, effectSpeed, fallbackAnimation, transitionAssignments (+10 more)

### Community 25 - "TextFrameGeometry"
Cohesion: 0.23
Nodes (7): TextFrameGeometry, Guide, .id, Metrics, .boxRect, ResizeDraft, SnapCandidate

### Community 26 - "ExplicitLinePresentationText"
Cohesion: 0.13
Nodes (14): .body, .body, EditorAdaptivePresentationText, .lines, EditorPreviewSizing, exact, scaledApproximation, EnvironmentValues (+6 more)

### Community 27 - ".scaleToFit"
Cohesion: 0.14
Nodes (9): PresentationLayout, .presentationLayoutCanvasSize, .body, .canvasAspectRatio, .canvasSize, StickyPreviewEditorLayout, .body, .previewSection (+1 more)

### Community 28 - "TextAnimationAssignment"
Cohesion: 0.20
Nodes (7): .preferredEffectSelectionTarget, .preferredTransitionSelectionTarget, SlideTransitionState, .showsPersistentEffects, SlideTransitionTiming, TextAnimationAssignment, .appliesToGroup

### Community 29 - "Equatable"
Cohesion: 0.23
Nodes (7): AppSettings, PresentationTextSettings, BiblePresentationSettings, DefaultBackgroundSettings, Orientation, horizontal, vertical

### Community 30 - "String"
Cohesion: 0.14
Nodes (9): PendingLyricMediaLinks, ProPresenterImportOptions, ProPresenterImportProgress, Phase, lyrics, media, ProPresenterPlaylistImporter, LoadedPresentation (+1 more)

### Community 31 - "Handle"
Cohesion: 0.12
Nodes (16): Handle, .accessibilityName, bottom, bottomLeading, bottomTrailing, .id, leading, .resizeMode (+8 more)

### Community 32 - "Identifiable"
Cohesion: 0.08
Nodes (21): AppLocale, english, .id, .languageCode, .localizedName, portuguese, spanish, AppLocaleCatalog (+13 more)

### Community 33 - "Sendable"
Cohesion: 0.13
Nodes (16): LinkSectionCommand, LyricAirSnapshot, LyricPlaySync, LyricPlaySyncMediaKind, image, video, LyricPlaySyncMessage, LyricSlideCatalog (+8 more)

### Community 34 - "LoopingVideoBackgroundRepresentable"
Cohesion: 0.10
Nodes (8): VideoSeekRequest, VideoProgressReporter, LoopingVideoBackground, .body, LoopingVideoBackgroundRepresentable, Coordinator, LoopingVideoPlayerView, VideoPlayerConfigurator

### Community 35 - "LibraryMorphSearchHeader"
Cohesion: 0.12
Nodes (15): Layout, LibraryMorphSearchHeader, .body, .controlSize, .isSearchActive, .resolvedHorizontalPadding, .resolvedTitleIconSize, .searchSlot (+7 more)

### Community 36 - "AppViewModel.swift"
Cohesion: 0.12
Nodes (9): MacFileImportPanel, PickedImageFile, .transferRepresentation, PickedVideoFile, .transferRepresentation, VideoControlsReveal, Photos, PhotosUI (+1 more)

### Community 37 - "GlobalStyleEditorContent"
Cohesion: 0.09
Nodes (18): GlobalStyleEditorContent, .animationProfileBinding, .body, .currentSlide, .displayedAnimationProfile, .displayedTypographyDirection, .editsSharedStyle, .lyricDefaultAnimationBinding (+10 more)

### Community 38 - "AppTour"
Cohesion: 0.12
Nodes (31): AppTour, .bibleBody, .bibleHighlight, .bibleTitle, .clearBody, .clearHighlight, .clearTitle, .displayBody (+23 more)

### Community 39 - "TextEffectUniforms"
Cohesion: 0.13
Nodes (10): lyricTextFragment(), lyricTextVertex(), TextEffectUniforms, chromaticStrength, glitchStrength, glowStrength, scanlineStrength, time (+2 more)

### Community 41 - "LibraryPlaylist"
Cohesion: 0.06
Nodes (23): LibraryPlaylist, LibraryPlaylistKind, image, lyric, .systemImage, .title, video, PlaylistRepository (+15 more)

### Community 44 - "LyricRepository"
Cohesion: 0.11
Nodes (5): LyricRepository, .storageDirectoryURL, LyricRepositoryProtocol, SettingsRepository, SettingsRepositoryProtocol

### Community 45 - ".normalize"
Cohesion: 0.10
Nodes (8): LibrarySearch, LyricDocument, .searchableText, LibrarySearchHighlight, LyricGradient, HighlightedSearchSnippetText, .body, .body

### Community 46 - "YouTubePlaybackController"
Cohesion: 0.08
Nodes (17): YouTubeMetadataLoader, OEmbedResponse, YouTubePlaybackController, YouTubeEmbedBackgroundView, .body, .playbackRequest, YouTubeEmbedLoader, YouTubeEmbedPlaybackRequest (+9 more)

### Community 47 - "View"
Cohesion: 0.16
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

### Community 51 - "PresentationTextHorizontalAlignment"
Cohesion: 0.10
Nodes (16): Alignment, PresentationTextHorizontalAlignment, center, .id, .label, leading, .swiftUI, .textAlignment (+8 more)

### Community 52 - "GlassCircleIcon"
Cohesion: 0.29
Nodes (6): GlassCircleIcon, .collapsedSearchButton, .body, MediaLibraryGridToggle, .body, .body

### Community 53 - "BibleXMLDocumentPicker"
Cohesion: 0.13
Nodes (6): BibleImportPresentation, BibleImportRootModifier, BibleXMLDocumentPicker, Coordinator, UIViewController, View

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

### Community 60 - "String"
Cohesion: 0.18
Nodes (6): ProPresenterZipEntry, ProPresenterZipReader, CentralDirectoryRecord, EndOfCentralDirectory, Zip64EndOfCentralDirectory, Zip64ExtraField

### Community 61 - "ThemeMiniPreview"
Cohesion: 0.16
Nodes (13): ThemeGalleryView, .body, ThemeMiniPreview, ThemePickerCard, .body, ThemePickerMenu, .body, .themePickerLabel (+5 more)

### Community 62 - "BlurredBackgroundLayer"
Cohesion: 0.17
Nodes (7): .body, .body, BlurredBackgroundLayer, BlurredBackgroundModifier, View, PresentationBackgroundView, .body

### Community 63 - "IOSLyricSourceSelectionScroller"
Cohesion: 0.14
Nodes (7): IOSLyricSourceSelectionScroller, Coordinator, .lyricSourcePane, LyricSourceSelectionScroller, .body, MacLyricSourceSelectionScroller, Coordinator

### Community 64 - "TypewriterRevealText"
Cohesion: 0.21
Nodes (7): TypewriterRevealText, .body, .cursorVisible, .visibleCharacterCount, TypewriterTransitionModifier, .animatableData, View

### Community 65 - "BibleVersionRepository"
Cohesion: 0.13
Nodes (8): BibleVersionManifest, BibleVersionRepository, .importableContentTypes, BibleVersionRepositoryProtocol, String, .nilIfEmpty, .prettyDisplayName, .selectedBibleVersion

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
Cohesion: 0.40
Nodes (3): BibleVersionDisplayFormatter, String, .nilIfEmpty

### Community 74 - "SlideAnimationProfile"
Cohesion: 0.11
Nodes (11): SlideAnimationProfile, .hasAnimations, .hasPersistentEffects, .hasProPersistentEffects, .hasTransition, .transitionsOnly, BibleThemeQuickPicker, .body (+3 more)

### Community 75 - "SlideTransitionTextContainer"
Cohesion: 0.06
Nodes (21): LyricPlaySyncServer, State, failed, ready, starting, stopped, LyricPlaySyncTransportError, emptyResponse (+13 more)

### Community 76 - "BackgroundFitToolbar"
Cohesion: 0.10
Nodes (21): BackgroundContentMode, auto, fill, fit, .id, .label, landscape, portrait (+13 more)

### Community 77 - "LyricsLibraryPanelView"
Cohesion: 0.14
Nodes (9): Layout, .trailingControlInset, LyricCardView, .footerShape, .overflowActions, LyricsLibraryPanelView, .deleteAlertBinding, .isPlaylistFiltered (+1 more)

### Community 78 - "MediaSectionKind"
Cohesion: 0.31
Nodes (5): MediaSectionFramesKey, .defaultValue, MediaSectionKind, images, videos

### Community 79 - "DefaultBackgroundPreset"
Cohesion: 0.17
Nodes (9): DefaultBackgroundPreset, daylightWaves, .id, .isAdaptive, .label, meshWaves, morningHaze, twilightWaves (+1 more)

### Community 80 - "SlideTextStyle"
Cohesion: 0.18
Nodes (4): SlideTextStyle, .fontSize, CodableColor, .color

### Community 81 - "MetalTextEffectParameters"
Cohesion: 0.19
Nodes (5): MetalTextEffectParameters, .isActive, TextEffectUniformsMetal, MetalTextEffectSupport, Metal

### Community 85 - "GlassIconButton"
Cohesion: 0.20
Nodes (6): .body, GlassIconButton, .body, .foregroundColor, Action, GlassToolbarIconStyle

### Community 86 - "SlideTypographyDirection"
Cohesion: 0.57
Nodes (3): LineTypographyTreatment, SlideTypographyDirection, WordTypographyPose

### Community 87 - "LyricTheme"
Cohesion: 0.22
Nodes (4): LyricTheme, .recentBibleThemes, .selectedTheme, .previewText

### Community 88 - "LyricPlaySyncMessageKind"
Cohesion: 0.14
Nodes (14): LyricPlaySyncMessageKind, airFrame, catalogRequest, catalogResponse, error, linkSection, linkSectionAck, mediaCatalogRequest (+6 more)

### Community 89 - "ArtDirection"
Cohesion: 0.20
Nodes (12): ArtDirection, .cancel, .customStyleNote, .generateHelp, .inspectEmpty, .inspectHelp, .joyful, .moodMessage (+4 more)

### Community 90 - "SlideDetailEditorView"
Cohesion: 0.16
Nodes (6): SlideDetailEditorView, .activeStyle, .animationProfileBinding, .body, .previewAnimationProfile, .resolvedStyleForWordSizing

### Community 91 - "SettingsSheet"
Cohesion: 0.28
Nodes (4): SettingsSheet, .appTourSection, .languagePickerSelection, .lyricsLibrarySection

### Community 93 - "CodingKeys"
Cohesion: 0.14
Nodes (14): CodingKeys, animationProfile, backgroundMediaAssetID, id, importedBackgroundMediaAssetID, order, proPresenterLabel, simplePlaySectionID (+6 more)

### Community 94 - "CodingKeys"
Cohesion: 0.09
Nodes (21): CodingKeys, centerX, centerY, isCustomPlacement, widthRatio, CodingKeys, defaultAnimationProfile, defaultStyle (+13 more)

### Community 95 - "ParsedSlideText"
Cohesion: 0.11
Nodes (8): ParsedSlideText, .isEmpty, .totalWordCount, SlideTextTokenizer, TextAnimationSelectionResolver, .wordCount, .parsedSampleText, .scopeTargets

### Community 96 - "PlaylistEditorSheet"
Cohesion: 0.09
Nodes (22): .body, PlaylistGlassColumn, .body, PlaylistGlassEmptyState, .body, PlaylistGlassNameField, .body, PlaylistGlassRowButton (+14 more)

### Community 98 - "PlayerLayerView"
Cohesion: 0.13
Nodes (7): AVPlayerLayerRepresentable, PlayerLayerView, .layerClass, .playerLayer, AVPlayerLayerView, .body, AVPlayerViewRepresentable

### Community 100 - "GlobalStyleEditorView"
Cohesion: 0.21
Nodes (4): KeyboardDismissal, GlobalStyleEditorView, .body, .hasStyleChanges

### Community 101 - "ThemePrompt"
Cohesion: 0.35
Nodes (10): ThemePrompt, .defaultName, .dontSave, .exitMessage, .lyricMessage, .name, .namePlaceholder, .save (+2 more)

### Community 102 - "PresentationFontWeight"
Cohesion: 0.17
Nodes (10): PresentationFontWeight, bold, .id, .label, medium, regular, semibold, .nsWeight (+2 more)

### Community 103 - "MediaAssetKind"
Cohesion: 0.10
Nodes (12): .index, MediaAsset, .listLabel, MediaAssetKind, image, video, MediaIndexEntry, MediaRepository (+4 more)

### Community 104 - "BiblePresentationSlide"
Cohesion: 0.20
Nodes (9): BiblePresentationSlide, BibleReadingSession, .canGoPreviousInStrip, .previewSlide, BibleSearchHintKind, reference, textMatch, BibleVerseLocation (+1 more)

### Community 106 - "WorkspaceMediaBundle"
Cohesion: 0.29
Nodes (3): WorkspaceMediaBundle, .isEmpty, .totalCount

### Community 107 - "SlideTextFrame"
Cohesion: 0.21
Nodes (5): SlideTextFrame, .body, .body, SlideTextBlockPosition, .body

### Community 108 - "BibleSlideGridView"
Cohesion: 0.13
Nodes (10): BibleSlideGridView, .canGoNext, .header, .slideCounterLabel, .thumbnailWidth, BibleSlideThumbnailView, .borderColor, .borderWidth (+2 more)

### Community 109 - "LyricImportParser"
Cohesion: 0.14
Nodes (7): LyricStyleProfile, LyricImportParser, ParsedSections, LyricImportResult, LyricSectionParseResult, MarkdownLyricParser, LvoqShowTests

### Community 111 - "DefaultBackgroundMeshStyle"
Cohesion: 0.20
Nodes (7): DefaultBackgroundMeshStyle, .colors, daylightWaves, morningHaze, twilightWaves, violetDusk, .wavePoints

### Community 112 - "PresentationFontFamily"
Cohesion: 0.07
Nodes (27): PresentationFontFamily, americanTypewriter, arial, avenirNext, baskerville, courierNew, didot, futura (+19 more)

### Community 114 - "ConfigurableDefaultGradientView"
Cohesion: 0.24
Nodes (9): ConfigurableDefaultGradientView, .body, .scheme, .backgroundContent, DefaultBackgroundPresetPreview, .body, DefaultBackgroundPreviewCard, .body (+1 more)

### Community 115 - "PresentationPreviewView"
Cohesion: 0.11
Nodes (12): PresentationState, PresentationContentView, .textConfiguration, PresentationPreviewView, .isVideoBackground, .previewMetadataBar, .previewStage, .showsSlidePlaceholder (+4 more)

### Community 117 - "ProPresenterPresentationParser"
Cohesion: 0.16
Nodes (6): ProPresenterParsedPresentation, .hasImportableContent, ProPresenterPresentationCue, .displayName, ProPresenterPresentationParser, ProPresenterPresentationParserTests

### Community 118 - "AppLocale"
Cohesion: 0.21
Nodes (5): AppLocaleEnvironmentModifier, AppLocalization, .environmentLocale, .resolvedLocale, View

### Community 120 - "content"
Cohesion: 0.29
Nodes (5): content, MetalTextEffectContainer, .body, .body, MetalKit

### Community 121 - "PresentationAnimationQuality"
Cohesion: 0.22
Nodes (7): PresentationAnimationQuality, .effectFrameInterval, live, preview, ProTextRenderQuality, live, preview

### Community 122 - "DefaultBackgroundPreset.swift"
Cohesion: 0.31
Nodes (5): DefaultBackgroundMeshView, .body, .style, DefaultBackgroundPhoto, .body

### Community 124 - ".videoID"
Cohesion: 0.16
Nodes (5): CharacterSet, MediaDisplayName, YouTubeLinkParser, .embedOrigin, .body

### Community 125 - "Equatable"
Cohesion: 0.17
Nodes (10): BibleBookIndex, BibleChapterIndex, .verseCount, BibleVerseIndex, BibleXMLParser, BibleXMLParserError, .errorDescription, invalidFormat (+2 more)

### Community 128 - "LyricSlideLivePreview"
Cohesion: 0.09
Nodes (16): LyricPreviewBackgroundStyle, borderOnly, settingsDefault, LyricSlideLivePreview, .body, .compactCanvasPreview, .compactHeight, .cornerRadius (+8 more)

### Community 129 - "AdaptivePresentationText"
Cohesion: 0.14
Nodes (6): BiblePresentationFooterView, .body, ExternalPresentationView, .body, AdaptivePresentationText, .lines

### Community 131 - ".resolved"
Cohesion: 0.25
Nodes (5): ResolvedBackgroundContentMode, fill, fit, .resolvedMode, .resolvedContentMode

### Community 132 - "DisplayInfoSheet"
Cohesion: 0.29
Nodes (3): DisplayInfoSheet, .body, .statusDescription

### Community 133 - "BibleSearchIndex"
Cohesion: 0.25
Nodes (4): BibleSearchHint, BibleSearchIndex, BibleSearchIndexEntry, .hintsSection

### Community 134 - "ZipError"
Cohesion: 0.17
Nodes (11): ImportError, emptyPlaylist, .errorDescription, missingIndex, ZipError, entryTooLarge, .errorDescription, invalidArchive (+3 more)

### Community 135 - "TransitionSpeedControl"
Cohesion: 0.20
Nodes (4): .defaultTransitionControls, TransitionSpeedControl, .body, .durationLabel

### Community 139 - "Foundation"
Cohesion: 0.10
Nodes (8): CoreGraphics, Foundation, ImageIO, LvoqShow, TextFrameGeometry.ResizeDraft, .boxRect, Observation, Testing

### Community 140 - "GlassToolbarIconSize"
Cohesion: 0.13
Nodes (13): .body, GlassCapsuleToolbar, .body, GlassPanel, .body, .panelShape, GlassToolbarIconSize, .frameSize (+5 more)

### Community 151 - "VideoPlaybackMode"
Cohesion: 0.17
Nodes (9): VideoPlaybackMode, loop, .loopsVideo, playOnce, .toggled, PresentationActionsToolbar, .body, .clearActionsCapsule (+1 more)

### Community 154 - "Settings"
Cohesion: 0.33
Nodes (5): Settings, .languageFooter, .languageSection, .languageSystem, .languageSection

### Community 157 - "TextStyleArtDirectionControls"
Cohesion: 0.33
Nodes (3): .artDirectionOverlay, TextStyleArtDirectionControls, .body

### Community 159 - "LyricImportError"
Cohesion: 0.40
Nodes (5): LyricImportError, empty, .errorDescription, notText, unsupportedContent

### Community 161 - "ThemeSavePromptSheet"
Cohesion: 0.22
Nodes (4): ThemeSavePromptSheet, .header, .themeNameField, .trimmedThemeName

### Community 162 - "PlaylistImagePreview"
Cohesion: 0.40
Nodes (5): PlaylistImagePreview, .body, .body, PlaylistVideoPreview, .body

### Community 167 - "Kind"
Cohesion: 0.33
Nodes (6): Kind, blank, lowerThirdLabel, lyrics, mediaFile, other

### Community 169 - ".shadowColor"
Cohesion: 0.29
Nodes (5): .body, GlassControlChrome, .expandedSearchField, .body, .body

### Community 171 - "LyricEditorSlideRail"
Cohesion: 0.13
Nodes (11): tagStyles, LyricEditorSlideRail, .body, .emptyState, .header, .marksCustomStyle, .refreshID, .rows (+3 more)

### Community 174 - "CodingKeys"
Cohesion: 0.10
Nodes (21): CodingKeys, fontDesign, fontFamily, fontWeight, horizontalAlignment, horizontalPaddingRatio, isAdaptiveScalingEnabled, lineSpacing (+13 more)

### Community 175 - "PresentationVideoControls"
Cohesion: 0.24
Nodes (7): .body, PresentationVideoControls, .activeDuration, .body, .displayedCurrentTime, .sliderBinding, .usesYouTubePlayback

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
Nodes (23): LyricSectionSource, LyricLanguage, .displayName, english, .id, spanish, unknown, LyricSlideTag (+15 more)

### Community 189 - "MainView"
Cohesion: 0.15
Nodes (10): ContentView, .body, MainView, .adaptiveWorkspace, .iPadPortraitWorkspace, .iPhoneLandscapeWorkspace, .iPhonePortraitPrompt, .landscapeWorkspace (+2 more)

### Community 191 - "MediaLibraryLayout"
Cohesion: 0.19
Nodes (5): MediaLibraryLayout, .expandedGridColumns, .overlayPopTransition, .overlayScrimTransition, .expandedThumbSize

### Community 192 - "PresentationTextConfiguration"
Cohesion: 0.15
Nodes (5): PresentationTextConfiguration, .contentAlignment, SlideTextStyle, .emptyLinePlaceholder, .resolvedConfiguration

### Community 197 - "SlideStyleControlsView"
Cohesion: 0.13
Nodes (9): WordFontSizeOverride, WordFontSizeResolver, SlideStyleControlsView, .fontSizeBinding, .horizontalMarginBinding, .layoutControls, .shadowControls, .verticalMarginBinding (+1 more)

### Community 215 - "DefaultBackgroundSettings"
Cohesion: 0.11
Nodes (13): PresentationBackground, .isYouTube, AppBackgroundAnimation, .transition, AppBackgroundView, .layerIdentity, .shellBackground, PresentationBackgroundLayer (+5 more)

### Community 238 - "WorkspaceCompactLayout.swift"
Cohesion: 0.33
Nodes (5): EnvironmentValues, .workspaceCompactLayout, WorkspaceDevice, .isPad, .isPhone

## Knowledge Gaps
- **668 isolated node(s):** `meshWaves`, `twilightWaves`, `daylightWaves`, `violetDusk`, `morningHaze` (+663 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1058 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **59 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AppViewModel` connect `AppViewModel` to `.resolveAssetID`, `AdaptivePresentationText`, `SlideGridView`, `BibleSearchIndex`, `LyricEditorView`, `LyricSlide`, `Treatment`, `SimplePlaySyncDisplayState`, `VideoPlaybackController`, `PresentationBackgroundPreference`, `PlaylistEditorSheet`, `MediaThumbnailView`, `.refreshDisplayInfo`, `VideoPlaybackMode`, `.scaleToFit`, `String`, `Identifiable`, `Sendable`, `AppViewModel.swift`, `GlobalStyleEditorContent`, `LvoqShowApp`, `LibraryPlaylist`, `LyricRepository`, `YouTubePlaybackController`, `PresentationVideoControls`, `BibleXMLDocumentPicker`, `BiblePresentationSheet`, `.showPresentation`, `BibleVersionIndex`, `LyricSlideTag`, `MainView`, `BibleVersionRepository`, `CenterPanelView`, `BibleSearchEngine`, `SlideTransitionTextContainer`, `LyricsLibraryPanelView`, `ThemeRepository`, `GlassIconButton`, `DefaultBackgroundSettings`, `LyricTheme`, `SettingsSheet`, `GlobalStyleEditorView`, `MediaAssetKind`, `BiblePresentationSlide`, `BibleSlideGridView`, `LyricImportParser`, `PresentationPreviewView`, `AppTourStore`, `.videoID`?**
  _High betweenness centrality (0.211) - this node is a cross-community bridge._
- **Are the 19 inferred relationships involving `AppViewModel` (e.g. with `.body` and `LvoqShowApp`) actually correct?**
  _`AppViewModel` has 19 INFERRED edges - model-reasoned connections that need verification._
- **What connects `meshWaves`, `twilightWaves`, `daylightWaves` to the rest of the system?**
  _668 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `SlideGridView` be split into smaller, more focused modules?**
  _Cohesion score 0.11462450592885376 - nodes in this community are weakly interconnected._
- **Why does `SwiftUI` connect `SwiftUI` to `LyricSlideLivePreview`, `AdaptivePresentationText`, `SlideGridView`, `DisplayInfoSheet`, `LyricEditorView`, `TransitionSpeedControl`, `Treatment`, `Foundation`, `SequentialWordTransitionModifier`, `GlassToolbarIconSize`, `SimplePlaySyncDisplayState`, `SlideWorkspaceMediaTile`, `AppTourStep`, `TextAnimationEditorSection`, `PlaylistEditorSheet`, `MediaThumbnailView`, `ExplicitLinePresentationText`, `.scaleToFit`, `TextStyleArtDirectionControls`, `ThemeSavePromptSheet`, `LoopingVideoBackgroundRepresentable`, `LibraryMorphSearchHeader`, `AppViewModel.swift`, `LvoqShowApp`, `LibraryPlaylist`, `ExternalPresentationContainerViewController`, `LyricEditorSlideRail`, `.normalize`, `YouTubePlaybackController`, `ClearerAnchorView`, `TextAnimationStylePreset`, `PresentationTextHorizontalAlignment`, `GlassCircleIcon`, `BibleXMLDocumentPicker`, `BiblePresentationSheet`, `LyricEditorHeaderBar`, `ProTextSegmentView`, `MainView`, `BlurredBackgroundLayer`, `ThemeMiniPreview`, `PresentationTextConfiguration`, `TypewriterRevealText`, `.init`, `IOSLyricSourceSelectionScroller`, `CenterPanelView`, `SlideStyleControlsView`, `SlideAnimationProfile`, `SlideTransitionTextContainer`, `BackgroundFitToolbar`, `LyricsLibraryPanelView`, `MediaSectionKind`, `SlideTextStyle`, `MetalTextEffectParameters`, `DefaultBackgroundSettings`, `SlideDetailEditorView`, `PlaylistEditorSheet`, `MacWindowConfigurator`, `GlobalStyleEditorView`, `SlideWorkspaceMissingMediaTile`, `SlideTextFrame`, `BibleSlideGridView`, `PresentationFontFamily`, `ViewModifier`, `ConfigurableDefaultGradientView`, `PresentationPreviewView`, `SlideAttachedMediaCueView`, `AppLocale`, `content`, `DefaultBackgroundPreset.swift`?**
  _High betweenness centrality (0.085) - this node is a cross-community bridge._
- **Are the 33 inferred relationships involving `LyricSlide` (e.g. with `.rebuildAttachedMediaAssetIDs()` and `.refreshAttachedMediaAssetIDs()`) actually correct?**
  _`LyricSlide` has 33 INFERRED edges - model-reasoned connections that need verification._
- **Should `TextFrameEditorCanvas` be split into smaller, more focused modules?**
  _Cohesion score 0.135632183908046 - nodes in this community are weakly interconnected._