# Graph Report - LvoqShow  (2026-12-10)

## Corpus Check
- 170 files · ~86,509 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 11 file(s) not represented in the graph (top: (none) 2, .xcstrings 2, .pro 2)

## Summary
- 3235 nodes · 7814 edges · 174 communities (124 shown, 50 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 667 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `44ebeafa`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- L10n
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
- LyricSectionSource
- LocalFileImageBackground
- TextAnimationAssignment
- LyricsLibraryPanelView
- VideoPlaybackController
- SwiftUI
- BackgroundContentMode
- GlassIconButton
- DefaultBackgroundSettings
- .showPresentation
- TextAnimationTarget
- TextFrameGeometry
- ExplicitLinePresentationText
- .scaleToFit
- .configure
- Identifiable
- TextStyleSlidePreviewNavigator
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
- ThemeSavePromptSheet
- ExternalPresentationContainerViewController
- AppSettings
- WorkspaceMediaBundle
- ProPresenterZipInflater.swift
- View
- MetalTextEffectRenderer
- YouTubePlaybackController
- TextAnimationStylePreset
- ClearerAnchorView
- .parse
- BibleXMLDocumentPicker
- TransitionSpeedControl
- LyrioraUITests
- Equatable
- TextAnimationKind
- AppLocalization
- ProTextSegmentView
- ProPresenterZipReader
- .fileURL
- SequentialWordTransitionModifier
- CGSize
- BibleVersionRepository
- ExternalDisplayInfo
- .measureSingleLine
- TextStyle
- .configure
- Source
- .readImportPayload
- BibleVersionDisplayFormatter
- .resolve
- SlideAnimationProfile
- SlideTransitionTextContainer
- PresentationVideoControls
- PresentationState
- GlassMorphAnimation.swift
- PresentationAnimationQuality
- .showPresentation
- PresentationBackgroundPreference
- SlideTextFrame
- StickyPreviewEditorLayout
- TextFrameGeometry.ResizeDraft
- CenterPanelView
- ViewModifier
- SlideTypographyDirection
- ArtDirection
- PlaylistMediaPreview
- LibrarySearchHighlight
- ParsedSlideText
- PlaylistGlassModal.swift
- Kind
- PlayerLayerView
- MediaAssetKind
- AppViewModel.swift
- BibleSlideGridView
- LyricImportParser
- PresentationFontFamily
- TextAnimationEditorSection
- MediaThumbnailView
- PresentationPreviewView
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
- CodingKey
- AppBranding
- TextStyleArtDirectionControls
- LyricImportError
- SlideGridView
- .linearGradient
- Orientation
- GlobalStyleEditorView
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
- PresentationBackgroundView
- MacWindowConfigurator
- .saveSettings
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
- `.slidesRefreshID` --references--> `LyricSlide`  [INFERRED]
  LvoqShow/Views/Components/LyricEditorSlideHorizontalListView.swift → LvoqShow/Models/LyricSlide.swift
- `.headerRow` --references--> `LyricSlide`  [INFERRED]
  LvoqShow/Views/Components/LyricSlideLivePreview.swift → LvoqShow/Models/LyricSlide.swift
- `.availableVerseCount` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Bible/BiblePresentationSheet.swift → LvoqShow/ViewModels/AppViewModel.swift
- `.activeTheme` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Modals/LyricEditorView.swift → LvoqShow/ViewModels/AppViewModel.swift
- `.allItemIDs` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Modals/PlaylistSheets.swift → LvoqShow/ViewModels/AppViewModel.swift

## Import Cycles
- None detected.

## Communities (174 total, 50 thin omitted)

### Community 0 - "L10n"
Cohesion: 0.13
Nodes (12): L10n, App, .displayName, Main, .rotateIPhoneBody, .rotateIPhoneTitle, Settings, .languageFooter (+4 more)

### Community 1 - ".resolveAssetID"
Cohesion: 0.17
Nodes (7): CodingKeys, assetID, hideLyrics, kind, projectID, sectionID, ProPresenterMediaLinking

### Community 2 - "LyricTheme"
Cohesion: 0.06
Nodes (25): LyricTheme, ThemeRepository, ThemeRepositoryProtocol, .recentBibleThemes, .styleSection, BibleThemeQuickPicker, .body, BibleTransitionStyleSection (+17 more)

### Community 3 - "Entry"
Cohesion: 0.17
Nodes (12): LocalImageCache, BoxedEntry, CacheKey, Entry, .body, .body, .body, Image (+4 more)

### Community 4 - "TextFrameEditorCanvas"
Cohesion: 0.11
Nodes (10): TextFrameEditorCanvas, .body, .editGesture, .guideColor, Interaction, move, resize, .screenScale (+2 more)

### Community 5 - "LyricEditorView"
Cohesion: 0.05
Nodes (38): KeyboardDismissal, LyricEditorNavigationOption, .id, lyrics, .systemImage, .title, typography, EditorCard (+30 more)

### Community 7 - "LyricSlide"
Cohesion: 0.10
Nodes (9): slow, upbeat, LyricSlide, LyricSlideMetadataPreservation, .presentationState, KineticTypographyDirectorTests, .aliveLyric, .longLine (+1 more)

### Community 8 - "AppViewModel"
Cohesion: 0.04
Nodes (26): AppViewModel, .airSignature, .bibleSlides, .canRestoreImportedSlideBackground, .canRestoreSlideBackgroundCue, .hasControllableVideoBackgroundSelected, .hasCustomBackgroundSelected, .hasVideoBackgroundSelected (+18 more)

### Community 10 - "Treatment"
Cohesion: 0.06
Nodes (36): LyricMotionMood, .displayName, TypographyComposition, contrast, flow, marquee, overlap, poster (+28 more)

### Community 11 - "SlideWorkspaceMediaTile"
Cohesion: 0.21
Nodes (7): SlideWorkspaceMediaThumbnailImage, SlideWorkspaceMediaTile, .body, .kindIcon, .kindLabel, .mediaPreview, SlideWorkspaceMediaVideoThumbnail

### Community 12 - "ZipError"
Cohesion: 0.17
Nodes (11): ImportError, emptyPlaylist, .errorDescription, missingIndex, ZipError, entryTooLarge, .errorDescription, invalidArchive (+3 more)

### Community 13 - "TestError"
Cohesion: 0.18
Nodes (10): MediaRepositoryError, invalidYouTubeLink, MetadataError, cancelled, thumbnailFailed, TestError, failedToCreateContext, failedToCreateDestination (+2 more)

### Community 15 - "LocalFileImageBackground"
Cohesion: 0.12
Nodes (8): LocalImageDecoder, Tier, .maxPixelSize, presentation, thumbnail, LocalFileImageBackground, .body, LocalImageDecoderTests

### Community 16 - "TextAnimationAssignment"
Cohesion: 0.19
Nodes (6): SlideTransitionState, .showsPersistentEffects, SlideTransitionTiming, TextAnimationAssignment, .appliesToGroup, .enterDuration

### Community 17 - "LyricsLibraryPanelView"
Cohesion: 0.13
Nodes (10): Layout, .trailingControlInset, LyricCardView, .footerShape, .overflowActions, LyricsLibraryPanelView, .deleteAlertBinding, .filteredLyrics (+2 more)

### Community 19 - "SwiftUI"
Cohesion: 0.19
Nodes (5): AppKit, AVFoundation, AVKit, SwiftUI, UIKit

### Community 20 - "BackgroundContentMode"
Cohesion: 0.18
Nodes (11): BackgroundContentMode, auto, fill, fit, .id, .label, landscape, portrait (+3 more)

### Community 21 - "GlassIconButton"
Cohesion: 0.08
Nodes (15): VideoPlaybackMode, loop, .loopsVideo, playOnce, .toggled, .presentationToolbar, GlassIconButton, .body (+7 more)

### Community 22 - "DefaultBackgroundSettings"
Cohesion: 0.18
Nodes (5): AppSettings, PresentationTextSettings, SettingsRepository, SettingsRepositoryProtocol, DefaultBackgroundSettings

### Community 23 - ".showPresentation"
Cohesion: 0.16
Nodes (3): ExternalDisplayManager, .displayMonitorInterval, .isExternalDisplayConnected

### Community 24 - "TextAnimationTarget"
Cohesion: 0.10
Nodes (18): CodingKeys, assignments, effectAssignments, effectFallback, effectIntensity, effectSpeed, fallbackAnimation, transitionAssignments (+10 more)

### Community 25 - "TextFrameGeometry"
Cohesion: 0.19
Nodes (8): TextFrameGeometry, Guide, .id, Metrics, .boxRect, ResizeDraft, SnapCandidate, TextFrameGeometryTests

### Community 26 - "ExplicitLinePresentationText"
Cohesion: 0.13
Nodes (14): .body, EditorAdaptivePresentationText, .body, .displayText, EditorPreviewSizing, exact, scaledApproximation, EnvironmentValues (+6 more)

### Community 27 - ".scaleToFit"
Cohesion: 0.22
Nodes (6): PresentationLayout, .presentationLayoutCanvasSize, .body, .canvasAspectRatio, .canvasSize, .previewSection

### Community 28 - ".configure"
Cohesion: 0.14
Nodes (6): VideoSeekRequest, LoopingVideoBackground, .body, LoopingVideoBackgroundRepresentable, Coordinator, LoopingVideoPlayerView

### Community 29 - "Identifiable"
Cohesion: 0.06
Nodes (29): AppLocale, english, .id, .languageCode, .localizedName, portuguese, spanish, AppLocaleCatalog (+21 more)

### Community 30 - "TextStyleSlidePreviewNavigator"
Cohesion: 0.23
Nodes (4): TextStyleSlidePreviewNavigator, .body, .positionTitle, .wandPresented

### Community 31 - "PlaylistPickerSheet"
Cohesion: 0.14
Nodes (9): PlaylistPickerSheet, .createPlaylistCard, .filteredPlaylists, .importErrorBinding, .importSuccessBinding, .isSearching, .lyricsOnlyImportBinding, .proPresenterAllowedTypes (+1 more)

### Community 32 - "SlideTextStyle"
Cohesion: 0.12
Nodes (11): PresentationTextVerticalAlignment, bottom, center, .id, .label, .swiftUI, top, SlideTextStyle (+3 more)

### Community 33 - "Sendable"
Cohesion: 0.12
Nodes (17): LinkSectionCommand, LyricAirSnapshot, LyricPlaySync, LyricPlaySyncCodec, LyricPlaySyncMediaKind, image, video, LyricPlaySyncMessage (+9 more)

### Community 34 - "MediaSectionKind"
Cohesion: 0.31
Nodes (5): MediaSectionFramesKey, .defaultValue, MediaSectionKind, images, videos

### Community 35 - "GlassCircleIcon"
Cohesion: 0.11
Nodes (21): GlassCircleIcon, Layout, LibraryMorphSearchHeader, .body, .collapsedSearchButton, .controlSize, .isSearchActive, .resolvedHorizontalPadding (+13 more)

### Community 36 - "Handle"
Cohesion: 0.12
Nodes (16): Handle, .accessibilityName, bottom, bottomLeading, bottomTrailing, .id, leading, .resizeMode (+8 more)

### Community 37 - "TypewriterRevealText"
Cohesion: 0.21
Nodes (7): TypewriterRevealText, .body, .cursorVisible, .visibleCharacterCount, TypewriterTransitionModifier, .animatableData, View

### Community 38 - "Foundation"
Cohesion: 0.12
Nodes (8): CoreGraphics, Foundation, ImageIO, LvoqShow, ResolvedBackgroundContentMode, fill, fit, Testing

### Community 39 - "TextEffectUniforms"
Cohesion: 0.13
Nodes (10): lyricTextFragment(), lyricTextVertex(), TextEffectUniforms, chromaticStrength, glitchStrength, glowStrength, scanlineStrength, time (+2 more)

### Community 40 - "BibleBookInfo"
Cohesion: 0.32
Nodes (4): BibleBookCatalog, BibleBookInfo, .id, .manualReferencePreview

### Community 41 - "LibraryPlaylist"
Cohesion: 0.07
Nodes (17): LibraryPlaylist, LibraryPlaylistKind, image, lyric, .systemImage, .title, video, PlaylistRepository (+9 more)

### Community 42 - "ThemeSavePromptSheet"
Cohesion: 0.13
Nodes (9): .body, GlassControlChrome, .expandedSearchField, ThemeSavePromptSheet, .header, .themeNameField, .trimmedThemeName, .body (+1 more)

### Community 44 - "AppSettings"
Cohesion: 0.19
Nodes (3): LyricRepository, .storageDirectoryURL, LyricRepositoryProtocol

### Community 45 - "WorkspaceMediaBundle"
Cohesion: 0.29
Nodes (3): WorkspaceMediaBundle, .isEmpty, .totalCount

### Community 47 - "View"
Cohesion: 0.20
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

### Community 52 - ".parse"
Cohesion: 0.29
Nodes (5): BibleXMLParser, BibleXMLParserError, .errorDescription, invalidFormat, parseFailed

### Community 53 - "BibleXMLDocumentPicker"
Cohesion: 0.13
Nodes (6): BibleImportPresentation, BibleImportRootModifier, BibleXMLDocumentPicker, Coordinator, UIViewController, View

### Community 54 - "TransitionSpeedControl"
Cohesion: 0.20
Nodes (4): .defaultTransitionControls, TransitionSpeedControl, .body, .durationLabel

### Community 55 - "LyrioraUITests"
Cohesion: 0.15
Nodes (4): LyrioraUITests, LyrioraUITestsLaunchTests, .runsForEachTargetApplicationUIConfiguration, XCTest

### Community 56 - "Equatable"
Cohesion: 0.15
Nodes (12): BibleBookIndex, BibleChapterIndex, .verseCount, BiblePresentationSettings, BibleSearchHint, BibleSearchHintKind, reference, textMatch (+4 more)

### Community 57 - "TextAnimationKind"
Cohesion: 0.04
Nodes (48): TextAnimationKind, assemble, .basicCases, blink, blinkSemiRotate, bounce, chromaticShift, .displayName (+40 more)

### Community 58 - "AppLocalization"
Cohesion: 0.21
Nodes (5): AppLocaleEnvironmentModifier, AppLocalization, .environmentLocale, .resolvedLocale, View

### Community 60 - "ProPresenterZipReader"
Cohesion: 0.17
Nodes (6): ProPresenterZipEntry, ProPresenterZipReader, CentralDirectoryRecord, EndOfCentralDirectory, Zip64EndOfCentralDirectory, Zip64ExtraField

### Community 61 - ".fileURL"
Cohesion: 0.21
Nodes (5): .activePresentationBackground, PickedImageFile, .transferRepresentation, PickedVideoFile, .transferRepresentation

### Community 62 - "SequentialWordTransitionModifier"
Cohesion: 0.14
Nodes (10): AnimatedTextSegmentModifier, SequentialWordTransitionModifier, .animatableData, .layoutSegmentIndex, .layoutTotalWords, SlideTransitionModifier, .animatableData, TextAnimationEffects (+2 more)

### Community 64 - "CGSize"
Cohesion: 0.16
Nodes (8): BoxFitSizePreferenceKey, ScaledToFitBoxModifier, .scaleAmount, ScaledToFitWidthModifier, .fittedSize, .scaleAmount, View, WidthFitSizePreferenceKey

### Community 65 - "BibleVersionRepository"
Cohesion: 0.11
Nodes (10): BibleVersionManifest, BibleVersionRepository, .importableContentTypes, BibleVersionRepositoryProtocol, String, .nilIfEmpty, .selectedBibleVersion, .bibleAnimationBinding (+2 more)

### Community 66 - "ExternalDisplayInfo"
Cohesion: 0.14
Nodes (5): ExternalDisplayInfo, .resolutionDescription, DisplayInfoSheet, .body, .statusDescription

### Community 67 - ".measureSingleLine"
Cohesion: 0.27
Nodes (4): PresentationTextMeasurer, .lines, .body, .lines

### Community 68 - "TextStyle"
Cohesion: 0.32
Nodes (11): TextStyle, .alignBottom, .alignCenter, .alignLeft, .alignMiddle, .alignRight, .alignTop, .weightBold (+3 more)

### Community 70 - "Source"
Cohesion: 0.40
Nodes (5): Source, liveContainer, liveWindow, sceneCoordinateSpace, screenBounds

### Community 72 - "BibleVersionDisplayFormatter"
Cohesion: 0.35
Nodes (4): BibleVersionDisplayFormatter, .prettyDisplayName, String, .nilIfEmpty

### Community 74 - "SlideAnimationProfile"
Cohesion: 0.15
Nodes (9): SlideAnimationProfile, .hasAnimations, .hasPersistentEffects, .hasProPersistentEffects, .hasTransition, .preferredEffectSelectionTarget, .preferredTransitionSelectionTarget, .transitionsOnly (+1 more)

### Community 75 - "SlideTransitionTextContainer"
Cohesion: 0.06
Nodes (20): LyricPlaySyncServer, State, failed, ready, starting, stopped, LyricPlaySyncTransportError, emptyResponse (+12 more)

### Community 76 - "PresentationVideoControls"
Cohesion: 0.28
Nodes (6): .body, PresentationVideoControls, .activeDuration, .displayedCurrentTime, .sliderBinding, .usesYouTubePlayback

### Community 79 - "PresentationAnimationQuality"
Cohesion: 0.22
Nodes (7): PresentationAnimationQuality, .effectFrameInterval, live, preview, ProTextRenderQuality, live, preview

### Community 80 - ".showPresentation"
Cohesion: 0.17
Nodes (4): ExternalPresentationWindow, .canBecomeKey, .canBecomeMain, ExternalPresentationView

### Community 81 - "PresentationBackgroundPreference"
Cohesion: 0.33
Nodes (4): PresentationBackgroundPreference, followSlideCue, manual, none

### Community 82 - "SlideTextFrame"
Cohesion: 0.21
Nodes (6): SlideTextFrame, CodingKeys, centerX, centerY, isCustomPlacement, widthRatio

### Community 83 - "StickyPreviewEditorLayout"
Cohesion: 0.40
Nodes (3): StickyPreviewEditorLayout, .body, .stickyBackground

### Community 85 - "CenterPanelView"
Cohesion: 0.22
Nodes (7): CenterPanelView, .slideGridSection, WorkspaceDisplayToolbar, .body, .displayButtonAccessibilityLabel, .iPadPortraitDetailWorkspace, .iPhoneLandscapeDetailWorkspace

### Community 88 - "SlideTypographyDirection"
Cohesion: 0.57
Nodes (3): LineTypographyTreatment, SlideTypographyDirection, WordTypographyPose

### Community 89 - "ArtDirection"
Cohesion: 0.24
Nodes (12): ArtDirection, .cancel, .customStyleNote, .generateHelp, .inspectEmpty, .inspectHelp, .joyful, .moodMessage (+4 more)

### Community 92 - "PlaylistMediaPreview"
Cohesion: 0.33
Nodes (6): PlaylistImagePreview, .body, PlaylistMediaPreview, .body, PlaylistVideoPreview, .body

### Community 95 - "ParsedSlideText"
Cohesion: 0.13
Nodes (7): ParsedSlideText, .isEmpty, .totalWordCount, SlideTextTokenizer, TextAnimationSelectionResolver, .parsedSampleText, .scopeTargets

### Community 96 - "PlaylistGlassModal.swift"
Cohesion: 0.08
Nodes (26): content, .body, .body, .body, .body, PlaylistGlassColumn, .body, PlaylistGlassEmptyState (+18 more)

### Community 97 - "Kind"
Cohesion: 0.33
Nodes (6): Kind, blank, lowerThirdLabel, lyrics, mediaFile, other

### Community 98 - "PlayerLayerView"
Cohesion: 0.10
Nodes (10): AVPlayerLayerRepresentable, PlayerLayerView, .layerClass, .playerLayer, AVPlayerLayerView, .body, AVPlayerViewRepresentable, .resolvedMode (+2 more)

### Community 103 - "MediaAssetKind"
Cohesion: 0.11
Nodes (11): .index, MediaAsset, .listLabel, MediaAssetKind, image, video, MediaIndexEntry, MediaRepository (+3 more)

### Community 106 - "AppViewModel.swift"
Cohesion: 0.13
Nodes (6): MacFileImportPanel, VideoControlsReveal, Observation, Photos, PhotosUI, UniformTypeIdentifiers

### Community 108 - "BibleSlideGridView"
Cohesion: 0.14
Nodes (10): BibleSlideGridView, .canGoNext, .header, .slideCounterLabel, .thumbnailWidth, BibleSlideThumbnailView, .borderColor, .borderWidth (+2 more)

### Community 109 - "LyricImportParser"
Cohesion: 0.14
Nodes (7): LyricStyleProfile, LyricImportParser, ParsedSections, LyricImportResult, LyricSectionParseResult, MarkdownLyricParser, LvoqShowTests

### Community 112 - "PresentationFontFamily"
Cohesion: 0.05
Nodes (37): PresentationFontWeight, bold, .id, .label, medium, regular, semibold, PresentationFontFamily (+29 more)

### Community 113 - "TextAnimationEditorSection"
Cohesion: 0.12
Nodes (14): TextAnimationEditorSection, .activeEffectKind, .activeTransitionKind, .animationStatusSummary, .body, .effectAssignmentControls, .previewWordCount, .proEffectSection (+6 more)

### Community 114 - "MediaThumbnailView"
Cohesion: 0.06
Nodes (40): PlaylistFilterBar, MediaLibraryExpandedOverlay, MediaLibraryGridToggle, ClipboardLinkReader, .string, ImageLibrarySection, .body, .filteredAssets (+32 more)

### Community 115 - "PresentationPreviewView"
Cohesion: 0.17
Nodes (10): PresentationContentView, .textConfiguration, PresentationPreviewView, .isVideoBackground, .previewMetadataBar, .previewStage, .showsSlidePlaceholder, .showsVideoControls (+2 more)

### Community 117 - "ProPresenterPresentationParser"
Cohesion: 0.16
Nodes (6): ProPresenterParsedPresentation, .hasImportableContent, ProPresenterPresentationCue, .displayName, ProPresenterPresentationParser, ProPresenterPresentationParserTests

### Community 119 - "VideoAssetMetadataLoader"
Cohesion: 0.19
Nodes (4): VideoAssetMetadataLoader, Metadata, VideoDurationFormatter, .body

### Community 120 - "DefaultBackgroundMeshStyle"
Cohesion: 0.08
Nodes (20): .body, DefaultBackgroundMeshStyle, .colors, daylightWaves, morningHaze, twilightWaves, violetDusk, .wavePoints (+12 more)

### Community 121 - "PlaylistEditorSheet"
Cohesion: 0.19
Nodes (8): PlaylistEditorSheet, .allItemIDs, .availableItems, .availableSearchPlaceholder, .body, .filteredAvailableItems, .resolvedPlaylist, .showsMediaPreview

### Community 124 - "GlassToolbarIconSize"
Cohesion: 0.09
Nodes (16): .body, .body, GlassCapsuleToolbar, .body, GlassControlBorderModifier, GlassPanel, .panelShape, GlassToolbarIconSize (+8 more)

### Community 125 - "LyricLanguage"
Cohesion: 0.16
Nodes (6): SlideDetailEditorView, .activeStyle, .animationProfileBinding, .body, .previewAnimationProfile, .resolvedStyleForWordSizing

### Community 128 - "LyricSlideLivePreview"
Cohesion: 0.10
Nodes (16): LyricPreviewBackgroundStyle, borderOnly, settingsDefault, LyricSlideLivePreview, .body, .compactCanvasPreview, .compactHeight, .cornerRadius (+8 more)

### Community 129 - "AdaptivePresentationText"
Cohesion: 0.17
Nodes (4): Alignment, AdaptivePresentationText, .body, SlideTextBlockPosition

### Community 131 - "CodingKey"
Cohesion: 0.40
Nodes (4): CodingKeys, defaultAnimationProfile, defaultStyle, name

### Community 136 - "TextStyleArtDirectionControls"
Cohesion: 0.33
Nodes (3): .artDirectionOverlay, TextStyleArtDirectionControls, .body

### Community 143 - "LyricImportError"
Cohesion: 0.40
Nodes (5): LyricImportError, empty, .errorDescription, notText, unsupportedContent

### Community 146 - "SlideGridView"
Cohesion: 0.05
Nodes (30): SlideGridView, .slideGridHeader, .slideZoomControl, .thumbnailWidth, .workspaceHasTimelineContent, SlideThumbnailView, .body, .textInset (+22 more)

### Community 148 - ".linearGradient"
Cohesion: 0.18
Nodes (4): LyricGradient, HighlightedSearchSnippetText, .body, .body

### Community 149 - "Orientation"
Cohesion: 0.67
Nodes (3): Orientation, horizontal, vertical

### Community 152 - "GlobalStyleEditorView"
Cohesion: 0.29
Nodes (3): GlobalStyleEditorView, .body, .hasStyleChanges

### Community 166 - "BibleSearchEngine"
Cohesion: 0.22
Nodes (4): BibleVersionIndex, BibleSearchEngine, BibleSearchIndex, BibleSearchIndexEntry

### Community 169 - "MetalTextEffectRepresentable"
Cohesion: 0.13
Nodes (10): MetalTextEffectParameters, .isActive, TextEffectUniformsMetal, MetalTextEffectSupport, MetalTextEffectContainer, .body, MetalTextEffectRepresentable, ContainerView (+2 more)

### Community 171 - "LyricStyleProfile"
Cohesion: 0.18
Nodes (8): tagStyles, LyricEditorSlideCard, .body, .textConfiguration, LyricEditorSlideHorizontalListView, .body, .slidesRefreshID, .slidesSection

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
Cohesion: 0.18
Nodes (7): BiblePresentationSheet, .availableVerseCount, .body, .filteredBooks, .manualPassageCard, .searchBinding, .searchCard

### Community 183 - "LyricEditorHeaderBar"
Cohesion: 0.24
Nodes (9): LyricEditorChrome, LyricEditorHeaderBar, .body, LyricEditorHeaderButton, LyricEditorNavRow, .body, MacLyricEditorHeaderChrome, .body (+1 more)

### Community 184 - "BibleVersionIndex"
Cohesion: 0.18
Nodes (6): BiblePresentationSlide, BibleReadingSession, .canGoPreviousInStrip, .previewSlide, BibleSlideBuilder, .body

### Community 187 - "LyricSlideTag"
Cohesion: 0.08
Nodes (22): LyricLanguage, .displayName, english, .id, spanish, unknown, LyricSlideTag, bridge (+14 more)

### Community 189 - "MainView"
Cohesion: 0.15
Nodes (10): ContentView, .body, MainView, .adaptiveWorkspace, .iPadPortraitWorkspace, .iPhoneLandscapeWorkspace, .iPhonePortraitPrompt, .landscapeWorkspace (+2 more)

### Community 190 - "GlobalStyleEditorContent"
Cohesion: 0.09
Nodes (18): GlobalStyleEditorContent, .animationProfileBinding, .body, .currentSlide, .displayedAnimationProfile, .displayedTypographyDirection, .editsSharedStyle, .lyricDefaultAnimationBinding (+10 more)

### Community 191 - "MediaLibraryLayout"
Cohesion: 0.16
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
Cohesion: 0.22
Nodes (3): YouTubeLinkParser, .embedOrigin, .body

### Community 210 - "BackgroundFitToolbar"
Cohesion: 0.20
Nodes (10): BackgroundFitBadgeLabel, .body, BackgroundFitToggleLabel, .body, BackgroundFitToolbar, .body, Constants, .expandedOptions (+2 more)

### Community 215 - "PresentationBackgroundView"
Cohesion: 0.06
Nodes (26): PresentationBackground, .isYouTube, ConfigurableDefaultGradientView, .layerIdentity, BiblePresentationFooterView, .body, .body, AppBackgroundAnimation (+18 more)

### Community 234 - ".saveSettings"
Cohesion: 0.18
Nodes (9): DefaultBackgroundPresetPreview, .body, DefaultBackgroundPreviewCard, SettingsSheet, .body, .defaultBackgroundSection, .languagePickerSelection, .languageSection (+1 more)

### Community 238 - "WorkspaceCompactLayout.swift"
Cohesion: 0.33
Nodes (5): EnvironmentValues, .workspaceCompactLayout, WorkspaceDevice, .isPad, .isPhone

## Knowledge Gaps
- **641 isolated node(s):** `.displayName`, `.rotateIPhoneTitle`, `.rotateIPhoneBody`, `.languageSection`, `.languageSystem` (+636 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1027 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **50 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AppViewModel` connect `AppViewModel` to `L10n`, `LyricTheme`, `LyricEditorView`, `LyricSlide`, `LyricSectionSource`, `LyricsLibraryPanelView`, `VideoPlaybackController`, `SlideGridView`, `GlassIconButton`, `DefaultBackgroundSettings`, `.showPresentation`, `GlobalStyleEditorView`, `.scaleToFit`, `Identifiable`, `PlaylistPickerSheet`, `Sendable`, `BibleSearchEngine`, `LibraryPlaylist`, `AppSettings`, `YouTubePlaybackController`, `BibleXMLDocumentPicker`, `BiblePresentationSheet`, `BibleVersionIndex`, `Equatable`, `MainView`, `.fileURL`, `GlobalStyleEditorContent`, `BibleVersionRepository`, `SlideTransitionTextContainer`, `PresentationVideoControls`, `PresentationState`, `.showPresentation`, `PresentationBackgroundPreference`, `.videoID`, `CenterPanelView`, `PresentationBackgroundView`, `MediaAssetKind`, `AppViewModel.swift`, `.saveSettings`, `BibleSlideGridView`, `LyricImportParser`, `MediaThumbnailView`, `PresentationPreviewView`, `PlaylistEditorSheet`?**
  _High betweenness centrality (0.213) - this node is a cross-community bridge._
- **Are the 19 inferred relationships involving `AppViewModel` (e.g. with `.body` and `LvoqShowApp`) actually correct?**
  _`AppViewModel` has 19 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.displayName`, `.rotateIPhoneTitle`, `.rotateIPhoneBody` to the rest of the system?**
  _641 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `L10n` be split into smaller, more focused modules?**
  _Cohesion score 0.13333333333333333 - nodes in this community are weakly interconnected._
- **Why does `MediaAsset` connect `MediaAssetKind` to `Sendable`, `.resolveAssetID`, `String`, `AppViewModel`, `LibraryPlaylist`, `SlideWorkspaceMediaTile`, `WorkspaceMediaBundle`, `.videoID`, `MediaThumbnailView`, `.fileURL`, `String`, `SlideGridView`, `SlideAttachedMediaCueView`, `Equatable`, `Identifiable`?**
  _High betweenness centrality (0.076) - this node is a cross-community bridge._
- **Are the 30 inferred relationships involving `LyricSlide` (e.g. with `.rebuildAttachedMediaAssetIDs()` and `.refreshAttachedMediaAssetIDs()`) actually correct?**
  _`LyricSlide` has 30 INFERRED edges - model-reasoned connections that need verification._
- **Should `LyricTheme` be split into smaller, more focused modules?**
  _Cohesion score 0.05868118572292801 - nodes in this community are weakly interconnected._