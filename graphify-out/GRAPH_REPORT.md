# Graph Report - LvoqShow  (2026-12-14)

## Corpus Check
- 179 files · ~94,126 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 14 file(s) not represented in the graph (top: .xml 3, (none) 2, .xcstrings 2)

## Summary
- 3539 nodes · 8512 edges · 186 communities (142 shown, 44 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 683 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `4e671421`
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
- Bible
- SequentialWordTransitionModifier
- TestError
- SimplePlaySyncDisplayState
- .init
- AppTourStep
- TextAnimationEditorSection
- VideoPlaybackController
- SwiftUI
- Equatable
- PlaylistEditorSheet
- AppTour
- CodingKeys
- TextFrameGeometry
- AdaptivePresentationText
- .scaleToFit
- SlideAnimationProfile
- TypewriterRevealText
- String
- Handle
- YouTubeEmbedBackgroundView.swift
- Sendable
- LoopingVideoBackgroundRepresentable
- BibleBookInfo
- ProbeView
- GlobalStyleEditorContent
- LyricTheme
- TextEffectUniforms
- IOSLyricSourceSelectionScroller
- LibraryPlaylist
- MetalTextEffectRenderer
- .saveSettings
- LyricsLibraryPanelView
- CodingKeys
- .configure
- View
- CaseIterable
- LyricEditor
- TextAnimationStylePreset
- SlideWorkspaceMediaTile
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
- ClearerAnchorView
- Identifiable
- .init
- BackgroundFitToolbar
- TextStyle
- MainView
- Source
- YouTubeEmbedWebViewRepresentable
- BibleVersionDisplayFormatter
- .parse
- TextStyleSlidePreviewNavigator
- SlideGridView
- CodingKeys
- PresentationFontWeight
- .body
- PresentationFontDesign
- BibleXMLDocumentPicker
- MetalTextEffectRepresentable
- .loadInitialData
- .displayText
- PresentationAnimationQuality
- CodingKeys
- LibraryMorphSearchHeader
- ZipError
- LyricPlaySyncMessageKind
- ArtDirection
- BibleThemeQuickPicker
- .pickFiles
- .body
- DefaultBackgroundMeshStyle
- ThemeSavePromptSheet
- ParsedSlideText
- PlaylistGlassModal.swift
- GlassIconButton
- PlayerLayerView
- ViewModifier
- MediaSectionKind
- ThemePrompt
- CodingKey
- MediaAsset
- PresentationTextHorizontalAlignment
- SlideTextStyle
- L10n
- GlobalStyleEditorView
- BibleSlideGridView
- LyricImportParser
- VideoPlaybackMode
- GlassPanel.swift
- PresentationFontFamily
- .fetchTitle
- ThemeRepository
- PresentationPreviewView
- BlurredBackgroundLayer
- ProPresenterPresentationParser
- AppLocale
- VideoAssetMetadataLoader
- content
- Tier
- Equatable
- SettingsSheet
- PresentationBackgroundView
- PresentationContentView
- CLAUDE.md
- .claude/CLAUDE.md
- LyricSlideLivePreview
- ProPresenterZipInflater.swift
- Settings
- WorkspaceMediaBundle
- ExternalDisplayInfo
- .displayText
- View
- String
- PresentationVideoControls
- .shadowColor
- TransitionSpeedControl
- Codable
- AppViewModel.swift
- AdaptivePresentationText
- TextStyleArtDirectionControls
- SlideTextFrame
- .text
- SlideWorkspaceMissingMediaTile
- .showPresentation
- Image
- MediaThumbnailView
- SlideAttachedMediaCueView
- TextFrameGeometryTests
- .readImportPayload
- AppBranding
- Foundation
- LvoqShowApp
- ContentView
- Phase
- LyricStyleProfile
- LyricEditorSlideRail
- CodingKeys
- BiblePresentationSheet
- LyricEditorHeaderBar
- LyricSlideTag
- BackgroundContentMode
- GlassMorphAnimation.swift
- MediaLibraryLayout
- .makeSlides
- SlideStyleControlsView
- PresentationBackgroundLayer
- MacWindowConfigurator
- WorkspaceCompactLayout.swift

## God Nodes (most connected - your core abstractions)
1. `AppViewModel` - 251 edges
2. `LyricSlide` - 93 edges
3. `TextAnimationKind` - 81 edges
4. `LyricEditorView` - 70 edges
5. `SlideAnimationProfile` - 69 edges
6. `Image` - 67 edges
7. `MediaAsset` - 53 edges
8. `ExternalDisplayManager` - 51 edges
9. `GlobalStyleEditorContent` - 49 edges
10. `PresentationTextConfiguration` - 49 edges

## Surprising Connections (you probably didn't know these)
- `.selectedVersionTitle` --references--> `BibleVersionManifest`  [INFERRED]
  LvoqShow/Views/Bible/BiblePresentationSheet.swift → LvoqShow/Models/BibleVersion.swift
- `.marksCustomStyle` --references--> `LyricSlide`  [INFERRED]
  LvoqShow/Views/Components/LyricEditorSlideRail.swift → LvoqShow/Models/LyricSlide.swift
- `.refreshID` --references--> `LyricSlide`  [INFERRED]
  LvoqShow/Views/Components/LyricEditorSlideRail.swift → LvoqShow/Models/LyricSlide.swift
- `.activeEffectKind` --references--> `SlideAnimationProfile`  [INFERRED]
  LvoqShow/Views/Components/TextAnimationEditorSection.swift → LvoqShow/Models/SlideAnimationProfile.swift
- `.activeTransitionKind` --references--> `SlideAnimationProfile`  [INFERRED]
  LvoqShow/Views/Components/TextAnimationEditorSection.swift → LvoqShow/Models/SlideAnimationProfile.swift

## Import Cycles
- None detected.

## Communities (186 total, 44 thin omitted)

### Community 0 - "PresentationTextConfiguration"
Cohesion: 0.19
Nodes (4): PresentationTextConfiguration, .contentAlignment, SlideTextStyle, .resolvedConfiguration

### Community 1 - "LyricSlide"
Cohesion: 0.10
Nodes (8): slow, upbeat, LyricSlide, LyricSlideMetadataPreservation, KineticTypographyDirectorTests, .aliveLyric, .longLine, .verse

### Community 2 - "SlideTransitionTextContainer"
Cohesion: 0.06
Nodes (20): LyricPlaySyncServer, State, failed, ready, starting, stopped, LyricPlaySyncTransportError, emptyResponse (+12 more)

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
Cohesion: 0.14
Nodes (15): ThemeGalleryView, .body, ThemeMiniPreview, .body, ThemePickerCard, .body, ThemePickerMenu, .body (+7 more)

### Community 8 - "AppViewModel"
Cohesion: 0.05
Nodes (27): AppViewModel, .airSignature, .bibleSlides, .canRestoreImportedSlideBackground, .canRestoreSlideBackgroundCue, .hasControllableVideoBackgroundSelected, .hasCustomBackgroundSelected, .hasVideoBackgroundSelected (+19 more)

### Community 10 - "Treatment"
Cohesion: 0.09
Nodes (27): LyricMotionMood, TypographyComposition, contrast, flow, marquee, overlap, poster, KineticTypographyDirector (+19 more)

### Community 11 - "Bible"
Cohesion: 0.16
Nodes (22): Bible, .allLanguages, .book, .chapter, .close, .emptyLibrary, .goToPassage, .importPrompt (+14 more)

### Community 12 - "SequentialWordTransitionModifier"
Cohesion: 0.14
Nodes (10): AnimatedTextSegmentModifier, SequentialWordTransitionModifier, .animatableData, .layoutSegmentIndex, .layoutTotalWords, SlideTransitionModifier, .animatableData, TextAnimationEffects (+2 more)

### Community 13 - "TestError"
Cohesion: 0.13
Nodes (11): MediaRepositoryError, invalidYouTubeLink, MetadataError, cancelled, thumbnailFailed, LocalImageDecoderTests, TestError, failedToCreateContext (+3 more)

### Community 14 - "SimplePlaySyncDisplayState"
Cohesion: 0.10
Nodes (18): .slideGridHeader, SimplePlayConnectionIndicator, .body, .shouldAnimateGlow, SimplePlayConnectionInfoSheet, .body, .manualModeBinding, .state (+10 more)

### Community 15 - ".init"
Cohesion: 0.14
Nodes (4): PlaylistRepository, PlaylistRepositoryProtocol, SettingsRepository, SettingsRepositoryProtocol

### Community 16 - "AppTourStep"
Cohesion: 0.05
Nodes (31): AppTourAnchorID, bible, clear, display, effects, lyrics, media, preview (+23 more)

### Community 17 - "TextAnimationEditorSection"
Cohesion: 0.12
Nodes (16): .wordCount, TextAnimationEditorSection, .activeEffectKind, .activeTransitionKind, .body, .effectAssignmentControls, .parsedSampleText, .previewWordCount (+8 more)

### Community 19 - "SwiftUI"
Cohesion: 0.16
Nodes (6): AppKit, AVFoundation, AVKit, BibleCitationDragSpace, SwiftUI, UIKit

### Community 20 - "Equatable"
Cohesion: 0.17
Nodes (10): BibleBookIndex, BibleChapterIndex, .verseCount, BibleSearchHint, BibleSearchHintKind, reference, textMatch, BibleVerseIndex (+2 more)

### Community 21 - "PlaylistEditorSheet"
Cohesion: 0.20
Nodes (7): PlaylistEditorSheet, .allItemIDs, .availableItems, .availableSearchPlaceholder, .body, .resolvedPlaylist, .showsMediaPreview

### Community 23 - "AppTour"
Cohesion: 0.12
Nodes (31): AppTour, .bibleBody, .bibleHighlight, .bibleTitle, .clearBody, .clearHighlight, .clearTitle, .displayBody (+23 more)

### Community 24 - "CodingKeys"
Cohesion: 0.18
Nodes (11): CodingKeys, effectAssignments, effectFallback, effectIntensity, effectSpeed, fallbackAnimation, transitionAssignments, transitionIntensity (+3 more)

### Community 25 - "TextFrameGeometry"
Cohesion: 0.20
Nodes (9): TextFrameGeometry, Guide, .id, Metrics, .boxRect, ResizeDraft, SnapCandidate, .body (+1 more)

### Community 26 - "AdaptivePresentationText"
Cohesion: 0.12
Nodes (16): .body, .body, EditorAdaptivePresentationText, .displayText, .lines, EditorPreviewSizing, exact, scaledApproximation (+8 more)

### Community 27 - ".scaleToFit"
Cohesion: 0.15
Nodes (8): PresentationLayout, .presentationLayoutCanvasSize, .canvasAspectRatio, .canvasSize, StickyPreviewEditorLayout, .body, .previewSection, .stickyBackground

### Community 28 - "SlideAnimationProfile"
Cohesion: 0.10
Nodes (17): SlideAnimationProfile, assignments, .hasAnimations, .hasPersistentEffects, .hasProPersistentEffects, .hasTransition, .preferredEffectSelectionTarget, .preferredTransitionSelectionTarget (+9 more)

### Community 29 - "TypewriterRevealText"
Cohesion: 0.21
Nodes (7): TypewriterRevealText, .body, .cursorVisible, .visibleCharacterCount, TypewriterTransitionModifier, .animatableData, View

### Community 30 - "String"
Cohesion: 0.15
Nodes (6): PendingLyricMediaLinks, ProPresenterImportOptions, ProPresenterImportProgress, ProPresenterPlaylistImporter, LoadedPresentation, ProPresenterPlaylistImportResult

### Community 31 - "Handle"
Cohesion: 0.12
Nodes (16): Handle, .accessibilityName, bottom, bottomLeading, bottomTrailing, .id, leading, .resizeMode (+8 more)

### Community 32 - "YouTubeEmbedBackgroundView.swift"
Cohesion: 0.16
Nodes (11): YouTubeEmbedBackgroundView, .body, .playbackRequest, YouTubeEmbedPlaybackRequest, YouTubeEmbedSession, YouTubeEmbedWebView, .body, YouTubeEmbedWebViewState (+3 more)

### Community 33 - "Sendable"
Cohesion: 0.12
Nodes (18): LinkSectionCommand, LyricAirSnapshot, LyricPlaySync, LyricPlaySyncCodec, LyricPlaySyncMediaKind, image, video, LyricPlaySyncMessage (+10 more)

### Community 34 - "LoopingVideoBackgroundRepresentable"
Cohesion: 0.15
Nodes (6): VideoSeekRequest, LoopingVideoBackground, .body, LoopingVideoBackgroundRepresentable, Coordinator, LoopingVideoPlayerView

### Community 35 - "BibleBookInfo"
Cohesion: 0.16
Nodes (7): BibleBookCatalog, BibleBookInfo, .id, .localizedName, .manualReferencePreview, .selectedBook, LvoqShowTests

### Community 36 - "ProbeView"
Cohesion: 0.16
Nodes (6): IOSWindowAppearanceProbe, ProbeView, MacWindowAppearanceProbe, ProbeView, WindowAppearanceProbe, .body

### Community 37 - "GlobalStyleEditorContent"
Cohesion: 0.10
Nodes (17): GlobalStyleEditorContent, .animationProfileBinding, .currentSlide, .displayedAnimationProfile, .displayedTypographyDirection, .editsSharedStyle, .lyricDefaultAnimationBinding, .lyricSlides (+9 more)

### Community 38 - "LyricTheme"
Cohesion: 0.24
Nodes (3): LyricTheme, .recentBibleThemes, .previewText

### Community 39 - "TextEffectUniforms"
Cohesion: 0.13
Nodes (10): lyricTextFragment(), lyricTextVertex(), TextEffectUniforms, chromaticStrength, glitchStrength, glowStrength, scanlineStrength, time (+2 more)

### Community 40 - "IOSLyricSourceSelectionScroller"
Cohesion: 0.14
Nodes (7): IOSLyricSourceSelectionScroller, Coordinator, .lyricSourcePane, LyricSourceSelectionScroller, .body, MacLyricSourceSelectionScroller, Coordinator

### Community 41 - "LibraryPlaylist"
Cohesion: 0.06
Nodes (26): LibraryPlaylist, LibraryPlaylistKind, image, lyric, .systemImage, .title, video, .activeLyricMediaScopeDescription (+18 more)

### Community 43 - ".saveSettings"
Cohesion: 0.17
Nodes (3): BibleVersionRepositoryProtocol, .styleSection, .body

### Community 44 - "LyricsLibraryPanelView"
Cohesion: 0.13
Nodes (10): Layout, .trailingControlInset, LyricCardView, .footerShape, .overflowActions, LyricsLibraryPanelView, .deleteAlertBinding, .filteredLyrics (+2 more)

### Community 45 - "CodingKeys"
Cohesion: 0.11
Nodes (18): CodingKeys, attachedMediaAssetIDs, colorSeed, createdAt, defaultBackgroundMediaAssetID, id, importedDefaultBackgroundMediaAssetID, language (+10 more)

### Community 47 - "View"
Cohesion: 0.18
Nodes (10): AnimatedPresentationText, .allowsEffectTimelineUpdates, .animatedBody, .kineticWords, .proRenderQuality, .shouldRenderAnimatedContent, .shouldRunEffectTimeline, .widthFill (+2 more)

### Community 48 - "CaseIterable"
Cohesion: 0.16
Nodes (9): AnimationApplyScope, allSlides, currentSlide, .id, .label, SlideTransitionState, .showsPersistentEffects, SlideTransitionTiming (+1 more)

### Community 49 - "LyricEditor"
Cohesion: 0.16
Nodes (23): LyricEditor, .artist, .artistPlaceholder, .customSlide, .customStyle, .editTitle, .emptySlide, .importError (+15 more)

### Community 50 - "TextAnimationStylePreset"
Cohesion: 0.18
Nodes (5): TextAnimationStylePreset, .localizedName, .localizedSubtitle, TextAnimationPresetPicker, .body

### Community 51 - "SlideWorkspaceMediaTile"
Cohesion: 0.21
Nodes (7): SlideWorkspaceMediaThumbnailImage, SlideWorkspaceMediaTile, .body, .kindIcon, .kindLabel, .mediaPreview, SlideWorkspaceMediaVideoThumbnail

### Community 52 - ".referenceHints"
Cohesion: 0.23
Nodes (3): BibleSearchEngine, BibleSearchIndex, BibleSearchIndexEntry

### Community 53 - "DefaultBackgroundPreset"
Cohesion: 0.12
Nodes (14): .body, DefaultBackgroundMeshView, .body, DefaultBackgroundPhoto, .body, DefaultBackgroundPreset, daylightWaves, .id (+6 more)

### Community 54 - "LyricDocument"
Cohesion: 0.11
Nodes (6): LyricDocument, .attachedMediaCount, .hasAttachedMedia, .previewSnippet, .resolvedAttachedMediaAssetIDs, .slides

### Community 55 - "LyrioraUITests"
Cohesion: 0.15
Nodes (4): LyrioraUITests, LyrioraUITestsLaunchTests, .runsForEachTargetApplicationUIConfiguration, XCTest

### Community 56 - ".showPresentation"
Cohesion: 0.15
Nodes (3): ExternalDisplayManager, .displayMonitorInterval, .isExternalDisplayConnected

### Community 57 - "TextAnimationKind"
Cohesion: 0.04
Nodes (47): TextAnimationKind, assemble, .basicCases, blink, blinkSemiRotate, bounce, chromaticShift, echoTrail (+39 more)

### Community 58 - "BibleVersionIndex"
Cohesion: 0.22
Nodes (6): BiblePresentationSlide, BibleReadingSession, .canGoPreviousInStrip, .previewSlide, BibleVersionIndex, BibleSlideBuilder

### Community 60 - "String"
Cohesion: 0.15
Nodes (6): ProPresenterZipEntry, ProPresenterZipReader, CentralDirectoryRecord, EndOfCentralDirectory, Zip64EndOfCentralDirectory, Zip64ExtraField

### Community 61 - "SlideDetailEditorView"
Cohesion: 0.14
Nodes (6): SlideDetailEditorView, .activeStyle, .animationProfileBinding, .body, .previewAnimationProfile, .resolvedStyleForWordSizing

### Community 62 - "LibrarySearchHighlight"
Cohesion: 0.10
Nodes (9): LibrarySearch, LyricDocument, .searchableText, MediaAsset, LibrarySearchHighlight, LyricGradient, HighlightedSearchSnippetText, .body (+1 more)

### Community 64 - "ClearerAnchorView"
Cohesion: 0.23
Nodes (3): NavigationSplitViewBackgroundClearer, ClearerAnchorView, View

### Community 65 - "Identifiable"
Cohesion: 0.11
Nodes (8): BibleVersionManifest, BibleVersionRepository, .importableContentTypes, BundledBibleCatalog, Edition, .bundleURL, .preferredLanguageCode, .selectedBibleVersion

### Community 66 - ".init"
Cohesion: 0.19
Nodes (8): BoxFitSizePreferenceKey, ScaledToFitBoxModifier, .scaleAmount, ScaledToFitWidthModifier, .fittedSize, .scaleAmount, View, WidthFitSizePreferenceKey

### Community 67 - "BackgroundFitToolbar"
Cohesion: 0.20
Nodes (10): BackgroundFitBadgeLabel, .body, BackgroundFitToggleLabel, .body, BackgroundFitToolbar, .body, Constants, .expandedOptions (+2 more)

### Community 68 - "TextStyle"
Cohesion: 0.32
Nodes (11): TextStyle, .alignBottom, .alignCenter, .alignLeft, .alignMiddle, .alignRight, .alignTop, .weightBold (+3 more)

### Community 69 - "MainView"
Cohesion: 0.18
Nodes (8): MainView, .adaptiveWorkspace, .iPadPortraitWorkspace, .iPhoneLandscapeWorkspace, .iPhonePortraitPrompt, .landscapeWorkspace, WorkspaceLayout, .iPhoneLyricsPanelWidth

### Community 70 - "Source"
Cohesion: 0.40
Nodes (5): Source, liveContainer, liveWindow, sceneCoordinateSpace, screenBounds

### Community 71 - "YouTubeEmbedWebViewRepresentable"
Cohesion: 0.17
Nodes (4): YouTubePlaybackController, YouTubeEmbedLoader, YouTubeEmbedWebViewRepresentable, Coordinator

### Community 72 - "BibleVersionDisplayFormatter"
Cohesion: 0.35
Nodes (4): BibleVersionDisplayFormatter, .prettyDisplayName, String, .nilIfEmpty

### Community 73 - ".parse"
Cohesion: 0.25
Nodes (5): BibleXMLParser, BibleXMLParserError, .errorDescription, invalidFormat, parseFailed

### Community 74 - "TextStyleSlidePreviewNavigator"
Cohesion: 0.23
Nodes (4): TextStyleSlidePreviewNavigator, .body, .positionTitle, .wandPresented

### Community 75 - "SlideGridView"
Cohesion: 0.10
Nodes (12): SlideGridView, .slideZoomControl, .thumbnailWidth, .workspaceHasTimelineContent, SlideThumbnailView, .body, .textInset, .thumbnailScale (+4 more)

### Community 76 - "CodingKeys"
Cohesion: 0.33
Nodes (6): CodingKeys, assetID, hideLyrics, kind, projectID, sectionID

### Community 77 - "PresentationFontWeight"
Cohesion: 0.11
Nodes (11): PresentationFontWeight, bold, .id, .label, medium, regular, semibold, .nsWeight (+3 more)

### Community 78 - ".body"
Cohesion: 0.22
Nodes (8): CenterPanelView, .body, .presentationToolbar, .slideGridSection, WorkspaceDisplayToolbar, .displayButtonAccessibilityLabel, .iPadPortraitDetailWorkspace, .iPhoneLandscapeDetailWorkspace

### Community 79 - "PresentationFontDesign"
Cohesion: 0.17
Nodes (8): LyricEditorLaunch, PresentationFontDesign, `default`, .id, .label, monospaced, rounded, serif

### Community 80 - "BibleXMLDocumentPicker"
Cohesion: 0.13
Nodes (6): BibleImportPresentation, BibleImportRootModifier, BibleXMLDocumentPicker, Coordinator, UIViewController, View

### Community 81 - "MetalTextEffectRepresentable"
Cohesion: 0.13
Nodes (10): MetalTextEffectParameters, .isActive, TextEffectUniformsMetal, MetalTextEffectSupport, MetalTextEffectContainer, .body, MetalTextEffectRepresentable, ContainerView (+2 more)

### Community 82 - ".loadInitialData"
Cohesion: 0.10
Nodes (7): .lyrics, LyricRepository, .storageDirectoryURL, LyricRepositoryProtocol, LibrarySearchEmptyState, .body, .body

### Community 84 - "PresentationAnimationQuality"
Cohesion: 0.22
Nodes (7): PresentationAnimationQuality, .effectFrameInterval, live, preview, ProTextRenderQuality, live, preview

### Community 85 - "CodingKeys"
Cohesion: 0.14
Nodes (14): CodingKeys, animationProfile, backgroundMediaAssetID, id, importedBackgroundMediaAssetID, order, proPresenterLabel, simplePlaySectionID (+6 more)

### Community 86 - "LibraryMorphSearchHeader"
Cohesion: 0.11
Nodes (16): GlassCircleIcon, .body, Layout, LibraryMorphSearchHeader, .body, .collapsedSearchButton, .controlSize, .isSearchActive (+8 more)

### Community 87 - "ZipError"
Cohesion: 0.17
Nodes (11): ImportError, emptyPlaylist, .errorDescription, missingIndex, ZipError, entryTooLarge, .errorDescription, invalidArchive (+3 more)

### Community 88 - "LyricPlaySyncMessageKind"
Cohesion: 0.13
Nodes (15): LyricPlaySyncMessageKind, airFrame, catalogRequest, catalogResponse, error, linkSection, linkSectionAck, mediaCatalogRequest (+7 more)

### Community 89 - "ArtDirection"
Cohesion: 0.18
Nodes (13): ArtDirection, .cancel, .customStyleNote, .generateHelp, .inspectEmpty, .inspectHelp, .joyful, .moodMessage (+5 more)

### Community 90 - "BibleThemeQuickPicker"
Cohesion: 0.28
Nodes (4): BibleThemeQuickPicker, .body, BibleTransitionStyleSection, .body

### Community 91 - ".pickFiles"
Cohesion: 0.18
Nodes (4): String, .nilIfEmpty, MacFileImportPanel, UniformTypeIdentifiers

### Community 93 - "DefaultBackgroundMeshStyle"
Cohesion: 0.18
Nodes (7): DefaultBackgroundMeshStyle, .colors, daylightWaves, morningHaze, twilightWaves, violetDusk, .wavePoints

### Community 94 - "ThemeSavePromptSheet"
Cohesion: 0.18
Nodes (4): ThemeSavePromptSheet, .header, .themeNameField, .trimmedThemeName

### Community 95 - "ParsedSlideText"
Cohesion: 0.15
Nodes (5): ParsedSlideText, .isEmpty, .totalWordCount, SlideTextTokenizer, TextAnimationSelectionResolver

### Community 96 - "PlaylistGlassModal.swift"
Cohesion: 0.09
Nodes (22): .body, PlaylistGlassColumn, .body, PlaylistGlassEmptyState, .body, PlaylistGlassNameField, .body, PlaylistGlassRowButton (+14 more)

### Community 97 - "GlassIconButton"
Cohesion: 0.12
Nodes (10): GlassIconButton, .body, .foregroundColor, Action, GlassToolbarIconStyle, Constants, PresentationActionsToolbar, .body (+2 more)

### Community 98 - "PlayerLayerView"
Cohesion: 0.15
Nodes (6): AVPlayerLayerRepresentable, PlayerLayerView, .layerClass, .playerLayer, .body, AVPlayerViewRepresentable

### Community 100 - "MediaSectionKind"
Cohesion: 0.31
Nodes (5): MediaSectionFramesKey, .defaultValue, MediaSectionKind, images, videos

### Community 101 - "ThemePrompt"
Cohesion: 0.35
Nodes (10): ThemePrompt, .defaultName, .dontSave, .exitMessage, .lyricMessage, .name, .namePlaceholder, .save (+2 more)

### Community 102 - "CodingKey"
Cohesion: 0.20
Nodes (9): CodingKeys, centerX, centerY, isCustomPlacement, widthRatio, CodingKeys, defaultAnimationProfile, defaultStyle (+1 more)

### Community 103 - "MediaAsset"
Cohesion: 0.07
Nodes (17): .index, MediaAsset, .listLabel, MediaAssetKind, image, video, MediaIndexEntry, MediaRepository (+9 more)

### Community 104 - "PresentationTextHorizontalAlignment"
Cohesion: 0.14
Nodes (9): Alignment, PresentationTextHorizontalAlignment, center, .id, .label, leading, .swiftUI, .textAlignment (+1 more)

### Community 105 - "SlideTextStyle"
Cohesion: 0.12
Nodes (11): PresentationTextVerticalAlignment, bottom, center, .id, .label, .swiftUI, top, SlideTextStyle (+3 more)

### Community 106 - "L10n"
Cohesion: 0.21
Nodes (10): L10n, App, .displayName, Common, .cancel, .ok, .save, Main (+2 more)

### Community 107 - "GlobalStyleEditorView"
Cohesion: 0.23
Nodes (4): KeyboardDismissal, GlobalStyleEditorView, .body, .hasStyleChanges

### Community 108 - "BibleSlideGridView"
Cohesion: 0.14
Nodes (10): BibleSlideGridView, .canGoNext, .header, .slideCounterLabel, .thumbnailWidth, BibleSlideThumbnailView, .borderColor, .borderWidth (+2 more)

### Community 109 - "LyricImportParser"
Cohesion: 0.18
Nodes (8): LyricImportError, empty, .errorDescription, notText, unsupportedContent, LyricImportParser, ParsedSections, LyricSectionParseResult

### Community 110 - "VideoPlaybackMode"
Cohesion: 0.29
Nodes (5): VideoPlaybackMode, loop, .loopsVideo, playOnce, .toggled

### Community 111 - "GlassPanel.swift"
Cohesion: 0.12
Nodes (14): .body, .body, .body, GlassCapsuleToolbar, .body, GlassPanel, .panelShape, GlassToolbarIconSize (+6 more)

### Community 112 - "PresentationFontFamily"
Cohesion: 0.07
Nodes (27): PresentationFontFamily, americanTypewriter, arial, avenirNext, baskerville, courierNew, didot, futura (+19 more)

### Community 115 - "PresentationPreviewView"
Cohesion: 0.13
Nodes (10): PresentationState, PresentationPreviewView, .canDragCitation, .isVideoBackground, .previewMetadataBar, .previewStage, .showsSlidePlaceholder, .showsVideoControls (+2 more)

### Community 116 - "BlurredBackgroundLayer"
Cohesion: 0.29
Nodes (4): BlurredBackgroundLayer, .body, BlurredBackgroundModifier, View

### Community 117 - "ProPresenterPresentationParser"
Cohesion: 0.08
Nodes (14): ProPresenterParsedPresentation, .hasImportableContent, ProPresenterPresentationCue, .displayName, Kind, blank, lowerThirdLabel, lyrics (+6 more)

### Community 118 - "AppLocale"
Cohesion: 0.22
Nodes (9): AppLocale, english, .id, .languageCode, .localizedName, portuguese, spanish, AppLocaleCatalog (+1 more)

### Community 119 - "VideoAssetMetadataLoader"
Cohesion: 0.21
Nodes (3): VideoAssetMetadataLoader, Metadata, VideoDurationFormatter

### Community 120 - "content"
Cohesion: 0.33
Nodes (4): content, .body, SlideTextBlockPosition, .body

### Community 121 - "Tier"
Cohesion: 0.16
Nodes (9): LocalImageDecoder, Tier, .maxPixelSize, presentation, thumbnail, LocalFileImageBackground, .body, .body (+1 more)

### Community 122 - "Equatable"
Cohesion: 0.15
Nodes (13): AppSettings, BibleCitationPlacement, .isStandard, PresentationTextSettings, BiblePresentationSettings, PresentationBackgroundPreference, followSlideCue, manual (+5 more)

### Community 123 - "SettingsSheet"
Cohesion: 0.12
Nodes (12): DefaultBackgroundPreviewCard, .body, Metrics, SettingsSheet, .appTourSection, .bibleCitationSection, .defaultBackgroundSection, .languagePickerSelection (+4 more)

### Community 124 - "PresentationBackgroundView"
Cohesion: 0.25
Nodes (6): ConfigurableDefaultGradientView, .scheme, .body, .body, PresentationBackgroundView, .body

### Community 125 - "PresentationContentView"
Cohesion: 0.16
Nodes (8): BiblePresentationFooterView, .body, .citation, .dragGesture, PresentationContentView, .body, .textConfiguration, View

### Community 128 - "LyricSlideLivePreview"
Cohesion: 0.10
Nodes (16): LyricPreviewBackgroundStyle, borderOnly, settingsDefault, LyricSlideLivePreview, .body, .compactCanvasPreview, .compactHeight, .cornerRadius (+8 more)

### Community 130 - "Settings"
Cohesion: 0.31
Nodes (9): Settings, .bibleCitationDragHelp, .bibleCitationFooter, .bibleCitationReset, .bibleCitationSection, .bibleCitationToggle, .languageFooter, .languageSection (+1 more)

### Community 131 - "WorkspaceMediaBundle"
Cohesion: 0.29
Nodes (3): WorkspaceMediaBundle, .isEmpty, .totalCount

### Community 132 - "ExternalDisplayInfo"
Cohesion: 0.14
Nodes (5): ExternalDisplayInfo, .resolutionDescription, DisplayInfoSheet, .body, .statusDescription

### Community 133 - ".displayText"
Cohesion: 0.18
Nodes (9): CodingKeys, linkedSectionID, order, preview, slideID, tag, text, SlideTextMarkup (+1 more)

### Community 135 - "String"
Cohesion: 0.11
Nodes (8): PhotosPickerDisplayNameResolver, .selectedPhotoItems, .selectedVideoItems, PickedImageFile, .transferRepresentation, PickedVideoFile, .transferRepresentation, .body

### Community 136 - "PresentationVideoControls"
Cohesion: 0.28
Nodes (6): .body, PresentationVideoControls, .activeDuration, .displayedCurrentTime, .sliderBinding, .usesYouTubePlayback

### Community 137 - ".shadowColor"
Cohesion: 0.29
Nodes (5): .body, GlassControlChrome, .expandedSearchField, .body, .body

### Community 138 - "TransitionSpeedControl"
Cohesion: 0.20
Nodes (4): .defaultTransitionControls, TransitionSpeedControl, .body, .durationLabel

### Community 139 - "Codable"
Cohesion: 0.57
Nodes (3): LineTypographyTreatment, SlideTypographyDirection, WordTypographyPose

### Community 140 - "AppViewModel.swift"
Cohesion: 0.25
Nodes (4): VideoControlsReveal, Observation, Photos, PhotosUI

### Community 142 - "TextStyleArtDirectionControls"
Cohesion: 0.33
Nodes (3): .artDirectionOverlay, TextStyleArtDirectionControls, .body

### Community 144 - ".text"
Cohesion: 0.13
Nodes (12): AppLocaleEnvironmentModifier, AppLocalization, .environmentLocale, .resolvedLocale, View, .label, .subtitle, .displayName (+4 more)

### Community 146 - ".showPresentation"
Cohesion: 0.10
Nodes (6): ExternalPresentationWindow, .canBecomeKey, .canBecomeMain, ExternalPresentationContainerViewController, ExternalPresentationView, .body

### Community 147 - "Image"
Cohesion: 0.20
Nodes (9): Image, YouTubeThumbnailView, .body, PlaylistImagePreview, .body, PlaylistMediaPreview, .body, PlaylistVideoPreview (+1 more)

### Community 148 - "MediaThumbnailView"
Cohesion: 0.06
Nodes (40): MediaLibraryExpandedOverlay, MediaLibraryGridToggle, ClipboardLinkReader, .string, ImageLibrarySection, .body, .imageAssetList, .isPlaylistFiltered (+32 more)

### Community 153 - "Foundation"
Cohesion: 0.10
Nodes (9): CoreGraphics, Foundation, ImageIO, LvoqShow, AppTourStore, .hasCompleted, TextFrameGeometry.ResizeDraft, .boxRect (+1 more)

### Community 157 - "Phase"
Cohesion: 0.67
Nodes (3): Phase, lyrics, media

### Community 164 - "LyricStyleProfile"
Cohesion: 0.24
Nodes (4): LyricStyleProfile, LyricImportResult, MarkdownLyricParser, .activeThemeName

### Community 171 - "LyricEditorSlideRail"
Cohesion: 0.12
Nodes (12): tagStyles, LyricEditorSlideRail, .body, .emptyState, .header, .marksCustomStyle, .refreshID, .rows (+4 more)

### Community 174 - "CodingKeys"
Cohesion: 0.10
Nodes (21): CodingKeys, fontDesign, fontFamily, fontWeight, horizontalAlignment, horizontalPaddingRatio, isAdaptiveScalingEnabled, lineSpacing (+13 more)

### Community 182 - "BiblePresentationSheet"
Cohesion: 0.08
Nodes (18): BiblePresentationSheet, .availableVerseCount, .bibleAnimationBinding, .bibleStyleBinding, .body, .hintsSection, .indexedVerses, .languageFilterMenu (+10 more)

### Community 183 - "LyricEditorHeaderBar"
Cohesion: 0.20
Nodes (10): LyricEditorChrome, LyricEditorHeaderBar, .body, LyricEditorHeaderButton, LyricEditorNavRow, .body, MacLyricEditorHeaderChrome, .body (+2 more)

### Community 187 - "LyricSlideTag"
Cohesion: 0.08
Nodes (24): LyricSectionSource, LyricLanguage, english, .id, spanish, unknown, LyricSlideTag, bridge (+16 more)

### Community 188 - "BackgroundContentMode"
Cohesion: 0.11
Nodes (16): BackgroundContentMode, auto, fill, fit, .id, landscape, portrait, square (+8 more)

### Community 191 - "MediaLibraryLayout"
Cohesion: 0.18
Nodes (5): MediaLibraryLayout, .expandedGridColumns, .overlayPopTransition, .overlayScrimTransition, .expandedThumbSize

### Community 197 - "SlideStyleControlsView"
Cohesion: 0.13
Nodes (9): WordFontSizeOverride, WordFontSizeResolver, SlideStyleControlsView, .fontSizeBinding, .horizontalMarginBinding, .layoutControls, .shadowControls, .verticalMarginBinding (+1 more)

### Community 215 - "PresentationBackgroundLayer"
Cohesion: 0.12
Nodes (12): PresentationBackground, .isYouTube, AppBackgroundAnimation, .transition, AppBackgroundView, .layerIdentity, .shellBackground, PresentationBackgroundLayer (+4 more)

### Community 238 - "WorkspaceCompactLayout.swift"
Cohesion: 0.33
Nodes (5): EnvironmentValues, .workspaceCompactLayout, WorkspaceDevice, .isPad, .isPhone

## Knowledge Gaps
- **671 isolated node(s):** `.resolvedLocale`, `.environmentLocale`, `.displayName`, `.rotateIPhoneTitle`, `.rotateIPhoneBody` (+666 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1068 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **44 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AppViewModel` connect `AppViewModel` to `LyricSlide`, `SlideTransitionTextContainer`, `LyricEditorView`, `.displayText`, `String`, `PresentationVideoControls`, `AppViewModel.swift`, `SimplePlaySyncDisplayState`, `.init`, `.showPresentation`, `VideoPlaybackController`, `Equatable`, `MediaThumbnailView`, `.activateBackgroundAsset`, `PlaylistEditorSheet`, `LvoqShowApp`, `.scaleToFit`, `ContentView`, `Sendable`, `LyricStyleProfile`, `GlobalStyleEditorContent`, `LyricTheme`, `LibraryPlaylist`, `.saveSettings`, `LyricsLibraryPanelView`, `.referenceHints`, `BiblePresentationSheet`, `.showPresentation`, `BibleVersionIndex`, `LyricSlideTag`, `Identifiable`, `MainView`, `YouTubeEmbedWebViewRepresentable`, `SlideGridView`, `.body`, `PresentationFontDesign`, `BibleXMLDocumentPicker`, `.loadInitialData`, `PresentationBackgroundLayer`, `MediaAsset`, `GlobalStyleEditorView`, `BibleSlideGridView`, `VideoPlaybackMode`, `GlassPanel.swift`, `ThemeRepository`, `PresentationPreviewView`, `Equatable`, `SettingsSheet`?**
  _High betweenness centrality (0.158) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `AppViewModel` (e.g. with `.body` and `LvoqShowApp`) actually correct?**
  _`AppViewModel` has 21 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.resolvedLocale`, `.environmentLocale`, `.displayName` to the rest of the system?**
  _671 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `LyricSlide` be split into smaller, more focused modules?**
  _Cohesion score 0.10121951219512196 - nodes in this community are weakly interconnected._
- **Why does `SwiftUI` connect `SwiftUI` to `LyricSlideLivePreview`, `SlideTransitionTextContainer`, `TextFrameEditorCanvas`, `ExternalDisplayInfo`, `LyricEditorView`, `ThemeMiniPreview`, `TransitionSpeedControl`, `AppViewModel.swift`, `SequentialWordTransitionModifier`, `AdaptivePresentationText`, `SimplePlaySyncDisplayState`, `.text`, `AppTourStep`, `SlideWorkspaceMissingMediaTile`, `TextStyleArtDirectionControls`, `MediaThumbnailView`, `SlideAttachedMediaCueView`, `Foundation`, `LvoqShowApp`, `AdaptivePresentationText`, `ContentView`, `.scaleToFit`, `TypewriterRevealText`, `YouTubeEmbedBackgroundView.swift`, `IOSLyricSourceSelectionScroller`, `LyricEditorSlideRail`, `LyricsLibraryPanelView`, `TextAnimationStylePreset`, `SlideWorkspaceMediaTile`, `BiblePresentationSheet`, `LyricEditorHeaderBar`, `ProTextSegmentView`, `GlassMorphAnimation.swift`, `LibrarySearchHighlight`, `MediaLibraryLayout`, `ClearerAnchorView`, `SlideDetailEditorView`, `.init`, `BackgroundFitToolbar`, `SlideStyleControlsView`, `MainView`, `TextStyleSlidePreviewNavigator`, `SlideGridView`, `.body`, `BibleXMLDocumentPicker`, `MetalTextEffectRepresentable`, `LibraryMorphSearchHeader`, `PresentationBackgroundLayer`, `BibleThemeQuickPicker`, `.pickFiles`, `ThemeSavePromptSheet`, `PlaylistGlassModal.swift`, `GlassIconButton`, `ViewModifier`, `MediaSectionKind`, `GlobalStyleEditorView`, `BibleSlideGridView`, `GlassPanel.swift`, `PresentationFontFamily`, `BlurredBackgroundLayer`, `ProPresenterPresentationParser`, `content`, `SettingsSheet`?**
  _High betweenness centrality (0.084) - this node is a cross-community bridge._
- **Are the 31 inferred relationships involving `LyricSlide` (e.g. with `.rebuildAttachedMediaAssetIDs()` and `.refreshAttachedMediaAssetIDs()`) actually correct?**
  _`LyricSlide` has 31 INFERRED edges - model-reasoned connections that need verification._
- **Should `SlideTransitionTextContainer` be split into smaller, more focused modules?**
  _Cohesion score 0.05901639344262295 - nodes in this community are weakly interconnected._