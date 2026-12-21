# Graph Report - LvoqShow  (2026-12-21)

## Corpus Check
- 187 files · ~98,993 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 14 file(s) not represented in the graph (top: .xml 3, (none) 2, .xcstrings 2)

## Summary
- 3631 nodes · 8821 edges · 167 communities (134 shown, 33 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 734 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `73afb7e2`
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
- .videoID
- AppViewModel
- ExternalDisplaySceneCoordinator
- Treatment
- Bible
- SequentialWordTransitionModifier
- TestError
- LyricSectionSource
- .expandedVideosOverlay
- AppTourStep
- TextAnimationEditorSection
- VideoPlaybackController
- SwiftUI
- .linearGradient
- SlideGridView
- AppTour
- TextAnimationTarget
- TextFrameGeometry
- AdaptivePresentationText
- .scaleToFit
- LyricEditorChrome.swift
- AppLocalization
- String
- Handle
- GlassPanel.swift
- Sendable
- BackgroundContentMode
- DefaultBackgroundMeshStyle
- ProbeView
- GlobalStyleEditorContent
- LyricTheme
- TextEffectUniforms
- IOSLyricSourceSelectionScroller
- LibraryPlaylist
- .normalize
- SettingsSheet
- LyricDocument
- CodingKeys
- CodableColor
- View
- BiblePresentationSlide
- LyricEditor
- TextAnimationStylePreset
- SlideWorkspaceMediaTile
- .referenceHints
- Identifiable
- DefaultBackgroundFilePhoto
- LyrioraUITests
- .showPresentation
- TextAnimationKind
- .parse
- ProTextSegmentView
- String
- SlideDetailEditorView
- GlobalStyleEditorView
- LyricEditorSlideRail
- .measureSingleLine
- Identifiable
- .init
- TypewriterRevealText
- TextStyle
- MainView
- Source
- PresentationTextHorizontalAlignment
- PresentationPreviewView
- BibleBookInfo
- BackgroundFitToolbar
- SimplePlaySyncDisplayState
- TextStyleSlidePreviewNavigator
- CodingKeys
- BibleVersionIndex
- Identifiable
- BibleXMLDocumentPicker
- TextAnimationTarget
- PlaylistPickerSheet
- BackgroundContentMode
- PresentationAnimationQuality
- CodingKeys
- LibraryMorphSearchHeader
- Recipe
- LyricPlaySyncMessageKind
- ArtDirection
- PlaylistRepository
- LyricMotionMood
- .importProPresenterPlaylist
- MetalTextEffectRenderer
- .parse
- ParsedSlideText
- PlaylistGlassModal.swift
- AppTourStore
- PlayerLayerView
- CodingKeys
- ViewModifier
- ThemePrompt
- GlassIconButton
- MediaAsset
- content
- CodableColor
- PlaylistEditorSheet
- WorkspaceMediaBundle
- BibleSlideGridView
- LyricImportParser
- GlassIconButton
- CodingKeys
- PresentationFontFamily
- TextAnimationAssignment
- PresentationBackgroundView
- TextFrameGeometryTests
- CodingKey
- ProPresenterPresentationParser
- PresentationFontWeight
- VideoAssetMetadataLoader
- ImportError
- LocalFileImageBackground
- CodingKeys
- AdaptivePresentationText
- SlideAttachedMediaCueView
- YouTubePlaybackController
- CLAUDE.md
- .claude/CLAUDE.md
- LyricSlideLivePreview
- PlaylistModalShell
- WordColorCheckbox
- ExternalDisplayInfo
- .range
- PlaylistMediaPreview
- .text
- PresentationVideoControls
- TransitionSpeedControl
- Codable
- String
- SlideWorkspaceMissingMediaTile
- SlideTextFrame
- AppSettings
- WorkspaceDevice
- .showPresentation
- MediaThumbnailView
- Foundation
- PresentationBackgroundPreference
- DefaultBackgroundSettings
- BiblePresentationSheet
- LyricSlideTag
- TextStyleArtDirectionControls
- .makeSlides
- SlideStyleControlsView
- LoopingVideoBackgroundRepresentable
- CodingKeys
- DefaultBackgroundSettings
- MacWindowConfigurator

## God Nodes (most connected - your core abstractions)
1. `AppViewModel` - 255 edges
2. `LyricSlide` - 105 edges
3. `MediaAsset` - 92 edges
4. `TextAnimationKind` - 81 edges
5. `Image` - 71 edges
6. `LyricEditorView` - 70 edges
7. `SlideAnimationProfile` - 69 edges
8. `PresentationTextConfiguration` - 51 edges
9. `GlobalStyleEditorContent` - 51 edges
10. `ExternalDisplayManager` - 51 edges

## Surprising Connections (you probably didn't know these)
- `.body` --calls--> `Image`  [INFERRED]
  LvoqShow/Views/Components/WordColorCheckbox.swift → LvoqShow/Views/Components/YouTubeEmbedBackgroundView.swift
- `.currentNavigationIndex` --references--> `LyricSlide`  [INFERRED]
  LvoqShow/Views/CenterPanel/SlideGridView.swift → LvoqShow/Models/LyricSlide.swift
- `.orderedSlides` --references--> `LyricSlide`  [INFERRED]
  LvoqShow/Views/CenterPanel/SlideGridView.swift → LvoqShow/Models/LyricSlide.swift
- `.marksCustomStyle` --references--> `LyricSlide`  [INFERRED]
  LvoqShow/Views/Components/LyricEditorSlideRail.swift → LvoqShow/Models/LyricSlide.swift
- `.refreshID` --references--> `LyricSlide`  [INFERRED]
  LvoqShow/Views/Components/LyricEditorSlideRail.swift → LvoqShow/Models/LyricSlide.swift

## Import Cycles
- None detected.

## Communities (167 total, 33 thin omitted)

### Community 0 - "PresentationTextConfiguration"
Cohesion: 0.16
Nodes (5): PresentationTextConfiguration, .contentAlignment, SlideTextStyle, .emptyLinePlaceholder, .resolvedConfiguration

### Community 1 - "LyricSlide"
Cohesion: 0.10
Nodes (8): slow, upbeat, LyricSlide, LyricSlideMetadataPreservation, KineticTypographyDirectorTests, .aliveLyric, .longLine, .verse

### Community 2 - "SlideTransitionTextContainer"
Cohesion: 0.05
Nodes (22): LyricPlaySyncCodec, LyricPlaySyncServer, State, failed, ready, starting, stopped, LyricPlaySyncTransportError (+14 more)

### Community 3 - "Entry"
Cohesion: 0.18
Nodes (12): LocalImageCache, BoxedEntry, CacheKey, Entry, .body, .body, .body, Image (+4 more)

### Community 4 - "TextFrameEditorCanvas"
Cohesion: 0.13
Nodes (9): TextFrameEditorCanvas, .editGesture, .guideColor, Interaction, move, resize, .screenScale, .selectionChrome (+1 more)

### Community 5 - "LyricEditorView"
Cohesion: 0.05
Nodes (32): LyricEditorNavigationOption, .id, lyrics, .systemImage, .title, typography, LyricEditorLifecycleModifier, .importErrorPresented (+24 more)

### Community 7 - ".videoID"
Cohesion: 0.22
Nodes (3): YouTubeLinkParser, .embedOrigin, .body

### Community 8 - "AppViewModel"
Cohesion: 0.05
Nodes (31): AppViewModel, .airSignature, .bibleSlides, .canRestoreImportedSlideBackground, .canRestoreSlideBackgroundCue, .hasControllableVideoBackgroundSelected, .hasCustomBackgroundSelected, .hasVideoBackgroundSelected (+23 more)

### Community 10 - "Treatment"
Cohesion: 0.15
Nodes (12): KineticTypographyDirector, PassStyle, .contrastHeroEntrance, .contrastQuietEntrance, .marqueeEntrance, .posterEntrance, .reversed, .rotationSign (+4 more)

### Community 11 - "Bible"
Cohesion: 0.16
Nodes (22): Bible, .allLanguages, .book, .chapter, .close, .emptyLibrary, .goToPassage, .importPrompt (+14 more)

### Community 12 - "SequentialWordTransitionModifier"
Cohesion: 0.14
Nodes (10): AnimatedTextSegmentModifier, SequentialWordTransitionModifier, .animatableData, .layoutSegmentIndex, .layoutTotalWords, SlideTransitionModifier, .animatableData, TextAnimationEffects (+2 more)

### Community 13 - "TestError"
Cohesion: 0.18
Nodes (10): MediaRepositoryError, invalidYouTubeLink, MetadataError, cancelled, thumbnailFailed, TestError, failedToCreateContext, failedToCreateDestination (+2 more)

### Community 15 - ".expandedVideosOverlay"
Cohesion: 0.12
Nodes (6): PhotosPickerDisplayNameResolver, CharacterSet, MediaDisplayName, .selectedPhotoItems, .selectedVideoItems, .body

### Community 16 - "AppTourStep"
Cohesion: 0.05
Nodes (32): AppTourAnchorID, bible, clear, display, effects, lyrics, media, preview (+24 more)

### Community 17 - "TextAnimationEditorSection"
Cohesion: 0.09
Nodes (20): SlideAnimationProfile, .hasAnimations, .hasPersistentEffects, .hasProPersistentEffects, .hasTransition, .transitionsOnly, TextAnimationEditorSection, .activeEffectKind (+12 more)

### Community 19 - "SwiftUI"
Cohesion: 0.13
Nodes (8): AppKit, AVFoundation, AVKit, CoreGraphics, ImageIO, BibleCitationDragSpace, SwiftUI, UIKit

### Community 22 - "SlideGridView"
Cohesion: 0.05
Nodes (28): LibrarySearch, LyricDocument, .searchableText, LibrarySearchHighlight, SlideGridView, .body, .canStepBackward, .canStepForward (+20 more)

### Community 23 - "AppTour"
Cohesion: 0.12
Nodes (31): AppTour, .bibleBody, .bibleHighlight, .bibleTitle, .clearBody, .clearHighlight, .clearTitle, .displayBody (+23 more)

### Community 24 - "TextAnimationTarget"
Cohesion: 0.11
Nodes (16): AnimationApplyScope, allSlides, currentSlide, .id, .label, CodingKeys, effectAssignments, effectFallback (+8 more)

### Community 25 - "TextFrameGeometry"
Cohesion: 0.17
Nodes (12): TextFrameGeometry, Guide, .id, Orientation, horizontal, vertical, Metrics, .boxRect (+4 more)

### Community 26 - "AdaptivePresentationText"
Cohesion: 0.12
Nodes (16): .body, .body, EditorAdaptivePresentationText, .displayText, .lines, EditorPreviewSizing, exact, scaledApproximation (+8 more)

### Community 27 - ".scaleToFit"
Cohesion: 0.15
Nodes (8): PresentationLayout, .presentationLayoutCanvasSize, .canvasAspectRatio, .canvasSize, StickyPreviewEditorLayout, .body, .previewSection, .stickyBackground

### Community 28 - "LyricEditorChrome.swift"
Cohesion: 0.21
Nodes (11): LyricEditorActionButton, LyricEditorChrome, LyricEditorHeaderBar, .body, LyricEditorHeaderButton, LyricEditorNavRow, .body, MacLyricEditorHeaderChrome (+3 more)

### Community 29 - "AppLocalization"
Cohesion: 0.14
Nodes (9): AppLocaleEnvironmentModifier, AppLocalization, .environmentLocale, .resolvedLocale, View, .slideCounterLabel, .slideSearchField, .animationStatusSummary (+1 more)

### Community 30 - "String"
Cohesion: 0.14
Nodes (7): PendingLyricMediaLinks, ProPresenterImportProgress, Phase, lyrics, media, ProPresenterPlaylistImporter, ProPresenterPlaylistImportResult

### Community 31 - "Handle"
Cohesion: 0.12
Nodes (16): Handle, .accessibilityName, bottom, bottomLeading, bottomTrailing, .id, leading, .resizeMode (+8 more)

### Community 32 - "GlassPanel.swift"
Cohesion: 0.10
Nodes (14): GlassCapsuleToolbar, .body, GlassControlBorderModifier, GlassPanel, .body, .panelShape, GlassToolbarIconSize, .frameSize (+6 more)

### Community 33 - "Sendable"
Cohesion: 0.14
Nodes (17): LinkSectionCommand, LyricAirSnapshot, LyricPlaySync, LyricPlaySyncMediaKind, image, video, LyricPlaySyncMessage, LyricSlideCatalog (+9 more)

### Community 34 - "BackgroundContentMode"
Cohesion: 0.19
Nodes (3): VideoSeekRequest, VideoProgressReporter, VideoPlayerConfigurator

### Community 35 - "DefaultBackgroundMeshStyle"
Cohesion: 0.18
Nodes (7): DefaultBackgroundMeshStyle, .colors, daylightWaves, morningHaze, twilightWaves, violetDusk, .wavePoints

### Community 36 - "ProbeView"
Cohesion: 0.16
Nodes (8): .body, DefaultBackgroundMeshView, IOSWindowAppearanceProbe, ProbeView, MacWindowAppearanceProbe, ProbeView, WindowAppearanceProbe, .body

### Community 37 - "GlobalStyleEditorContent"
Cohesion: 0.09
Nodes (18): GlobalStyleEditorContent, .animationProfileBinding, .body, .currentSlide, .displayedAnimationProfile, .displayedTypographyDirection, .editsSharedStyle, .lyricDefaultAnimationBinding (+10 more)

### Community 38 - "LyricTheme"
Cohesion: 0.06
Nodes (23): LyricTheme, ThemeRepository, ThemeRepositoryProtocol, .recentBibleThemes, BibleThemeQuickPicker, .body, BibleTransitionStyleSection, .body (+15 more)

### Community 39 - "TextEffectUniforms"
Cohesion: 0.13
Nodes (10): lyricTextFragment(), lyricTextVertex(), TextEffectUniforms, chromaticStrength, glitchStrength, glowStrength, scanlineStrength, time (+2 more)

### Community 40 - "IOSLyricSourceSelectionScroller"
Cohesion: 0.09
Nodes (10): NavigationSplitViewBackgroundClearer, ClearerAnchorView, View, IOSLyricSourceSelectionScroller, Coordinator, .lyricSourcePane, LyricSourceSelectionScroller, .body (+2 more)

### Community 41 - "LibraryPlaylist"
Cohesion: 0.11
Nodes (13): LibraryPlaylist, LibraryPlaylistKind, image, lyric, .systemImage, .title, video, .activeLyricMediaScopeDescription (+5 more)

### Community 43 - "SettingsSheet"
Cohesion: 0.08
Nodes (16): .bibleAnimationBinding, .bibleStyleBinding, .styleSection, .manualModeBinding, DefaultBackgroundPreviewCard, .body, Metrics, SettingsSheet (+8 more)

### Community 44 - "LyricDocument"
Cohesion: 0.11
Nodes (6): LyricDocument, .attachedMediaCount, .hasAttachedMedia, .previewSnippet, .resolvedAttachedMediaAssetIDs, .slides

### Community 45 - "CodingKeys"
Cohesion: 0.11
Nodes (18): CodingKeys, attachedMediaAssetIDs, colorSeed, createdAt, defaultBackgroundMediaAssetID, id, importedDefaultBackgroundMediaAssetID, language (+10 more)

### Community 46 - "CodableColor"
Cohesion: 0.20
Nodes (3): WordColorCue, WordColorMotion, WordColorMotionTests

### Community 47 - "View"
Cohesion: 0.15
Nodes (11): AnimatedPresentationText, .allowsEffectTimelineUpdates, .animatedBody, .hasWordColorMotion, .kineticWords, .proRenderQuality, .shouldRenderAnimatedContent, .shouldRunEffectTimeline (+3 more)

### Community 48 - "BiblePresentationSlide"
Cohesion: 0.12
Nodes (14): BibleBookIndex, BibleChapterIndex, .verseCount, BibleSearchHintKind, reference, textMatch, BibleVerseIndex, BibleVerseLocation (+6 more)

### Community 49 - "LyricEditor"
Cohesion: 0.16
Nodes (24): LyricEditor, .artist, .artistPlaceholder, .customSlide, .customStyle, .editTitle, .emptySlide, .importError (+16 more)

### Community 50 - "TextAnimationStylePreset"
Cohesion: 0.22
Nodes (3): TextAnimationStylePreset, TextAnimationPresetPicker, .body

### Community 51 - "SlideWorkspaceMediaTile"
Cohesion: 0.21
Nodes (7): SlideWorkspaceMediaThumbnailImage, SlideWorkspaceMediaTile, .body, .kindIcon, .kindLabel, .mediaPreview, SlideWorkspaceMediaVideoThumbnail

### Community 52 - ".referenceHints"
Cohesion: 0.22
Nodes (4): BibleSearchHint, BibleSearchEngine, BibleSearchIndex, BibleSearchIndexEntry

### Community 53 - "Identifiable"
Cohesion: 0.11
Nodes (13): LyricEditorLaunch, PresentationFontDesign, `default`, .id, .label, monospaced, rounded, serif (+5 more)

### Community 54 - "DefaultBackgroundFilePhoto"
Cohesion: 0.33
Nodes (5): DefaultBackgroundFilePhoto, .body, .body, DefaultBackgroundPhoto, .body

### Community 55 - "LyrioraUITests"
Cohesion: 0.15
Nodes (4): LyrioraUITests, LyrioraUITestsLaunchTests, .runsForEachTargetApplicationUIConfiguration, XCTest

### Community 56 - ".showPresentation"
Cohesion: 0.15
Nodes (3): ExternalDisplayManager, .displayMonitorInterval, .isExternalDisplayConnected

### Community 57 - "TextAnimationKind"
Cohesion: 0.04
Nodes (48): TextAnimationKind, assemble, .basicCases, blink, blinkSemiRotate, bounce, chromaticShift, .displayName (+40 more)

### Community 58 - ".parse"
Cohesion: 0.22
Nodes (3): SlideTextMarkup, .parsedSampleText, .scopeTargets

### Community 60 - "String"
Cohesion: 0.10
Nodes (15): ProPresenterZipInflater, ProPresenterZipEntry, ProPresenterZipReader, CentralDirectoryRecord, EndOfCentralDirectory, Zip64EndOfCentralDirectory, Zip64ExtraField, ZipError (+7 more)

### Community 61 - "SlideDetailEditorView"
Cohesion: 0.14
Nodes (6): SlideDetailEditorView, .activeStyle, .animationProfileBinding, .body, .previewAnimationProfile, .resolvedStyleForWordSizing

### Community 62 - "GlobalStyleEditorView"
Cohesion: 0.21
Nodes (4): KeyboardDismissal, GlobalStyleEditorView, .body, .hasStyleChanges

### Community 63 - "LyricEditorSlideRail"
Cohesion: 0.11
Nodes (14): LyricStyleProfile, tagStyles, LyricEditorSlideRail, .body, .emptyState, .header, .marksCustomStyle, .refreshID (+6 more)

### Community 65 - "Identifiable"
Cohesion: 0.09
Nodes (12): BibleVersionManifest, BibleVersionRepository, .importableContentTypes, BibleVersionRepositoryProtocol, String, .nilIfEmpty, BibleVersionDisplayFormatter, .prettyDisplayName (+4 more)

### Community 66 - ".init"
Cohesion: 0.20
Nodes (8): BoxFitSizePreferenceKey, ScaledToFitBoxModifier, .scaleAmount, ScaledToFitWidthModifier, .fittedSize, .scaleAmount, View, WidthFitSizePreferenceKey

### Community 67 - "TypewriterRevealText"
Cohesion: 0.21
Nodes (7): TypewriterRevealText, .body, .cursorVisible, .visibleCharacterCount, TypewriterTransitionModifier, .animatableData, View

### Community 68 - "TextStyle"
Cohesion: 0.32
Nodes (11): TextStyle, .alignBottom, .alignCenter, .alignLeft, .alignMiddle, .alignRight, .alignTop, .weightBold (+3 more)

### Community 69 - "MainView"
Cohesion: 0.05
Nodes (28): ContentView, .body, LvoqShowApp, .body, CenterPanelView, .slideGridSection, WorkspaceDisplayToolbar, .displayButtonAccessibilityLabel (+20 more)

### Community 70 - "Source"
Cohesion: 0.40
Nodes (5): Source, liveContainer, liveWindow, sceneCoordinateSpace, screenBounds

### Community 71 - "PresentationTextHorizontalAlignment"
Cohesion: 0.08
Nodes (18): Alignment, PresentationTextHorizontalAlignment, center, .id, .label, leading, .swiftUI, .textAlignment (+10 more)

### Community 72 - "PresentationPreviewView"
Cohesion: 0.08
Nodes (17): PresentationState, BiblePresentationFooterView, .body, .citation, .dragGesture, PresentationContentView, .textConfiguration, PresentationPreviewView (+9 more)

### Community 73 - "BibleBookInfo"
Cohesion: 0.20
Nodes (5): BibleBookCatalog, BibleBookInfo, .id, .localizedName, LvoqShowTests

### Community 74 - "BackgroundFitToolbar"
Cohesion: 0.20
Nodes (10): BackgroundFitBadgeLabel, .body, BackgroundFitToggleLabel, .body, BackgroundFitToolbar, .body, Constants, .expandedOptions (+2 more)

### Community 75 - "SimplePlaySyncDisplayState"
Cohesion: 0.11
Nodes (16): SimplePlayConnectionIndicator, .body, .shouldAnimateGlow, SimplePlayConnectionInfoSheet, .body, .state, .statusFooter, SimplePlaySyncDisplayState (+8 more)

### Community 76 - "TextStyleSlidePreviewNavigator"
Cohesion: 0.23
Nodes (4): TextStyleSlidePreviewNavigator, .body, .positionTitle, .wandPresented

### Community 77 - "CodingKeys"
Cohesion: 0.10
Nodes (21): CodingKeys, fontDesign, fontFamily, fontWeight, horizontalAlignment, horizontalPaddingRatio, isAdaptiveScalingEnabled, lineSpacing (+13 more)

### Community 78 - "BibleVersionIndex"
Cohesion: 0.36
Nodes (3): BiblePresentationSlide, BibleVersionIndex, BibleSlideBuilder

### Community 79 - "Identifiable"
Cohesion: 0.12
Nodes (13): AppLocale, english, .id, .languageCode, .localizedName, portuguese, spanish, AppLocaleCatalog (+5 more)

### Community 80 - "BibleXMLDocumentPicker"
Cohesion: 0.09
Nodes (8): MacFileImportPanel, BibleImportPresentation, BibleImportRootModifier, BibleXMLDocumentPicker, Coordinator, UIViewController, View, UniformTypeIdentifiers

### Community 81 - "TextAnimationTarget"
Cohesion: 0.20
Nodes (7): assignments, TextAnimationTarget, all, .label, line, paragraph, word

### Community 82 - "PlaylistPickerSheet"
Cohesion: 0.17
Nodes (7): PlaylistPickerSheet, .importErrorBinding, .importSuccessBinding, .isSearching, .lyricsOnlyImportBinding, .proPresenterAllowedTypes, .totalItemCount

### Community 83 - "BackgroundContentMode"
Cohesion: 0.10
Nodes (18): BackgroundContentMode, auto, fill, fit, .id, .label, landscape, portrait (+10 more)

### Community 84 - "PresentationAnimationQuality"
Cohesion: 0.22
Nodes (7): PresentationAnimationQuality, .effectFrameInterval, live, preview, ProTextRenderQuality, live, preview

### Community 85 - "CodingKeys"
Cohesion: 0.14
Nodes (14): CodingKeys, animationProfile, backgroundMediaAssetID, id, importedBackgroundMediaAssetID, order, proPresenterLabel, simplePlaySectionID (+6 more)

### Community 86 - "LibraryMorphSearchHeader"
Cohesion: 0.07
Nodes (24): GlassCircleIcon, .body, Layout, LibraryMorphSearchHeader, .body, .collapsedSearchButton, .controlSize, .isSearchActive (+16 more)

### Community 87 - "Recipe"
Cohesion: 0.20
Nodes (9): Recipe, breath, chorus, contrast, marquee, overlap, poster, tilt (+1 more)

### Community 88 - "LyricPlaySyncMessageKind"
Cohesion: 0.13
Nodes (15): LyricPlaySyncMessageKind, airFrame, catalogRequest, catalogResponse, error, linkSection, linkSectionAck, mediaCatalogRequest (+7 more)

### Community 89 - "ArtDirection"
Cohesion: 0.19
Nodes (12): ArtDirection, .cancel, .customStyleNote, .generateHelp, .inspectEmpty, .inspectHelp, .joyful, .moodMessage (+4 more)

### Community 91 - "LyricMotionMood"
Cohesion: 0.33
Nodes (3): LyricMotionMood, .displayName, ArtDirectionMoodSheet

### Community 93 - "MetalTextEffectRenderer"
Cohesion: 0.07
Nodes (11): MetalTextEffectParameters, .isActive, MetalTextEffectRenderer, TextEffectUniformsMetal, MetalTextEffectSupport, MetalTextEffectContainer, .body, MetalTextEffectRepresentable (+3 more)

### Community 95 - "ParsedSlideText"
Cohesion: 0.16
Nodes (5): ParsedSlideText, .isEmpty, .totalWordCount, SlideTextTokenizer, TextAnimationSelectionResolver

### Community 96 - "PlaylistGlassModal.swift"
Cohesion: 0.11
Nodes (18): .body, PlaylistGlassColumn, .body, PlaylistGlassEmptyState, .body, PlaylistGlassNameField, .body, PlaylistGlassRowButton (+10 more)

### Community 97 - "AppTourStore"
Cohesion: 0.21
Nodes (4): AppBranding, .displayName, AppTourStore, .hasCompleted

### Community 98 - "PlayerLayerView"
Cohesion: 0.13
Nodes (6): AVPlayerLayerRepresentable, PlayerLayerView, .layerClass, .playerLayer, .body, AVPlayerViewRepresentable

### Community 99 - "CodingKeys"
Cohesion: 0.33
Nodes (6): CodingKeys, assetID, hideLyrics, kind, projectID, sectionID

### Community 101 - "ThemePrompt"
Cohesion: 0.35
Nodes (10): ThemePrompt, .defaultName, .dontSave, .exitMessage, .lyricMessage, .name, .namePlaceholder, .save (+2 more)

### Community 102 - "GlassIconButton"
Cohesion: 0.13
Nodes (10): .body, GlassControlChrome, .expandedSearchField, ThemeSavePromptSheet, .header, .themeNameField, .trimmedThemeName, .body (+2 more)

### Community 103 - "MediaAsset"
Cohesion: 0.14
Nodes (11): .index, MediaAsset, .listLabel, MediaAssetKind, image, video, MediaIndexEntry, MediaRepository (+3 more)

### Community 104 - "content"
Cohesion: 0.40
Nodes (4): content, SlideTextBlockPosition, .body, .body

### Community 106 - "PlaylistEditorSheet"
Cohesion: 0.19
Nodes (7): PlaylistEditorSheet, .allItemIDs, .availableItems, .body, .filteredAvailableItems, .resolvedPlaylist, .showsMediaPreview

### Community 107 - "WorkspaceMediaBundle"
Cohesion: 0.29
Nodes (3): WorkspaceMediaBundle, .isEmpty, .totalCount

### Community 108 - "BibleSlideGridView"
Cohesion: 0.10
Nodes (15): BibleReadingSession, .canGoPreviousInStrip, .previewSlide, BibleSlideGridView, .body, .canGoNext, .header, .slideCounterLabel (+7 more)

### Community 109 - "LyricImportParser"
Cohesion: 0.11
Nodes (10): LyricClipboardImporter, LyricImportError, empty, .errorDescription, notText, unsupportedContent, LyricImportParser, ParsedSections (+2 more)

### Community 110 - "GlassIconButton"
Cohesion: 0.08
Nodes (16): VideoPlaybackMode, loop, .loopsVideo, playOnce, .toggled, .presentationToolbar, GlassIconButton, .body (+8 more)

### Community 111 - "CodingKeys"
Cohesion: 0.33
Nodes (6): CodingKeys, blurRadius, customImageAssetID, customImageFileName, overlayOpacity, preset

### Community 112 - "PresentationFontFamily"
Cohesion: 0.07
Nodes (27): PresentationFontFamily, americanTypewriter, arial, avenirNext, baskerville, courierNew, didot, futura (+19 more)

### Community 113 - "TextAnimationAssignment"
Cohesion: 0.19
Nodes (8): .preferredEffectSelectionTarget, .preferredTransitionSelectionTarget, SlideTransitionState, .showsPersistentEffects, SlideTransitionTiming, TextAnimationAssignment, .appliesToGroup, .enterDuration

### Community 114 - "PresentationBackgroundView"
Cohesion: 0.11
Nodes (13): ConfigurableDefaultGradientView, .scheme, .body, .body, .body, BlurredBackgroundLayer, .body, BlurredBackgroundModifier (+5 more)

### Community 116 - "CodingKey"
Cohesion: 0.40
Nodes (4): CodingKeys, defaultAnimationProfile, defaultStyle, name

### Community 117 - "ProPresenterPresentationParser"
Cohesion: 0.08
Nodes (15): LoadedPresentation, ProPresenterParsedPresentation, .hasImportableContent, ProPresenterPresentationCue, .displayName, Kind, blank, lowerThirdLabel (+7 more)

### Community 118 - "PresentationFontWeight"
Cohesion: 0.13
Nodes (10): PresentationFontWeight, bold, .id, .label, medium, regular, semibold, .nsWeight (+2 more)

### Community 119 - "VideoAssetMetadataLoader"
Cohesion: 0.21
Nodes (3): VideoAssetMetadataLoader, Metadata, VideoDurationFormatter

### Community 120 - "ImportError"
Cohesion: 0.40
Nodes (4): ImportError, emptyPlaylist, .errorDescription, missingIndex

### Community 121 - "LocalFileImageBackground"
Cohesion: 0.12
Nodes (8): LocalImageDecoder, Tier, .maxPixelSize, presentation, thumbnail, LocalFileImageBackground, .body, LocalImageDecoderTests

### Community 122 - "CodingKeys"
Cohesion: 0.40
Nodes (5): CodingKeys, centerX, centerY, isCustomPlacement, widthRatio

### Community 124 - "SlideAttachedMediaCueView"
Cohesion: 0.14
Nodes (5): GlassMorphAnimation, DefaultBackgroundCreditLabel, .body, SlideAttachedMediaCueView, .body

### Community 125 - "YouTubePlaybackController"
Cohesion: 0.08
Nodes (17): YouTubeMetadataLoader, OEmbedResponse, YouTubePlaybackController, YouTubeEmbedBackgroundView, .body, .playbackRequest, YouTubeEmbedLoader, YouTubeEmbedPlaybackRequest (+9 more)

### Community 128 - "LyricSlideLivePreview"
Cohesion: 0.10
Nodes (16): LyricPreviewBackgroundStyle, borderOnly, settingsDefault, LyricSlideLivePreview, .body, .compactCanvasPreview, .compactHeight, .cornerRadius (+8 more)

### Community 129 - "PlaylistModalShell"
Cohesion: 0.50
Nodes (4): PlaylistModalScrim, .body, PlaylistModalShell, .body

### Community 131 - "WordColorCheckbox"
Cohesion: 0.40
Nodes (3): .body, WordColorCheckbox, .body

### Community 132 - "ExternalDisplayInfo"
Cohesion: 0.14
Nodes (5): ExternalDisplayInfo, .resolutionDescription, DisplayInfoSheet, .body, .statusDescription

### Community 134 - "PlaylistMediaPreview"
Cohesion: 0.33
Nodes (6): PlaylistImagePreview, .body, PlaylistMediaPreview, .body, PlaylistVideoPreview, .body

### Community 135 - ".text"
Cohesion: 0.13
Nodes (15): L10n, App, .displayName, Common, .cancel, .ok, .save, Main (+7 more)

### Community 136 - "PresentationVideoControls"
Cohesion: 0.28
Nodes (6): .body, PresentationVideoControls, .activeDuration, .displayedCurrentTime, .sliderBinding, .usesYouTubePlayback

### Community 138 - "TransitionSpeedControl"
Cohesion: 0.20
Nodes (4): .defaultTransitionControls, TransitionSpeedControl, .body, .durationLabel

### Community 139 - "Codable"
Cohesion: 0.25
Nodes (9): LineTypographyTreatment, SlideTypographyDirection, TypographyComposition, contrast, flow, marquee, overlap, poster (+1 more)

### Community 140 - "String"
Cohesion: 0.14
Nodes (10): DocPresentationCue, PickedImageFile, .transferRepresentation, PickedVideoFile, .transferRepresentation, VideoControlsReveal, .filteredAssets, .filteredAssets (+2 more)

### Community 144 - "AppSettings"
Cohesion: 0.10
Nodes (8): AppSettings, PresentationTextSettings, BiblePresentationSettings, LyricRepository, .storageDirectoryURL, LyricRepositoryProtocol, SettingsRepository, SettingsRepositoryProtocol

### Community 145 - "WorkspaceDevice"
Cohesion: 0.33
Nodes (5): EnvironmentValues, .workspaceCompactLayout, WorkspaceDevice, .isPad, .isPhone

### Community 146 - ".showPresentation"
Cohesion: 0.10
Nodes (6): ExternalPresentationWindow, .canBecomeKey, .canBecomeMain, ExternalPresentationContainerViewController, ExternalPresentationView, .body

### Community 148 - "MediaThumbnailView"
Cohesion: 0.06
Nodes (40): LibrarySearchEmptyState, .body, MediaLibraryExpandedOverlay, ClipboardLinkReader, .string, ImageLibrarySection, .body, .imageAssetList (+32 more)

### Community 153 - "Foundation"
Cohesion: 0.09
Nodes (8): Foundation, LvoqShow, DefaultBackgroundSettingsTests, LyricSlideTextSpanTests, TextFrameGeometry.ResizeDraft, .boxRect, Observation, Testing

### Community 154 - "PresentationBackgroundPreference"
Cohesion: 0.33
Nodes (4): PresentationBackgroundPreference, followSlideCue, manual, none

### Community 166 - "DefaultBackgroundSettings"
Cohesion: 0.11
Nodes (13): DefaultBackgroundPreset, daylightWaves, .id, .isAdaptive, .label, meshWaves, morningHaze, twilightWaves (+5 more)

### Community 182 - "BiblePresentationSheet"
Cohesion: 0.08
Nodes (17): BiblePresentationSheet, .availableVerseCount, .body, .hintsSection, .indexedVerses, .languageFilterMenu, .manualPassageCard, .manualReferencePreview (+9 more)

### Community 187 - "LyricSlideTag"
Cohesion: 0.08
Nodes (22): LyricLanguage, .displayName, english, .id, spanish, unknown, LyricSlideTag, bridge (+14 more)

### Community 194 - "TextStyleArtDirectionControls"
Cohesion: 0.29
Nodes (3): .artDirectionOverlay, TextStyleArtDirectionControls, .body

### Community 197 - "SlideStyleControlsView"
Cohesion: 0.13
Nodes (9): WordFontSizeOverride, WordFontSizeResolver, SlideStyleControlsView, .fontSizeBinding, .horizontalMarginBinding, .layoutControls, .shadowControls, .verticalMarginBinding (+1 more)

### Community 202 - "LoopingVideoBackgroundRepresentable"
Cohesion: 0.15
Nodes (5): LoopingVideoBackground, .body, LoopingVideoBackgroundRepresentable, Coordinator, LoopingVideoPlayerView

### Community 207 - "CodingKeys"
Cohesion: 0.29
Nodes (7): CodingKeys, linkedSectionID, order, preview, slideID, tag, text

### Community 215 - "DefaultBackgroundSettings"
Cohesion: 0.11
Nodes (13): PresentationBackground, .isYouTube, AppBackgroundAnimation, .transition, AppBackgroundView, .layerIdentity, .shellBackground, PresentationBackgroundLayer (+5 more)

## Knowledge Gaps
- **685 isolated node(s):** `meshWaves`, `twilightWaves`, `daylightWaves`, `violetDusk`, `morningHaze` (+680 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1087 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **33 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AppViewModel` connect `AppViewModel` to `LyricSlide`, `SlideTransitionTextContainer`, `LyricEditorView`, `.videoID`, `PresentationVideoControls`, `String`, `LyricSectionSource`, `.expandedVideosOverlay`, `AppSettings`, `.showPresentation`, `VideoPlaybackController`, `.activateBackgroundAsset`, `MediaThumbnailView`, `SlideGridView`, `PresentationBackgroundPreference`, `.scaleToFit`, `Sendable`, `GlobalStyleEditorContent`, `LyricTheme`, `LibraryPlaylist`, `.normalize`, `SettingsSheet`, `.referenceHints`, `Identifiable`, `BiblePresentationSheet`, `.showPresentation`, `GlobalStyleEditorView`, `Identifiable`, `MainView`, `PresentationPreviewView`, `SimplePlaySyncDisplayState`, `BibleVersionIndex`, `BibleXMLDocumentPicker`, `PlaylistPickerSheet`, `DefaultBackgroundSettings`, `PlaylistRepository`, `.importProPresenterPlaylist`, `MetalTextEffectRenderer`, `MediaAsset`, `PlaylistEditorSheet`, `BibleSlideGridView`, `LyricImportParser`, `GlassIconButton`, `YouTubePlaybackController`?**
  _High betweenness centrality (0.204) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `AppViewModel` (e.g. with `.body` and `LvoqShowApp`) actually correct?**
  _`AppViewModel` has 21 INFERRED edges - model-reasoned connections that need verification._
- **What connects `meshWaves`, `twilightWaves`, `daylightWaves` to the rest of the system?**
  _685 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `LyricSlide` be split into smaller, more focused modules?**
  _Cohesion score 0.09988385598141696 - nodes in this community are weakly interconnected._
- **Why does `LyricSlide` connect `LyricSlide` to `LyricSlideLivePreview`, `.range`, `LyricEditorView`, `AppViewModel`, `Treatment`, `Codable`, `LyricSectionSource`, `TextAnimationEditorSection`, `SlideGridView`, `Foundation`, `String`, `Sendable`, `GlobalStyleEditorContent`, `LyricDocument`, `BiblePresentationSlide`, `.parse`, `LyricSlideTag`, `SlideDetailEditorView`, `LyricEditorSlideRail`, `.makeSlides`, `SlideStyleControlsView`, `TextStyleSlidePreviewNavigator`, `Identifiable`, `CodingKeys`, `LyricMotionMood`, `MediaAsset`, `LyricImportParser`?**
  _High betweenness centrality (0.114) - this node is a cross-community bridge._
- **Are the 41 inferred relationships involving `LyricSlide` (e.g. with `.rebuildAttachedMediaAssetIDs()` and `.refreshAttachedMediaAssetIDs()`) actually correct?**
  _`LyricSlide` has 41 INFERRED edges - model-reasoned connections that need verification._
- **Should `SlideTransitionTextContainer` be split into smaller, more focused modules?**
  _Cohesion score 0.051360842844600525 - nodes in this community are weakly interconnected._