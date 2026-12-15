# Graph Report - LvoqShow  (2026-12-15)

## Corpus Check
- 179 files · ~94,434 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 14 file(s) not represented in the graph (top: .xml 3, (none) 2, .xcstrings 2)

## Summary
- 3564 nodes · 8572 edges · 192 communities (135 shown, 57 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 683 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `e4ee888a`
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
- LyricTheme
- AppViewModel
- ExternalDisplaySceneCoordinator
- Treatment
- Bible
- SequentialWordTransitionModifier
- TestError
- SimplePlaySyncDisplayState
- AppTourStep
- TextAnimationEditorSection
- VideoPlaybackController
- SwiftUI
- Equatable
- PlaylistEditorSheet
- .normalize
- AppTour
- CodingKeys
- TextFrameGeometry
- AdaptivePresentationText
- .scaleToFit
- TextAnimationTarget
- TypewriterRevealText
- String
- Handle
- Equatable
- Sendable
- LoopingVideoBackgroundRepresentable
- CaseIterable
- ProbeView
- GlobalStyleEditorContent
- ThemeMiniPreview
- TextEffectUniforms
- IOSLyricSourceSelectionScroller
- LibraryPlaylist
- GlassIconButton
- LyricsLibraryPanelView
- CodingKeys
- content
- View
- MetalTextEffectRenderer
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
- String
- .measureSingleLine
- ClearerAnchorView
- Identifiable
- .init
- BackgroundFitToolbar
- TextStyle
- MainView
- Source
- YouTubePlaybackController
- PlaylistMediaPreview
- .shadowColor
- Kind
- SlideGridView
- CodingKeys
- CodingKeys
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
- Tier
- PlaylistPickerSheet
- PresentationFontPickerSheet
- DefaultBackgroundMeshStyle
- ThemeSavePromptSheet
- ParsedSlideText
- PlaylistGlassModal.swift
- .referenceHints
- PlayerLayerView
- ViewModifier
- MediaSectionKind
- ThemePrompt
- CodingKey
- MediaAsset
- RichTextSlide
- SlideTextStyle
- .text
- GlobalStyleEditorView
- BibleSlideGridView
- LyricImportParser
- VideoPlaybackMode
- GlassCircleIcon
- PresentationFontFamily
- PlaylistFilterBar
- .readImportPayload
- PresentationPreviewView
- BlurredBackgroundLayer
- ProPresenterPresentationParser
- AppLocale
- VideoAssetMetadataLoader
- PresentationTextHorizontalAlignment
- Image
- AppSettings
- LyricImportError
- CLAUDE.md
- .claude/CLAUDE.md
- LyricSlideLivePreview
- .inflateDeflate
- ExternalDisplayInfo
- CodingKeys
- CodableColor
- Common
- PresentationVideoControls
- PresentationFontWeight
- TransitionSpeedControl
- Codable
- String
- SlideWorkspaceMissingMediaTile
- LvoqShowApp
- SlideTextFrame
- .text
- .dismissIfNeeded
- .showPresentation
- YouTubeThumbnailView
- MediaThumbnailView
- .init
- CharacterSet
- BibleVersionDisplayFormatter
- Foundation
- Edition
- BibleThemeQuickPicker
- LyricEditorSlideRail
- CodingKeys
- WorkspaceMediaBundle
- ProPresenterPresentationParserTests
- .encode
- PresentationBackgroundPreference
- BiblePresentationSheet
- LyricEditorHeaderBar
- Orientation
- LyricSlideTag
- MediaLibraryLayout
- .makeSlides
- SlideStyleControlsView
- PresentationBackgroundLayer
- MacWindowConfigurator

## God Nodes (most connected - your core abstractions)
1. `AppViewModel` - 251 edges
2. `LyricSlide` - 93 edges
3. `TextAnimationKind` - 81 edges
4. `LyricEditorView` - 70 edges
5. `SlideAnimationProfile` - 69 edges
6. `Image` - 67 edges
7. `ExternalDisplayManager` - 51 edges
8. `PresentationTextConfiguration` - 49 edges
9. `GlobalStyleEditorContent` - 49 edges
10. `AnimatedPresentationText` - 48 edges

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

## Communities (192 total, 57 thin omitted)

### Community 0 - "PresentationTextConfiguration"
Cohesion: 0.12
Nodes (6): PresentationTextConfiguration, .contentAlignment, SlideTextStyle, .emptyLinePlaceholder, .resolvedConfiguration, TextFrameGeometryTests

### Community 1 - "LyricSlide"
Cohesion: 0.09
Nodes (6): LyricSlide, LyricSlideMetadataPreservation, KineticTypographyDirectorTests, .aliveLyric, .longLine, .verse

### Community 2 - "SlideTransitionTextContainer"
Cohesion: 0.10
Nodes (13): LyricPlaySyncServer, State, failed, ready, starting, stopped, LyricPlaySyncTransportError, emptyResponse (+5 more)

### Community 3 - "Entry"
Cohesion: 0.30
Nodes (6): LocalImageCache, BoxedEntry, CacheKey, Entry, .body, .body

### Community 4 - "TextFrameEditorCanvas"
Cohesion: 0.13
Nodes (9): TextFrameEditorCanvas, .editGesture, .guideColor, Interaction, move, resize, .screenScale, .selectionChrome (+1 more)

### Community 5 - "LyricEditorView"
Cohesion: 0.05
Nodes (33): LyricEditorNavigationOption, .id, lyrics, .systemImage, .title, typography, LyricEditorLifecycleModifier, .importErrorPresented (+25 more)

### Community 7 - "LyricTheme"
Cohesion: 0.12
Nodes (5): LyricTheme, ThemeRepository, ThemeRepositoryProtocol, .recentBibleThemes, .previewText

### Community 8 - "AppViewModel"
Cohesion: 0.04
Nodes (33): AppViewModel, .airSignature, .bibleSlides, .canRestoreImportedSlideBackground, .canRestoreSlideBackgroundCue, .hasControllableVideoBackgroundSelected, .hasCustomBackgroundSelected, .hasVideoBackgroundSelected (+25 more)

### Community 10 - "Treatment"
Cohesion: 0.05
Nodes (36): LyricMotionMood, .displayName, slow, upbeat, TypographyComposition, contrast, flow, marquee (+28 more)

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
Cohesion: 0.11
Nodes (17): .slideGridHeader, SimplePlayConnectionIndicator, .body, .shouldAnimateGlow, SimplePlayConnectionInfoSheet, .body, .state, .statusFooter (+9 more)

### Community 16 - "AppTourStep"
Cohesion: 0.05
Nodes (32): AppTourAnchorID, bible, clear, display, effects, lyrics, media, preview (+24 more)

### Community 17 - "TextAnimationEditorSection"
Cohesion: 0.13
Nodes (13): TextAnimationEditorSection, .activeEffectKind, .activeTransitionKind, .body, .effectAssignmentControls, .previewWordCount, .proEffectSection, .proScopeShortcutRow (+5 more)

### Community 19 - "SwiftUI"
Cohesion: 0.14
Nodes (11): AppKit, AVFoundation, AVKit, GlassMorphAnimation, EnvironmentValues, .workspaceCompactLayout, WorkspaceDevice, .isPad (+3 more)

### Community 20 - "Equatable"
Cohesion: 0.19
Nodes (6): BibleXMLParser, BibleXMLParserError, .errorDescription, invalidFormat, parseFailed, ParserDelegate

### Community 21 - "PlaylistEditorSheet"
Cohesion: 0.13
Nodes (9): LyricGradient, PlaylistEditorSheet, .allItemIDs, .availableItems, .availableSearchPlaceholder, .body, .resolvedPlaylist, .showsMediaPreview (+1 more)

### Community 23 - "AppTour"
Cohesion: 0.12
Nodes (31): AppTour, .bibleBody, .bibleHighlight, .bibleTitle, .clearBody, .clearHighlight, .clearTitle, .displayBody (+23 more)

### Community 24 - "CodingKeys"
Cohesion: 0.18
Nodes (11): CodingKeys, effectAssignments, effectFallback, effectIntensity, effectSpeed, fallbackAnimation, transitionAssignments, transitionIntensity (+3 more)

### Community 25 - "TextFrameGeometry"
Cohesion: 0.20
Nodes (7): TextFrameGeometry, Guide, .id, Metrics, .boxRect, ResizeDraft, SnapCandidate

### Community 26 - "AdaptivePresentationText"
Cohesion: 0.07
Nodes (22): .body, AdaptivePresentationText, .body, .lines, .body, EditorAdaptivePresentationText, .body, .displayText (+14 more)

### Community 27 - ".scaleToFit"
Cohesion: 0.15
Nodes (8): PresentationLayout, .presentationLayoutCanvasSize, .canvasAspectRatio, .canvasSize, StickyPreviewEditorLayout, .body, .previewSection, .stickyBackground

### Community 28 - "TextAnimationTarget"
Cohesion: 0.09
Nodes (17): SlideAnimationProfile, assignments, .hasAnimations, .hasPersistentEffects, .hasProPersistentEffects, .hasTransition, .preferredEffectSelectionTarget, .preferredTransitionSelectionTarget (+9 more)

### Community 29 - "TypewriterRevealText"
Cohesion: 0.21
Nodes (7): TypewriterRevealText, .body, .cursorVisible, .visibleCharacterCount, TypewriterTransitionModifier, .animatableData, View

### Community 30 - "String"
Cohesion: 0.14
Nodes (9): PendingLyricMediaLinks, ProPresenterImportOptions, ProPresenterImportProgress, Phase, lyrics, media, ProPresenterPlaylistImporter, LoadedPresentation (+1 more)

### Community 31 - "Handle"
Cohesion: 0.12
Nodes (16): Handle, .accessibilityName, bottom, bottomLeading, bottomTrailing, .id, leading, .resizeMode (+8 more)

### Community 32 - "Equatable"
Cohesion: 0.13
Nodes (16): BibleBookIndex, BibleChapterIndex, .verseCount, BiblePresentationSettings, BiblePresentationSlide, BibleReadingSession, .canGoPreviousInStrip, .previewSlide (+8 more)

### Community 33 - "Sendable"
Cohesion: 0.13
Nodes (17): LinkSectionCommand, LyricAirSnapshot, LyricPlaySync, LyricPlaySyncMediaKind, image, video, LyricPlaySyncMessage, LyricSlideCatalog (+9 more)

### Community 34 - "LoopingVideoBackgroundRepresentable"
Cohesion: 0.10
Nodes (8): VideoSeekRequest, VideoProgressReporter, LoopingVideoBackground, .body, LoopingVideoBackgroundRepresentable, Coordinator, LoopingVideoPlayerView, VideoPlayerConfigurator

### Community 35 - "CaseIterable"
Cohesion: 0.16
Nodes (9): AnimationApplyScope, allSlides, currentSlide, .id, .label, SlideTransitionState, .showsPersistentEffects, SlideTransitionTiming (+1 more)

### Community 36 - "ProbeView"
Cohesion: 0.12
Nodes (14): ConfigurableDefaultGradientView, .body, .scheme, DefaultBackgroundMeshView, .body, DefaultBackgroundPhoto, .body, IOSWindowAppearanceProbe (+6 more)

### Community 37 - "GlobalStyleEditorContent"
Cohesion: 0.08
Nodes (18): GlobalStyleEditorContent, .animationProfileBinding, .body, .currentSlide, .displayedAnimationProfile, .displayedTypographyDirection, .editsSharedStyle, .lyricDefaultAnimationBinding (+10 more)

### Community 38 - "ThemeMiniPreview"
Cohesion: 0.14
Nodes (15): ThemeGalleryView, .body, ThemeMiniPreview, .body, ThemePickerCard, .body, ThemePickerMenu, .body (+7 more)

### Community 39 - "TextEffectUniforms"
Cohesion: 0.13
Nodes (10): lyricTextFragment(), lyricTextVertex(), TextEffectUniforms, chromaticStrength, glitchStrength, glowStrength, scanlineStrength, time (+2 more)

### Community 40 - "IOSLyricSourceSelectionScroller"
Cohesion: 0.14
Nodes (7): IOSLyricSourceSelectionScroller, Coordinator, .lyricSourcePane, LyricSourceSelectionScroller, .body, MacLyricSourceSelectionScroller, Coordinator

### Community 41 - "LibraryPlaylist"
Cohesion: 0.08
Nodes (18): LibraryPlaylist, LibraryPlaylistKind, .allItemsTitle, .emptyGroupMessage, image, lyric, .playlistsTitle, .systemImage (+10 more)

### Community 42 - "GlassIconButton"
Cohesion: 0.15
Nodes (9): .body, GlassCapsuleToolbar, .body, GlassIconButton, .body, .foregroundColor, Action, GlassToolbarIconStyle (+1 more)

### Community 44 - "LyricsLibraryPanelView"
Cohesion: 0.13
Nodes (10): Layout, .trailingControlInset, LyricCardView, .footerShape, .overflowActions, LyricsLibraryPanelView, .deleteAlertBinding, .filteredLyrics (+2 more)

### Community 45 - "CodingKeys"
Cohesion: 0.11
Nodes (18): CodingKeys, attachedMediaAssetIDs, colorSeed, createdAt, defaultBackgroundMediaAssetID, id, importedDefaultBackgroundMediaAssetID, language (+10 more)

### Community 46 - "content"
Cohesion: 0.15
Nodes (10): content, .body, .body, GlassPanel, .body, .panelShape, .body, .body (+2 more)

### Community 47 - "View"
Cohesion: 0.17
Nodes (10): AnimatedPresentationText, .allowsEffectTimelineUpdates, .animatedBody, .kineticWords, .proRenderQuality, .shouldRenderAnimatedContent, .shouldRunEffectTimeline, .widthFill (+2 more)

### Community 49 - "LyricEditor"
Cohesion: 0.16
Nodes (24): LyricEditor, .artist, .artistPlaceholder, .customSlide, .customStyle, .editTitle, .emptySlide, .importError (+16 more)

### Community 50 - "TextAnimationStylePreset"
Cohesion: 0.18
Nodes (5): TextAnimationStylePreset, .localizedName, .localizedSubtitle, TextAnimationPresetPicker, .body

### Community 51 - "SlideWorkspaceMediaTile"
Cohesion: 0.21
Nodes (7): SlideWorkspaceMediaThumbnailImage, SlideWorkspaceMediaTile, .body, .kindIcon, .kindLabel, .mediaPreview, SlideWorkspaceMediaVideoThumbnail

### Community 52 - ".referenceHints"
Cohesion: 0.18
Nodes (6): BibleBookCatalog, BibleBookInfo, .id, .localizedName, BibleSearchIndex, BibleSearchIndexEntry

### Community 53 - "DefaultBackgroundPreset"
Cohesion: 0.17
Nodes (9): DefaultBackgroundPreset, daylightWaves, .id, .isAdaptive, .label, meshWaves, morningHaze, twilightWaves (+1 more)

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
Nodes (47): TextAnimationKind, assemble, .basicCases, blink, blinkSemiRotate, bounce, chromaticShift, echoTrail (+39 more)

### Community 60 - "String"
Cohesion: 0.17
Nodes (6): ProPresenterZipEntry, ProPresenterZipReader, CentralDirectoryRecord, EndOfCentralDirectory, Zip64EndOfCentralDirectory, Zip64ExtraField

### Community 61 - "SlideDetailEditorView"
Cohesion: 0.16
Nodes (6): SlideDetailEditorView, .activeStyle, .animationProfileBinding, .body, .previewAnimationProfile, .resolvedStyleForWordSizing

### Community 62 - "String"
Cohesion: 0.14
Nodes (7): LibrarySearch, LyricDocument, .searchableText, MediaAsset, LibrarySearchHighlight, HighlightedSearchSnippetText, .body

### Community 64 - "ClearerAnchorView"
Cohesion: 0.23
Nodes (3): NavigationSplitViewBackgroundClearer, ClearerAnchorView, View

### Community 65 - "Identifiable"
Cohesion: 0.13
Nodes (6): BibleVersionManifest, BibleVersionRepository, .importableContentTypes, BibleVersionRepositoryProtocol, String, .nilIfEmpty

### Community 66 - ".init"
Cohesion: 0.19
Nodes (8): BoxFitSizePreferenceKey, ScaledToFitBoxModifier, .scaleAmount, ScaledToFitWidthModifier, .fittedSize, .scaleAmount, View, WidthFitSizePreferenceKey

### Community 67 - "BackgroundFitToolbar"
Cohesion: 0.10
Nodes (21): BackgroundContentMode, auto, fill, fit, .id, .label, landscape, portrait (+13 more)

### Community 68 - "TextStyle"
Cohesion: 0.32
Nodes (11): TextStyle, .alignBottom, .alignCenter, .alignLeft, .alignMiddle, .alignRight, .alignTop, .weightBold (+3 more)

### Community 69 - "MainView"
Cohesion: 0.15
Nodes (9): ContentView, .body, MainView, .adaptiveWorkspace, .iPadPortraitWorkspace, .iPhoneLandscapeWorkspace, .iPhonePortraitPrompt, WorkspaceLayout (+1 more)

### Community 70 - "Source"
Cohesion: 0.40
Nodes (5): Source, liveContainer, liveWindow, sceneCoordinateSpace, screenBounds

### Community 71 - "YouTubePlaybackController"
Cohesion: 0.06
Nodes (22): ResolvedBackgroundContentMode, fill, fit, YouTubeMetadataLoader, OEmbedResponse, YouTubePlaybackController, .resolvedMode, YouTubeEmbedBackgroundView (+14 more)

### Community 72 - "PlaylistMediaPreview"
Cohesion: 0.33
Nodes (5): PlaylistImagePreview, PlaylistMediaPreview, .body, PlaylistVideoPreview, .body

### Community 73 - ".shadowColor"
Cohesion: 0.27
Nodes (5): .body, GlassControlChrome, .expandedSearchField, .themeNameField, .body

### Community 74 - "Kind"
Cohesion: 0.33
Nodes (6): Kind, blank, lowerThirdLabel, lyrics, mediaFile, other

### Community 75 - "SlideGridView"
Cohesion: 0.10
Nodes (12): SlideGridView, .slideZoomControl, .thumbnailWidth, .workspaceHasTimelineContent, SlideThumbnailView, .body, .textInset, .thumbnailScale (+4 more)

### Community 76 - "CodingKeys"
Cohesion: 0.33
Nodes (6): CodingKeys, assetID, hideLyrics, kind, projectID, sectionID

### Community 77 - "CodingKeys"
Cohesion: 0.40
Nodes (5): CodingKeys, centerX, centerY, isCustomPlacement, widthRatio

### Community 78 - ".body"
Cohesion: 0.20
Nodes (9): .header, CenterPanelView, .body, .slideGridSection, WorkspaceDisplayToolbar, .displayButtonAccessibilityLabel, .iPadPortraitDetailWorkspace, .iPhoneLandscapeDetailWorkspace (+1 more)

### Community 79 - "PresentationFontDesign"
Cohesion: 0.18
Nodes (8): LyricEditorLaunch, PresentationFontDesign, `default`, .id, .label, monospaced, rounded, serif

### Community 80 - "BibleXMLDocumentPicker"
Cohesion: 0.09
Nodes (8): MacFileImportPanel, BibleImportPresentation, BibleImportRootModifier, BibleXMLDocumentPicker, Coordinator, UIViewController, View, UniformTypeIdentifiers

### Community 81 - "MetalTextEffectRepresentable"
Cohesion: 0.12
Nodes (10): MetalTextEffectParameters, .isActive, TextEffectUniformsMetal, MetalTextEffectSupport, MetalTextEffectContainer, .body, MetalTextEffectRepresentable, ContainerView (+2 more)

### Community 82 - ".loadInitialData"
Cohesion: 0.24
Nodes (3): LyricRepository, .storageDirectoryURL, LyricRepositoryProtocol

### Community 84 - "PresentationAnimationQuality"
Cohesion: 0.22
Nodes (7): PresentationAnimationQuality, .effectFrameInterval, live, preview, ProTextRenderQuality, live, preview

### Community 85 - "CodingKeys"
Cohesion: 0.14
Nodes (14): CodingKeys, animationProfile, backgroundMediaAssetID, id, importedBackgroundMediaAssetID, order, proPresenterLabel, simplePlaySectionID (+6 more)

### Community 86 - "LibraryMorphSearchHeader"
Cohesion: 0.10
Nodes (18): Layout, LibraryMorphSearchHeader, .body, .collapsedSearchButton, .controlSize, .isSearchActive, .localizedPlaceholder, .localizedTitle (+10 more)

### Community 87 - "ZipError"
Cohesion: 0.17
Nodes (11): ImportError, emptyPlaylist, .errorDescription, missingIndex, ZipError, entryTooLarge, .errorDescription, invalidArchive (+3 more)

### Community 88 - "LyricPlaySyncMessageKind"
Cohesion: 0.13
Nodes (15): LyricPlaySyncMessageKind, airFrame, catalogRequest, catalogResponse, error, linkSection, linkSectionAck, mediaCatalogRequest (+7 more)

### Community 89 - "ArtDirection"
Cohesion: 0.19
Nodes (12): ArtDirection, .cancel, .customStyleNote, .generateHelp, .inspectEmpty, .inspectHelp, .joyful, .moodMessage (+4 more)

### Community 90 - "Tier"
Cohesion: 0.24
Nodes (5): LocalImageDecoder, Tier, .maxPixelSize, presentation, thumbnail

### Community 91 - "PlaylistPickerSheet"
Cohesion: 0.14
Nodes (9): PlaylistPickerSheet, .createPlaylistCard, .filteredPlaylists, .importErrorBinding, .importSuccessBinding, .isSearching, .lyricsOnlyImportBinding, .proPresenterAllowedTypes (+1 more)

### Community 92 - "PresentationFontPickerSheet"
Cohesion: 0.28
Nodes (6): PresentationFontPicker, .body, PresentationFontPickerMetrics, PresentationFontPickerSheet, .body, .body

### Community 93 - "DefaultBackgroundMeshStyle"
Cohesion: 0.20
Nodes (7): DefaultBackgroundMeshStyle, .colors, daylightWaves, morningHaze, twilightWaves, violetDusk, .wavePoints

### Community 94 - "ThemeSavePromptSheet"
Cohesion: 0.25
Nodes (3): ThemeSavePromptSheet, .header, .trimmedThemeName

### Community 95 - "ParsedSlideText"
Cohesion: 0.13
Nodes (8): ParsedSlideText, .isEmpty, .totalWordCount, SlideTextTokenizer, TextAnimationSelectionResolver, .wordCount, .parsedSampleText, .scopeTargets

### Community 96 - "PlaylistGlassModal.swift"
Cohesion: 0.09
Nodes (23): .body, PlaylistGlassColumn, .body, PlaylistGlassEmptyState, .body, PlaylistGlassNameField, .body, PlaylistGlassRowButton (+15 more)

### Community 98 - "PlayerLayerView"
Cohesion: 0.12
Nodes (7): AVPlayerLayerRepresentable, PlayerLayerView, .layerClass, .playerLayer, AVPlayerLayerView, .body, AVPlayerViewRepresentable

### Community 100 - "MediaSectionKind"
Cohesion: 0.24
Nodes (6): MediaLibraryExpandedOverlay, MediaSectionFramesKey, .defaultValue, MediaSectionKind, images, videos

### Community 101 - "ThemePrompt"
Cohesion: 0.17
Nodes (16): L10n, App, .displayName, Main, .rotateIPhoneBody, .rotateIPhoneTitle, ThemePrompt, .defaultName (+8 more)

### Community 102 - "CodingKey"
Cohesion: 0.40
Nodes (4): CodingKeys, defaultAnimationProfile, defaultStyle, name

### Community 103 - "MediaAsset"
Cohesion: 0.07
Nodes (17): .index, MediaAsset, .listLabel, MediaAssetKind, image, video, MediaIndexEntry, MediaRepository (+9 more)

### Community 106 - ".text"
Cohesion: 0.09
Nodes (22): Settings, .bibleCitationDragHelp, .bibleCitationFooter, .bibleCitationReset, .bibleCitationSection, .bibleCitationToggle, .languageFooter, .languageSection (+14 more)

### Community 107 - "GlobalStyleEditorView"
Cohesion: 0.31
Nodes (3): GlobalStyleEditorView, .body, .hasStyleChanges

### Community 108 - "BibleSlideGridView"
Cohesion: 0.14
Nodes (9): BibleSlideGridView, .body, .slideCounterLabel, .thumbnailWidth, BibleSlideThumbnailView, .borderColor, .borderWidth, .textConfiguration (+1 more)

### Community 109 - "LyricImportParser"
Cohesion: 0.16
Nodes (6): LyricStyleProfile, LyricImportParser, ParsedSections, LyricImportResult, LyricSectionParseResult, MarkdownLyricParser

### Community 110 - "VideoPlaybackMode"
Cohesion: 0.12
Nodes (10): VideoPlaybackMode, loop, .loopsVideo, playOnce, .toggled, .presentationToolbar, Constants, PresentationActionsToolbar (+2 more)

### Community 111 - "GlassCircleIcon"
Cohesion: 0.13
Nodes (11): GlassCircleIcon, GlassControlBorderModifier, .body, GlassToolbarIconSize, .frameSize, .iconFont, prominent, regular (+3 more)

### Community 112 - "PresentationFontFamily"
Cohesion: 0.09
Nodes (21): PresentationFontFamily, americanTypewriter, arial, avenirNext, baskerville, courierNew, didot, futura (+13 more)

### Community 113 - "PlaylistFilterBar"
Cohesion: 0.25
Nodes (4): PlaylistFilterBar, .body, .selectedPlaylist, .body

### Community 115 - "PresentationPreviewView"
Cohesion: 0.08
Nodes (20): DefaultBackgroundSettings, PresentationState, BibleCitationDragSpace, BiblePresentationFooterView, .body, .citation, .dragGesture, PresentationContentView (+12 more)

### Community 116 - "BlurredBackgroundLayer"
Cohesion: 0.23
Nodes (6): .body, BlurredBackgroundLayer, BlurredBackgroundModifier, View, DefaultBackgroundPreviewCard, .body

### Community 117 - "ProPresenterPresentationParser"
Cohesion: 0.20
Nodes (5): ProPresenterParsedPresentation, .hasImportableContent, ProPresenterPresentationCue, .displayName, ProPresenterPresentationParser

### Community 118 - "AppLocale"
Cohesion: 0.17
Nodes (9): AppLocale, english, .id, .languageCode, .localizedName, portuguese, spanish, AppLocaleCatalog (+1 more)

### Community 119 - "VideoAssetMetadataLoader"
Cohesion: 0.21
Nodes (3): VideoAssetMetadataLoader, Metadata, VideoDurationFormatter

### Community 120 - "PresentationTextHorizontalAlignment"
Cohesion: 0.09
Nodes (16): Alignment, PresentationTextHorizontalAlignment, center, .id, .label, leading, .swiftUI, .textAlignment (+8 more)

### Community 121 - "Image"
Cohesion: 0.33
Nodes (6): LocalFileImageBackground, .body, .body, Image, .body, .body

### Community 122 - "AppSettings"
Cohesion: 0.40
Nodes (4): AppSettings, BibleCitationPlacement, .isStandard, PresentationTextSettings

### Community 123 - "LyricImportError"
Cohesion: 0.40
Nodes (5): LyricImportError, empty, .errorDescription, notText, unsupportedContent

### Community 128 - "LyricSlideLivePreview"
Cohesion: 0.05
Nodes (27): LyricPreviewBackgroundStyle, borderOnly, settingsDefault, LyricSlideLivePreview, .artDirectionOverlay, .body, .compactCanvasPreview, .compactHeight (+19 more)

### Community 132 - "ExternalDisplayInfo"
Cohesion: 0.14
Nodes (5): ExternalDisplayInfo, .resolutionDescription, DisplayInfoSheet, .body, .statusDescription

### Community 133 - "CodingKeys"
Cohesion: 0.29
Nodes (7): CodingKeys, linkedSectionID, order, preview, slideID, tag, text

### Community 135 - "Common"
Cohesion: 0.70
Nodes (4): Common, .cancel, .ok, .save

### Community 136 - "PresentationVideoControls"
Cohesion: 0.28
Nodes (6): .body, PresentationVideoControls, .activeDuration, .displayedCurrentTime, .sliderBinding, .usesYouTubePlayback

### Community 137 - "PresentationFontWeight"
Cohesion: 0.13
Nodes (10): PresentationFontWeight, bold, .id, .label, medium, regular, semibold, .nsWeight (+2 more)

### Community 138 - "TransitionSpeedControl"
Cohesion: 0.20
Nodes (4): .defaultTransitionControls, TransitionSpeedControl, .body, .durationLabel

### Community 139 - "Codable"
Cohesion: 0.57
Nodes (3): LineTypographyTreatment, SlideTypographyDirection, WordTypographyPose

### Community 140 - "String"
Cohesion: 0.08
Nodes (15): PhotosPickerDisplayNameResolver, ProPresenterImportSummary, .selectedVideoItems, DocPresentationCue, PickedImageFile, .transferRepresentation, PickedVideoFile, .transferRepresentation (+7 more)

### Community 144 - ".text"
Cohesion: 0.16
Nodes (7): AppLocaleEnvironmentModifier, AppLocalization, .environmentLocale, .resolvedLocale, Bundle, View, ObjectiveC

### Community 146 - ".showPresentation"
Cohesion: 0.10
Nodes (6): ExternalPresentationWindow, .canBecomeKey, .canBecomeMain, ExternalPresentationContainerViewController, ExternalPresentationView, .body

### Community 148 - "MediaThumbnailView"
Cohesion: 0.08
Nodes (33): ClipboardLinkReader, .string, ImageLibrarySection, .isPlaylistFiltered, LocalFileThumbnailImage, LocalFileVideoThumbnail, MediaImportContentTypes, .videosAndAudio (+25 more)

### Community 152 - "BibleVersionDisplayFormatter"
Cohesion: 0.20
Nodes (5): BibleVersionDisplayFormatter, .prettyDisplayName, String, .nilIfEmpty, LvoqShowTests

### Community 153 - "Foundation"
Cohesion: 0.08
Nodes (12): CoreGraphics, Foundation, ImageIO, LvoqShow, AppBranding, .displayName, AppTourStore, .hasCompleted (+4 more)

### Community 154 - "Edition"
Cohesion: 0.24
Nodes (4): BundledBibleCatalog, Edition, .bundleURL, .preferredLanguageCode

### Community 156 - "BibleThemeQuickPicker"
Cohesion: 0.28
Nodes (4): BibleThemeQuickPicker, .body, BibleTransitionStyleSection, .body

### Community 171 - "LyricEditorSlideRail"
Cohesion: 0.12
Nodes (12): tagStyles, LyricEditorSlideRail, .body, .emptyState, .header, .marksCustomStyle, .refreshID, .rows (+4 more)

### Community 174 - "CodingKeys"
Cohesion: 0.10
Nodes (21): CodingKeys, fontDesign, fontFamily, fontWeight, horizontalAlignment, horizontalPaddingRatio, isAdaptiveScalingEnabled, lineSpacing (+13 more)

### Community 175 - "WorkspaceMediaBundle"
Cohesion: 0.29
Nodes (3): WorkspaceMediaBundle, .isEmpty, .totalCount

### Community 178 - "PresentationBackgroundPreference"
Cohesion: 0.33
Nodes (4): PresentationBackgroundPreference, followSlideCue, manual, none

### Community 182 - "BiblePresentationSheet"
Cohesion: 0.09
Nodes (16): BiblePresentationSheet, .availableVerseCount, .body, .indexedVerses, .languageFilterMenu, .manualPassageCard, .manualReferencePreview, .noVersesMessage (+8 more)

### Community 183 - "LyricEditorHeaderBar"
Cohesion: 0.20
Nodes (10): LyricEditorChrome, LyricEditorHeaderBar, .body, LyricEditorHeaderButton, LyricEditorNavRow, .body, MacLyricEditorHeaderChrome, .body (+2 more)

### Community 184 - "Orientation"
Cohesion: 0.67
Nodes (3): Orientation, horizontal, vertical

### Community 187 - "LyricSlideTag"
Cohesion: 0.08
Nodes (25): LyricSectionSource, LyricLanguage, .displayName, english, .id, spanish, unknown, LyricSlideTag (+17 more)

### Community 191 - "MediaLibraryLayout"
Cohesion: 0.19
Nodes (5): MediaLibraryLayout, .expandedGridColumns, .overlayPopTransition, .overlayScrimTransition, .expandedThumbSize

### Community 197 - "SlideStyleControlsView"
Cohesion: 0.13
Nodes (9): WordFontSizeOverride, WordFontSizeResolver, SlideStyleControlsView, .fontSizeBinding, .horizontalMarginBinding, .layoutControls, .shadowControls, .verticalMarginBinding (+1 more)

### Community 215 - "PresentationBackgroundLayer"
Cohesion: 0.10
Nodes (14): PresentationBackground, .isYouTube, AppBackgroundAnimation, .transition, AppBackgroundView, .body, .layerIdentity, .shellBackground (+6 more)

## Knowledge Gaps
- **659 isolated node(s):** `ObjectiveC`, `.resolvedLocale`, `.environmentLocale`, `lyric`, `image` (+654 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1068 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **57 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AppViewModel` connect `AppViewModel` to `LyricSlide`, `SlideTransitionTextContainer`, `LyricEditorView`, `LyricTheme`, `PresentationVideoControls`, `Treatment`, `String`, `LvoqShowApp`, `MediaAsset`, `SimplePlaySyncDisplayState`, `.showPresentation`, `VideoPlaybackController`, `MediaThumbnailView`, `PlaylistEditorSheet`, `.init`, `.normalize`, `.scaleToFit`, `String`, `Equatable`, `Sendable`, `GlobalStyleEditorContent`, `LibraryPlaylist`, `GlassIconButton`, `LyricsLibraryPanelView`, `PresentationBackgroundPreference`, `.referenceHints`, `BiblePresentationSheet`, `.showPresentation`, `BibleVersionIndex`, `LyricSlideTag`, `Identifiable`, `MainView`, `YouTubePlaybackController`, `SlideGridView`, `.body`, `PresentationFontDesign`, `BibleXMLDocumentPicker`, `MetalTextEffectRepresentable`, `.loadInitialData`, `PresentationBackgroundLayer`, `PlaylistPickerSheet`, `.referenceHints`, `MediaAsset`, `.text`, `GlobalStyleEditorView`, `BibleSlideGridView`, `LyricImportParser`, `VideoPlaybackMode`, `PlaylistFilterBar`, `PresentationPreviewView`?**
  _High betweenness centrality (0.220) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `AppViewModel` (e.g. with `.body` and `LvoqShowApp`) actually correct?**
  _`AppViewModel` has 21 INFERRED edges - model-reasoned connections that need verification._
- **What connects `ObjectiveC`, `.resolvedLocale`, `.environmentLocale` to the rest of the system?**
  _659 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `PresentationTextConfiguration` be split into smaller, more focused modules?**
  _Cohesion score 0.11956521739130435 - nodes in this community are weakly interconnected._
- **Why does `Foundation` connect `Foundation` to `.inflateDeflate`, `SlideTransitionTextContainer`, `ExternalDisplayInfo`, `LyricTheme`, `ExternalDisplaySceneCoordinator`, `Treatment`, `Codable`, `String`, `.text`, `AppTourStep`, `SwiftUI`, `Equatable`, `.normalize`, `.init`, `BibleVersionDisplayFormatter`, `CharacterSet`, `Edition`, `String`, `Equatable`, `Sendable`, `CaseIterable`, `LibraryPlaylist`, `WorkspaceMediaBundle`, `PresentationBackgroundPreference`, `TextAnimationStylePreset`, `.referenceHints`, `LyricDocument`, `TextAnimationKind`, `LyricSlideTag`, `String`, `String`, `Identifiable`, `SlideStyleControlsView`, `YouTubePlaybackController`, `PresentationFontDesign`, `.loadInitialData`, `.displayText`, `PresentationAnimationQuality`, `PresentationBackgroundLayer`, `ParsedSlideText`, `.referenceHints`, `ThemePrompt`, `MediaAsset`, `RichTextSlide`, `LyricImportParser`, `VideoPlaybackMode`, `PresentationPreviewView`, `ProPresenterPresentationParser`, `AppLocale`, `PresentationTextHorizontalAlignment`, `AppSettings`?**
  _High betweenness centrality (0.079) - this node is a cross-community bridge._
- **Are the 31 inferred relationships involving `LyricSlide` (e.g. with `.rebuildAttachedMediaAssetIDs()` and `.refreshAttachedMediaAssetIDs()`) actually correct?**
  _`LyricSlide` has 31 INFERRED edges - model-reasoned connections that need verification._
- **Should `LyricSlide` be split into smaller, more focused modules?**
  _Cohesion score 0.09393939393939393 - nodes in this community are weakly interconnected._