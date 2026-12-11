# Graph Report - LvoqShow  (2026-12-10)

## Corpus Check
- 178 files · ~91,428 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 11 file(s) not represented in the graph (top: (none) 2, .xcstrings 2, .pro 2)

## Summary
- 3428 nodes · 8277 edges · 179 communities (146 shown, 33 thin omitted)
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
- PresentationBackgroundPreference
- String
- Handle
- PresentationFontDesign
- Sendable
- LoopingVideoBackgroundRepresentable
- LibraryMorphSearchHeader
- ProbeView
- GlobalStyleEditorContent
- TypewriterRevealText
- TextEffectUniforms
- .configure
- LibraryPlaylist
- TextStyleSlidePreviewNavigator
- ExternalPresentationContainerViewController
- AppSettings
- .normalize
- YouTubePlaybackController
- View
- LyricMotionMood
- LyricEditor
- TextAnimationStylePreset
- PresentationTextHorizontalAlignment
- PresentationFontWeight
- SlideAnimationProfile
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
- GlassCircleIcon
- BibleVersionRepository
- .init
- .measureSingleLine
- TextStyle
- LyricsLibraryPanelView
- Source
- BibleSearchEngine
- BibleVersionDisplayFormatter
- MetalTextEffectRenderer
- BibleThemeQuickPicker
- SlideTransitionTextContainer
- .init
- LyricsLibraryPanelView
- .resolve
- DefaultBackgroundSettings
- BibleXMLDocumentPicker
- MetalTextEffectRepresentable
- CodingKeys
- .range
- ClearerAnchorView
- AppViewModel.swift
- SlideTypographyDirection
- LyricTheme
- LyricPlaySyncMessageKind
- ArtDirection
- SlideDetailEditorView
- AppLocalization
- PresentationTextHorizontalAlignment
- TextAnimationTarget
- Recipe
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
- LyricStyleProfile
- WorkspaceMediaBundle
- CodingKeys
- BibleSlideGridView
- LyricImportParser
- AppLocale
- PresentationAnimationQuality
- PresentationFontFamily
- ViewModifier
- .linearGradient
- PresentationPreviewView
- ProPresenterPresentationParser
- .saveSettings
- VideoAssetMetadataLoader
- PlaylistModalActionBar
- Image
- CodingKeys
- SettingsSheet
- .videoID
- Equatable
- CLAUDE.md
- .claude/CLAUDE.md
- LyricSlideLivePreview
- PresentationBackgroundView
- View
- BackgroundContentMode
- DisplayInfoSheet
- PlaylistGlassRowButton
- ZipError
- TransitionSpeedControl
- Settings
- TextFrameGeometryTests
- Foundation
- content
- GlassMorphAnimation.swift
- content
- SlideTextFrame
- CodingKey
- CodingKeys
- .showPresentation
- MetalTextEffectRenderer.swift
- UIViewController
- AppBranding
- LvoqShowApp
- GlassIconButton
- MainView.swift
- ContentView
- Coordinator
- .inflateDeflate
- TextStyleArtDirectionControls
- PresentationVideoControls
- ThemeSavePromptSheet
- PlaylistMediaPreview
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
- `.selectedBibleVersion` --references--> `BibleVersionManifest`  [INFERRED]
  LvoqShow/ViewModels/AppViewModel.swift → LvoqShow/Models/BibleVersion.swift
- `.body` --calls--> `content`  [INFERRED]
  LvoqShow/Views/Components/GlassPanel.swift → LvoqShow/Models/LyricDocument.swift
- `.body` --calls--> `content`  [INFERRED]
  LvoqShow/Views/Components/GlassPanel.swift → LvoqShow/Models/LyricDocument.swift
- `.body` --calls--> `content`  [INFERRED]
  LvoqShow/Views/Components/StickyPreviewEditorLayout.swift → LvoqShow/Models/LyricDocument.swift
- `.body` --calls--> `content`  [INFERRED]
  LvoqShow/Views/Modals/PlaylistGlassModal.swift → LvoqShow/Models/LyricDocument.swift

## Import Cycles
- None detected.

## Communities (179 total, 33 thin omitted)

### Community 0 - "L10n"
Cohesion: 0.21
Nodes (10): L10n, App, .displayName, Common, .cancel, .ok, .save, Main (+2 more)

### Community 1 - ".resolveAssetID"
Cohesion: 0.24
Nodes (3): ProPresenterMediaLinking, .slideGridHeader, .workspaceHasTimelineContent

### Community 2 - "MediaSectionKind"
Cohesion: 0.24
Nodes (6): MediaLibraryExpandedOverlay, MediaSectionFramesKey, .defaultValue, MediaSectionKind, images, videos

### Community 3 - "Entry"
Cohesion: 0.30
Nodes (6): LocalImageCache, BoxedEntry, CacheKey, Entry, .body, .body

### Community 4 - "TextFrameEditorCanvas"
Cohesion: 0.13
Nodes (10): TextFrameEditorCanvas, .body, .editGesture, .guideColor, Interaction, move, resize, .screenScale (+2 more)

### Community 5 - "LyricEditorView"
Cohesion: 0.05
Nodes (32): LyricEditorNavigationOption, .id, lyrics, .systemImage, .title, typography, LyricEditorLifecycleModifier, .importErrorPresented (+24 more)

### Community 7 - "LyricSlide"
Cohesion: 0.09
Nodes (8): slow, upbeat, LyricSlide, LyricSlideMetadataPreservation, KineticTypographyDirectorTests, .aliveLyric, .longLine, .verse

### Community 8 - "AppViewModel"
Cohesion: 0.05
Nodes (27): AppViewModel, .airSignature, .bibleSlides, .canRestoreImportedSlideBackground, .canRestoreSlideBackgroundCue, .hasControllableVideoBackgroundSelected, .hasCustomBackgroundSelected, .hasVideoBackgroundSelected (+19 more)

### Community 10 - "Treatment"
Cohesion: 0.15
Nodes (11): KineticTypographyDirector, PassStyle, .contrastHeroEntrance, .contrastQuietEntrance, .marqueeEntrance, .posterEntrance, .reversed, .rotationSign (+3 more)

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
Nodes (17): SimplePlayConnectionIndicator, .body, .shouldAnimateGlow, SimplePlayConnectionInfoSheet, .body, .manualModeBinding, .state, .statusFooter (+9 more)

### Community 15 - "LocalFileImageBackground"
Cohesion: 0.24
Nodes (5): LocalImageDecoder, Tier, .maxPixelSize, presentation, thumbnail

### Community 16 - "AppTourStep"
Cohesion: 0.05
Nodes (33): AppTourAnchorID, bible, clear, display, effects, lyrics, media, preview (+25 more)

### Community 17 - "TextAnimationEditorSection"
Cohesion: 0.14
Nodes (14): TextAnimationEditorSection, .activeEffectKind, .activeTransitionKind, .animationStatusSummary, .body, .effectAssignmentControls, .previewWordCount, .proEffectSection (+6 more)

### Community 19 - "SwiftUI"
Cohesion: 0.21
Nodes (5): AppKit, AVFoundation, AVKit, SwiftUI, UIKit

### Community 20 - "SlideGridView"
Cohesion: 0.12
Nodes (10): SlideGridView, .thumbnailWidth, SlideThumbnailView, .body, .textInset, .thumbnailScale, SlideWorkspaceItem, .id (+2 more)

### Community 21 - "PlaylistEditorSheet"
Cohesion: 0.16
Nodes (8): PlaylistEditorSheet, .allItemIDs, .availableItems, .availableSearchPlaceholder, .body, .filteredAvailableItems, .resolvedPlaylist, .showsMediaPreview

### Community 22 - "MediaThumbnailView"
Cohesion: 0.07
Nodes (35): ClipboardLinkReader, .string, ImageLibrarySection, .isPlaylistFiltered, LocalFileThumbnailImage, LocalFileVideoThumbnail, MediaImportContentTypes, .videosAndAudio (+27 more)

### Community 23 - "AppTour"
Cohesion: 0.12
Nodes (31): AppTour, .bibleBody, .bibleHighlight, .bibleTitle, .clearBody, .clearHighlight, .clearTitle, .displayBody (+23 more)

### Community 24 - "TextAnimationTarget"
Cohesion: 0.11
Nodes (16): AnimationApplyScope, allSlides, currentSlide, .id, .label, CodingKeys, effectAssignments, effectFallback (+8 more)

### Community 25 - "TextFrameGeometry"
Cohesion: 0.20
Nodes (9): TextFrameGeometry, Guide, .id, Metrics, .boxRect, ResizeDraft, SnapCandidate, .body (+1 more)

### Community 26 - "ExplicitLinePresentationText"
Cohesion: 0.12
Nodes (16): .body, .body, EditorAdaptivePresentationText, .displayText, .lines, EditorPreviewSizing, exact, scaledApproximation (+8 more)

### Community 27 - ".scaleToFit"
Cohesion: 0.14
Nodes (9): PresentationLayout, .presentationLayoutCanvasSize, .body, .canvasAspectRatio, .canvasSize, StickyPreviewEditorLayout, .body, .previewSection (+1 more)

### Community 28 - "TextAnimationAssignment"
Cohesion: 0.19
Nodes (8): .preferredEffectSelectionTarget, .preferredTransitionSelectionTarget, SlideTransitionState, .showsPersistentEffects, SlideTransitionTiming, TextAnimationAssignment, .appliesToGroup, .enterDuration

### Community 29 - "PresentationBackgroundPreference"
Cohesion: 0.33
Nodes (4): PresentationBackgroundPreference, followSlideCue, manual, none

### Community 30 - "String"
Cohesion: 0.15
Nodes (9): PendingLyricMediaLinks, ProPresenterImportOptions, ProPresenterImportProgress, Phase, lyrics, media, ProPresenterPlaylistImporter, LoadedPresentation (+1 more)

### Community 31 - "Handle"
Cohesion: 0.12
Nodes (16): Handle, .accessibilityName, bottom, bottomLeading, bottomTrailing, .id, leading, .resizeMode (+8 more)

### Community 32 - "PresentationFontDesign"
Cohesion: 0.18
Nodes (8): LyricEditorLaunch, PresentationFontDesign, `default`, .id, .label, monospaced, rounded, serif

### Community 33 - "Sendable"
Cohesion: 0.11
Nodes (18): LinkSectionCommand, LyricAirSnapshot, LyricPlaySync, LyricPlaySyncCodec, LyricPlaySyncMediaKind, image, video, LyricPlaySyncMessage (+10 more)

### Community 34 - "LoopingVideoBackgroundRepresentable"
Cohesion: 0.17
Nodes (5): VideoSeekRequest, LoopingVideoBackground, .body, LoopingVideoBackgroundRepresentable, LoopingVideoPlayerView

### Community 35 - "LibraryMorphSearchHeader"
Cohesion: 0.12
Nodes (13): Layout, LibraryMorphSearchHeader, .body, .controlSize, .isSearchActive, .resolvedHorizontalPadding, .resolvedTitleIconSize, .searchSlot (+5 more)

### Community 36 - "ProbeView"
Cohesion: 0.15
Nodes (6): IOSWindowAppearanceProbe, ProbeView, MacWindowAppearanceProbe, ProbeView, WindowAppearanceProbe, .body

### Community 37 - "GlobalStyleEditorContent"
Cohesion: 0.09
Nodes (18): GlobalStyleEditorContent, .animationProfileBinding, .body, .currentSlide, .displayedAnimationProfile, .displayedTypographyDirection, .editsSharedStyle, .lyricDefaultAnimationBinding (+10 more)

### Community 38 - "TypewriterRevealText"
Cohesion: 0.21
Nodes (7): TypewriterRevealText, .body, .cursorVisible, .visibleCharacterCount, TypewriterTransitionModifier, .animatableData, View

### Community 39 - "TextEffectUniforms"
Cohesion: 0.13
Nodes (10): lyricTextFragment(), lyricTextVertex(), TextEffectUniforms, chromaticStrength, glitchStrength, glowStrength, scanlineStrength, time (+2 more)

### Community 41 - "LibraryPlaylist"
Cohesion: 0.06
Nodes (28): LibraryPlaylist, LibraryPlaylistKind, image, lyric, .systemImage, .title, video, PlaylistRepository (+20 more)

### Community 42 - "TextStyleSlidePreviewNavigator"
Cohesion: 0.23
Nodes (4): TextStyleSlidePreviewNavigator, .body, .positionTitle, .wandPresented

### Community 44 - "AppSettings"
Cohesion: 0.20
Nodes (4): AppSettings, PresentationTextSettings, SettingsRepository, SettingsRepositoryProtocol

### Community 45 - ".normalize"
Cohesion: 0.15
Nodes (6): LibrarySearch, LyricDocument, .searchableText, LibrarySearchHighlight, HighlightedSearchSnippetText, .body

### Community 46 - "YouTubePlaybackController"
Cohesion: 0.08
Nodes (17): YouTubeMetadataLoader, OEmbedResponse, YouTubePlaybackController, YouTubeEmbedBackgroundView, .body, .playbackRequest, YouTubeEmbedLoader, YouTubeEmbedPlaybackRequest (+9 more)

### Community 47 - "View"
Cohesion: 0.19
Nodes (10): AnimatedPresentationText, .allowsEffectTimelineUpdates, .animatedBody, .kineticWords, .proRenderQuality, .shouldRenderAnimatedContent, .shouldRunEffectTimeline, .widthFill (+2 more)

### Community 48 - "LyricMotionMood"
Cohesion: 0.19
Nodes (4): LyricMotionMood, .displayName, SlideTextMarkup, .presentationState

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
Cohesion: 0.14
Nodes (7): SlideAnimationProfile, .hasAnimations, .hasPersistentEffects, .hasProPersistentEffects, .hasTransition, .transitionsOnly, .animationResetToolbar

### Community 54 - "LyricDocument"
Cohesion: 0.16
Nodes (6): LyricDocument, .attachedMediaCount, .hasAttachedMedia, .previewSnippet, .resolvedAttachedMediaAssetIDs, .slides

### Community 55 - "LyrioraUITests"
Cohesion: 0.15
Nodes (4): LyrioraUITests, LyrioraUITestsLaunchTests, .runsForEachTargetApplicationUIConfiguration, XCTest

### Community 56 - ".showPresentation"
Cohesion: 0.16
Nodes (3): ExternalDisplayManager, .displayMonitorInterval, .isExternalDisplayConnected

### Community 57 - "TextAnimationKind"
Cohesion: 0.04
Nodes (48): TextAnimationKind, assemble, .basicCases, blink, blinkSemiRotate, bounce, chromaticShift, .displayName (+40 more)

### Community 58 - "BibleVersionIndex"
Cohesion: 0.21
Nodes (8): BiblePresentationSlide, BibleReadingSession, .canGoPreviousInStrip, .previewSlide, BibleVersionIndex, BibleSlideBuilder, .body, .canGoNext

### Community 60 - "String"
Cohesion: 0.17
Nodes (6): ProPresenterZipEntry, ProPresenterZipReader, CentralDirectoryRecord, EndOfCentralDirectory, Zip64EndOfCentralDirectory, Zip64ExtraField

### Community 61 - "ThemeMiniPreview"
Cohesion: 0.14
Nodes (15): ThemeGalleryView, .body, ThemeMiniPreview, .body, ThemePickerCard, .body, ThemePickerMenu, .body (+7 more)

### Community 62 - "BlurredBackgroundLayer"
Cohesion: 0.33
Nodes (3): BlurredBackgroundLayer, BlurredBackgroundModifier, View

### Community 63 - "IOSLyricSourceSelectionScroller"
Cohesion: 0.14
Nodes (7): IOSLyricSourceSelectionScroller, Coordinator, .lyricSourcePane, LyricSourceSelectionScroller, .body, MacLyricSourceSelectionScroller, Coordinator

### Community 64 - "GlassCircleIcon"
Cohesion: 0.42
Nodes (8): GlassCircleIcon, .collapsedSearchButton, LibraryPanelMetrics, .body, .body, .body, .body, .body

### Community 65 - "BibleVersionRepository"
Cohesion: 0.09
Nodes (13): BibleVersionManifest, BibleVersionRepository, .importableContentTypes, BibleVersionRepositoryProtocol, String, .nilIfEmpty, BibleXMLParser, BibleXMLParserError (+5 more)

### Community 66 - ".init"
Cohesion: 0.17
Nodes (8): BoxFitSizePreferenceKey, ScaledToFitBoxModifier, .scaleAmount, ScaledToFitWidthModifier, .fittedSize, .scaleAmount, View, WidthFitSizePreferenceKey

### Community 68 - "TextStyle"
Cohesion: 0.32
Nodes (11): TextStyle, .alignBottom, .alignCenter, .alignLeft, .alignMiddle, .alignRight, .alignTop, .weightBold (+3 more)

### Community 69 - "LyricsLibraryPanelView"
Cohesion: 0.16
Nodes (12): CenterPanelView, .slideGridSection, WorkspaceDisplayToolbar, .displayButtonAccessibilityLabel, .iPadPortraitDetailWorkspace, .iPhoneLandscapeDetailWorkspace, .landscapeWorkspace, LyricsLibraryPanelView (+4 more)

### Community 70 - "Source"
Cohesion: 0.40
Nodes (5): Source, liveContainer, liveWindow, sceneCoordinateSpace, screenBounds

### Community 71 - "BibleSearchEngine"
Cohesion: 0.22
Nodes (3): BibleSearchEngine, BibleSearchIndex, BibleSearchIndexEntry

### Community 72 - "BibleVersionDisplayFormatter"
Cohesion: 0.35
Nodes (4): BibleVersionDisplayFormatter, .prettyDisplayName, String, .nilIfEmpty

### Community 74 - "BibleThemeQuickPicker"
Cohesion: 0.23
Nodes (5): .styleSection, BibleThemeQuickPicker, .body, BibleTransitionStyleSection, .body

### Community 75 - "SlideTransitionTextContainer"
Cohesion: 0.06
Nodes (20): LyricPlaySyncServer, State, failed, ready, starting, stopped, LyricPlaySyncTransportError, emptyResponse (+12 more)

### Community 76 - ".init"
Cohesion: 0.19
Nodes (3): LyricRepository, .storageDirectoryURL, LyricRepositoryProtocol

### Community 77 - "LyricsLibraryPanelView"
Cohesion: 0.18
Nodes (5): Layout, .trailingControlInset, LyricCardView, .footerShape, .overflowActions

### Community 78 - ".resolve"
Cohesion: 0.13
Nodes (5): PhotosPickerDisplayNameResolver, CharacterSet, MediaDisplayName, .selectedPhotoItems, .selectedVideoItems

### Community 79 - "DefaultBackgroundSettings"
Cohesion: 0.12
Nodes (14): .body, DefaultBackgroundMeshView, .body, DefaultBackgroundPhoto, .body, DefaultBackgroundPreset, daylightWaves, .id (+6 more)

### Community 80 - "BibleXMLDocumentPicker"
Cohesion: 0.15
Nodes (5): BibleImportPresentation, BibleImportRootModifier, BibleXMLDocumentPicker, Coordinator, View

### Community 81 - "MetalTextEffectRepresentable"
Cohesion: 0.16
Nodes (7): MetalTextEffectParameters, .isActive, TextEffectUniformsMetal, MetalTextEffectContainer, .body, MetalTextEffectRepresentable, ContainerView

### Community 82 - "CodingKeys"
Cohesion: 0.14
Nodes (14): CodingKeys, animationProfile, backgroundMediaAssetID, id, importedBackgroundMediaAssetID, order, proPresenterLabel, simplePlaySectionID (+6 more)

### Community 84 - "ClearerAnchorView"
Cohesion: 0.23
Nodes (3): NavigationSplitViewBackgroundClearer, ClearerAnchorView, View

### Community 85 - "AppViewModel.swift"
Cohesion: 0.12
Nodes (9): MacFileImportPanel, PickedImageFile, .transferRepresentation, PickedVideoFile, .transferRepresentation, VideoControlsReveal, Photos, PhotosUI (+1 more)

### Community 86 - "SlideTypographyDirection"
Cohesion: 0.25
Nodes (9): LineTypographyTreatment, SlideTypographyDirection, TypographyComposition, contrast, flow, marquee, overlap, poster (+1 more)

### Community 87 - "LyricTheme"
Cohesion: 0.12
Nodes (5): LyricTheme, ThemeRepository, ThemeRepositoryProtocol, .recentBibleThemes, .previewText

### Community 88 - "LyricPlaySyncMessageKind"
Cohesion: 0.13
Nodes (15): LyricPlaySyncMessageKind, airFrame, catalogRequest, catalogResponse, error, linkSection, linkSectionAck, mediaCatalogRequest (+7 more)

### Community 89 - "ArtDirection"
Cohesion: 0.20
Nodes (12): ArtDirection, .cancel, .customStyleNote, .generateHelp, .inspectEmpty, .inspectHelp, .joyful, .moodMessage (+4 more)

### Community 90 - "SlideDetailEditorView"
Cohesion: 0.16
Nodes (6): SlideDetailEditorView, .activeStyle, .animationProfileBinding, .body, .previewAnimationProfile, .resolvedStyleForWordSizing

### Community 91 - "AppLocalization"
Cohesion: 0.21
Nodes (5): AppLocaleEnvironmentModifier, AppLocalization, .environmentLocale, .resolvedLocale, View

### Community 92 - "PresentationTextHorizontalAlignment"
Cohesion: 0.17
Nodes (9): Alignment, PresentationTextHorizontalAlignment, center, .id, .label, leading, .swiftUI, .textAlignment (+1 more)

### Community 93 - "TextAnimationTarget"
Cohesion: 0.20
Nodes (7): assignments, TextAnimationTarget, all, .label, line, paragraph, word

### Community 94 - "Recipe"
Cohesion: 0.20
Nodes (9): Recipe, breath, chorus, contrast, marquee, overlap, poster, tilt (+1 more)

### Community 95 - "ParsedSlideText"
Cohesion: 0.11
Nodes (8): ParsedSlideText, .isEmpty, .totalWordCount, SlideTextTokenizer, TextAnimationSelectionResolver, .wordCount, .parsedSampleText, .scopeTargets

### Community 96 - "PlaylistGlassModal.swift"
Cohesion: 0.15
Nodes (13): PlaylistGlassColumn, .body, PlaylistGlassEmptyState, .body, PlaylistGlassNameField, .body, PlaylistGlassSectionLabel, .body (+5 more)

### Community 98 - "PlayerLayerView"
Cohesion: 0.16
Nodes (7): AVPlayerLayerRepresentable, PlayerLayerView, .layerClass, .playerLayer, AVPlayerLayerView, .body, AVPlayerViewRepresentable

### Community 99 - "DefaultBackgroundMeshStyle"
Cohesion: 0.20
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
Cohesion: 0.12
Nodes (11): .index, MediaAsset, .listLabel, MediaAssetKind, image, video, MediaIndexEntry, MediaRepository (+3 more)

### Community 104 - "PresentationBackgroundView"
Cohesion: 0.16
Nodes (10): ConfigurableDefaultGradientView, .scheme, DefaultBackgroundSettings, BiblePresentationFooterView, .body, .body, .body, PresentationBackgroundView (+2 more)

### Community 105 - "LyricStyleProfile"
Cohesion: 0.13
Nodes (6): LyricStyleProfile, LyricClipboardImporter, LyricImportResult, MarkdownLyricParser, .activeThemeName, LvoqShowTests

### Community 106 - "WorkspaceMediaBundle"
Cohesion: 0.29
Nodes (3): WorkspaceMediaBundle, .isEmpty, .totalCount

### Community 107 - "CodingKeys"
Cohesion: 0.33
Nodes (6): CodingKeys, assetID, hideLyrics, kind, projectID, sectionID

### Community 108 - "BibleSlideGridView"
Cohesion: 0.13
Nodes (10): BibleSlideGridView, .header, .slideCounterLabel, .thumbnailWidth, BibleSlideThumbnailView, .borderColor, .borderWidth, .textConfiguration (+2 more)

### Community 109 - "LyricImportParser"
Cohesion: 0.16
Nodes (8): LyricImportError, empty, .errorDescription, notText, unsupportedContent, LyricImportParser, ParsedSections, LyricSectionParseResult

### Community 110 - "AppLocale"
Cohesion: 0.25
Nodes (8): AppLocale, english, .id, .languageCode, .localizedName, portuguese, spanish, AppLocaleCatalog

### Community 111 - "PresentationAnimationQuality"
Cohesion: 0.22
Nodes (7): PresentationAnimationQuality, .effectFrameInterval, live, preview, ProTextRenderQuality, live, preview

### Community 112 - "PresentationFontFamily"
Cohesion: 0.07
Nodes (27): PresentationFontFamily, americanTypewriter, arial, avenirNext, baskerville, courierNew, didot, futura (+19 more)

### Community 115 - "PresentationPreviewView"
Cohesion: 0.12
Nodes (11): PresentationState, PresentationContentView, .textConfiguration, PresentationPreviewView, .isVideoBackground, .previewMetadataBar, .previewStage, .showsSlidePlaceholder (+3 more)

### Community 117 - "ProPresenterPresentationParser"
Cohesion: 0.15
Nodes (6): ProPresenterParsedPresentation, .hasImportableContent, ProPresenterPresentationCue, .displayName, ProPresenterPresentationParser, ProPresenterPresentationParserTests

### Community 118 - ".saveSettings"
Cohesion: 0.32
Nodes (4): .bibleAnimationBinding, .bibleStyleBinding, .slideZoomControl, .body

### Community 119 - "VideoAssetMetadataLoader"
Cohesion: 0.21
Nodes (3): VideoAssetMetadataLoader, Metadata, VideoDurationFormatter

### Community 120 - "PlaylistModalActionBar"
Cohesion: 0.25
Nodes (6): .body, PlaylistGlassSearchField, .body, PlaylistModalActionBar, .body, View

### Community 121 - "Image"
Cohesion: 0.33
Nodes (6): LocalFileImageBackground, .body, .body, Image, .body, .body

### Community 122 - "CodingKeys"
Cohesion: 0.29
Nodes (7): CodingKeys, linkedSectionID, order, preview, slideID, tag, text

### Community 123 - "SettingsSheet"
Cohesion: 0.12
Nodes (9): AppTourStore, .hasCompleted, DefaultBackgroundPreviewCard, .body, SettingsSheet, .appTourSection, .defaultBackgroundSection, .languagePickerSelection (+1 more)

### Community 124 - ".videoID"
Cohesion: 0.28
Nodes (3): YouTubeLinkParser, .embedOrigin, .body

### Community 125 - "Equatable"
Cohesion: 0.11
Nodes (16): BibleBookIndex, BibleChapterIndex, .verseCount, BiblePresentationSettings, BibleSearchHint, BibleSearchHintKind, reference, textMatch (+8 more)

### Community 128 - "LyricSlideLivePreview"
Cohesion: 0.10
Nodes (16): LyricPreviewBackgroundStyle, borderOnly, settingsDefault, LyricSlideLivePreview, .body, .compactCanvasPreview, .compactHeight, .cornerRadius (+8 more)

### Community 131 - "BackgroundContentMode"
Cohesion: 0.09
Nodes (23): BackgroundContentMode, auto, fill, fit, .id, .label, landscape, portrait (+15 more)

### Community 132 - "DisplayInfoSheet"
Cohesion: 0.14
Nodes (5): ExternalDisplayInfo, .resolutionDescription, DisplayInfoSheet, .body, .statusDescription

### Community 133 - "PlaylistGlassRowButton"
Cohesion: 0.29
Nodes (4): PlaylistGlassRowButton, .body, PlaylistModalHeader, .body

### Community 134 - "ZipError"
Cohesion: 0.17
Nodes (11): ImportError, emptyPlaylist, .errorDescription, missingIndex, ZipError, entryTooLarge, .errorDescription, invalidArchive (+3 more)

### Community 135 - "TransitionSpeedControl"
Cohesion: 0.20
Nodes (4): .defaultTransitionControls, TransitionSpeedControl, .body, .durationLabel

### Community 137 - "Settings"
Cohesion: 0.33
Nodes (5): Settings, .languageFooter, .languageSection, .languageSystem, .languageSection

### Community 139 - "Foundation"
Cohesion: 0.09
Nodes (11): CoreGraphics, Foundation, ImageIO, LvoqShow, ResolvedBackgroundContentMode, fill, fit, TextFrameGeometry.ResizeDraft (+3 more)

### Community 140 - "content"
Cohesion: 0.14
Nodes (11): .body, GlassPanel, .body, .panelShape, GlassToolbarIconSize, .frameSize, .iconFont, prominent (+3 more)

### Community 142 - "content"
Cohesion: 0.33
Nodes (4): content, .body, SlideTextBlockPosition, .body

### Community 144 - "CodingKey"
Cohesion: 0.40
Nodes (4): CodingKeys, defaultAnimationProfile, defaultStyle, name

### Community 145 - "CodingKeys"
Cohesion: 0.40
Nodes (5): CodingKeys, centerX, centerY, isCustomPlacement, widthRatio

### Community 146 - ".showPresentation"
Cohesion: 0.17
Nodes (4): ExternalPresentationWindow, .canBecomeKey, .canBecomeMain, ExternalPresentationView

### Community 147 - "MetalTextEffectRenderer.swift"
Cohesion: 0.40
Nodes (3): MetalTextEffectSupport, Metal, MetalKit

### Community 151 - "GlassIconButton"
Cohesion: 0.17
Nodes (8): .body, GlassCapsuleToolbar, .body, GlassIconButton, .body, .foregroundColor, Action, GlassToolbarIconStyle

### Community 157 - "TextStyleArtDirectionControls"
Cohesion: 0.33
Nodes (3): .artDirectionOverlay, TextStyleArtDirectionControls, .body

### Community 160 - "PresentationVideoControls"
Cohesion: 0.28
Nodes (6): .body, PresentationVideoControls, .activeDuration, .displayedCurrentTime, .sliderBinding, .usesYouTubePlayback

### Community 161 - "ThemeSavePromptSheet"
Cohesion: 0.20
Nodes (3): ThemeSavePromptSheet, .header, .trimmedThemeName

### Community 162 - "PlaylistMediaPreview"
Cohesion: 0.39
Nodes (5): PlaylistImagePreview, PlaylistMediaPreview, .body, PlaylistVideoPreview, .body

### Community 167 - "Kind"
Cohesion: 0.33
Nodes (6): Kind, blank, lowerThirdLabel, lyrics, mediaFile, other

### Community 169 - ".shadowColor"
Cohesion: 0.29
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
Cohesion: 0.12
Nodes (11): BibleBookCatalog, BibleBookInfo, .id, BiblePresentationSheet, .availableVerseCount, .body, .filteredBooks, .manualPassageCard (+3 more)

### Community 183 - "LyricEditorHeaderBar"
Cohesion: 0.20
Nodes (10): LyricEditorChrome, LyricEditorHeaderBar, .body, LyricEditorHeaderButton, LyricEditorNavRow, .body, MacLyricEditorHeaderChrome, .body (+2 more)

### Community 187 - "LyricSlideTag"
Cohesion: 0.08
Nodes (23): LyricSectionSource, LyricLanguage, .displayName, english, .id, spanish, unknown, LyricSlideTag (+15 more)

### Community 189 - "MainView"
Cohesion: 0.27
Nodes (5): MainView, .adaptiveWorkspace, .iPadPortraitWorkspace, .iPhoneLandscapeWorkspace, .iPhonePortraitPrompt

### Community 191 - "MediaLibraryLayout"
Cohesion: 0.14
Nodes (7): MediaLibraryGridToggle, MediaLibraryLayout, .expandedGridColumns, .overlayPopTransition, .overlayScrimTransition, .body, .expandedThumbSize

### Community 192 - "PresentationTextConfiguration"
Cohesion: 0.16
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
- **669 isolated node(s):** `.displayName`, `english`, `spanish`, `portuguese`, `.id` (+664 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1045 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **33 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AppViewModel` connect `AppViewModel` to `.resolveAssetID`, `LyricEditorView`, `LyricSlide`, `SimplePlaySyncDisplayState`, `.showPresentation`, `VideoPlaybackController`, `SlideGridView`, `PlaylistEditorSheet`, `LvoqShowApp`, `MediaThumbnailView`, `GlassIconButton`, `ContentView`, `.scaleToFit`, `PresentationBackgroundPreference`, `PresentationFontDesign`, `Sendable`, `PresentationVideoControls`, `GlobalStyleEditorContent`, `LibraryPlaylist`, `AppSettings`, `YouTubePlaybackController`, `LyricMotionMood`, `BiblePresentationSheet`, `.showPresentation`, `BibleVersionIndex`, `LyricSlideTag`, `MainView`, `BibleVersionRepository`, `LyricsLibraryPanelView`, `BibleSearchEngine`, `BibleThemeQuickPicker`, `SlideTransitionTextContainer`, `.init`, `.resolve`, `BibleXMLDocumentPicker`, `MetalTextEffectRepresentable`, `AppViewModel.swift`, `DefaultBackgroundSettings`, `LyricTheme`, `GlobalStyleEditorView`, `VideoPlaybackMode`, `MediaAssetKind`, `LyricStyleProfile`, `BibleSlideGridView`, `PresentationPreviewView`, `.saveSettings`, `SettingsSheet`, `.videoID`, `Equatable`?**
  _High betweenness centrality (0.178) - this node is a cross-community bridge._
- **Are the 19 inferred relationships involving `AppViewModel` (e.g. with `.body` and `LvoqShowApp`) actually correct?**
  _`AppViewModel` has 19 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.displayName`, `english`, `spanish` to the rest of the system?**
  _669 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `TextFrameEditorCanvas` be split into smaller, more focused modules?**
  _Cohesion score 0.12903225806451613 - nodes in this community are weakly interconnected._
- **Why does `LyricSlide` connect `LyricSlide` to `LyricSlideLivePreview`, `LyricEditorView`, `AppViewModel`, `Treatment`, `Foundation`, `SlideGridView`, `TextAnimationTarget`, `String`, `PresentationFontDesign`, `Sendable`, `GlobalStyleEditorContent`, `TextStyleSlidePreviewNavigator`, `LyricEditorSlideRail`, `LyricMotionMood`, `SlideAnimationProfile`, `LyricDocument`, `LyricSlideTag`, `.makeSlides`, `SlideStyleControlsView`, `CodingKeys`, `.range`, `SlideTypographyDirection`, `SlideDetailEditorView`, `MediaAssetKind`, `LyricStyleProfile`, `LyricImportParser`, `Equatable`?**
  _High betweenness centrality (0.086) - this node is a cross-community bridge._
- **Are the 33 inferred relationships involving `LyricSlide` (e.g. with `.rebuildAttachedMediaAssetIDs()` and `.refreshAttachedMediaAssetIDs()`) actually correct?**
  _`LyricSlide` has 33 INFERRED edges - model-reasoned connections that need verification._
- **Should `LyricEditorView` be split into smaller, more focused modules?**
  _Cohesion score 0.0523532522474881 - nodes in this community are weakly interconnected._