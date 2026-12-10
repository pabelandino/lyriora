# Graph Report - LvoqShow  (2026-11-29)

## Corpus Check
- 133 files · ~60,206 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 6 file(s) not represented in the graph (top: (none) 2, .plist 1, .pbxproj 1)

## Summary
- 2192 nodes · 4749 edges · 134 communities (118 shown, 16 thin omitted)
- Extraction: 87% EXTRACTED · 13% INFERRED · 0% AMBIGUOUS · INFERRED: 623 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `365b584d`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- ExternalDisplayManager
- .`import`
- LyricTheme
- YouTubePlaybackController
- .configure
- LyricEditorView
- .font
- LyricPlaySyncServer
- AppViewModel
- LyricPlaySyncServer.swift
- BibleVerseLocation
- LyricSlideCatalogItem
- ZipError
- PresentationVideoControls
- LyricCardView
- State
- .seekVideo
- LyricsLibraryPanelView
- VideoPlaybackController
- SwiftUI
- LyricImportError
- ExplicitLinePresentationText
- DefaultBackgroundSettings
- ImportError
- BibleTransitionStyleSection
- EditorAdaptivePresentationText.swift
- PresentationFontDesign
- LoopingVideoBackgroundRepresentable
- AVPlayerViewRepresentable
- LyricPlaySyncProtocol.swift
- LibraryMorphSearchHeader
- TextAnimationEffects.swift
- Foundation
- TextEffectUniforms
- LibraryPlaylist
- YouTubeEmbedBackgroundView.swift
- BibleXMLDocumentPicker
- LyrioraUITests
- Equatable
- TextAnimationKind
- ProTextSegmentView
- ProPresenterZipReader
- Identifiable
- SlideTransitionTextContainer
- ProPresenterPresentationParserTests
- ParsedSlideText
- PlaylistGlassModal.swift
- PlayerLayerView
- LibraryPlaylistKind
- MediaAssetKind
- BibleSlideGridView
- LyricImportParser
- PresentationFontFamily
- TextAnimationEditorSection
- MediaThumbnailView
- PresentationPreviewView
- .normalize
- ProPresenterPresentationParser
- VideoAssetMetadataLoader
- DefaultBackgroundSettings
- PlaylistEditorSheet
- MediaAsset
- MediaLibraryPanelView.swift
- SlideGridView
- CLAUDE.md
- .claude/CLAUDE.md
- LyricSlideLivePreview
- AppViewModel.swift
- AdaptivePresentationText
- LyricSlide
- CodingKeys
- SimplePlaySyncDisplayState
- BibleSearchEngine
- LyricSectionSource
- PresentationBackground
- MetalTextEffectRepresentable
- AnimatedPresentationText
- LyricEditorSlideCard
- LyricStyleProfile
- CodingKeys
- BackgroundContentMode
- SlideAnimationProfile
- RTFLyricBridge
- .init
- PresentationFontWeight
- CodingKeys
- BiblePresentationSheet
- LyricEditorHeaderBar
- BibleVersionIndex
- Image
- TypewriterRevealText
- LyricSlideTag
- MainView
- GlobalStyleEditorContent
- MediaLibraryLayout
- SlideTextStyle
- .makeSlides
- .normalize
- SlideStyleControlsView
- AppLocale
- PresentationBackgroundPreference
- LyricPlaySyncMessageKind
- CodingKeys
- EditorAdaptivePresentationText
- ClearerAnchorView
- PresentationTextHorizontalAlignment
- CodingKeys
- ExternalDisplayInfo
- GlobalStyleEditorView
- .videoID
- BackgroundFitToolbar
- .activateBackgroundAsset
- PlaylistPickerSheet
- BlurredBackgroundLayer
- StickyPreviewEditorLayout
- MediaAssetKind
- .scaleToFit
- content
- TextAnimationTarget
- MacWindowConfigurator
- PresentationState
- ScaledToFitWidthModifier
- BibleVersionDisplayFormatter
- .saveSettings
- ThemeSavePromptSheet
- GlassPanel.swift
- WorkspaceDevice
- CodingKeys
- Kind
- GlassToolbarIconSize
- SlideAttachedMediaCueView
- .playbackTime
- SlideWorkspaceMissingMediaTile

## God Nodes (most connected - your core abstractions)
1. `AppViewModel` - 232 edges
2. `MediaAsset` - 77 edges
3. `TextAnimationKind` - 70 edges
4. `LyricSlide` - 62 edges
5. `SlideAnimationProfile` - 61 edges
6. `Image` - 59 edges
7. `LyricEditorView` - 58 edges
8. `ExternalDisplayManager` - 41 edges
9. `TextAnimationEditorSection` - 40 edges
10. `PresentationTextConfiguration` - 38 edges

## Surprising Connections (you probably didn't know these)
- `.slidesRefreshID` --references--> `LyricSlide`  [INFERRED]
  LvoqShow/Views/Components/LyricEditorSlideHorizontalListView.swift → LvoqShow/Models/LyricSlide.swift
- `.headerRow` --references--> `LyricSlide`  [INFERRED]
  LvoqShow/Views/Components/LyricSlideLivePreview.swift → LvoqShow/Models/LyricSlide.swift
- `.searchCard` --calls--> `Image`  [INFERRED]
  LvoqShow/Views/Bible/BiblePresentationSheet.swift → LvoqShow/Views/Components/YouTubeEmbedBackgroundView.swift
- `.body` --calls--> `Image`  [INFERRED]
  LvoqShow/Views/Components/GlassPanel.swift → LvoqShow/Views/Components/YouTubeEmbedBackgroundView.swift
- `.titleLabel` --calls--> `Image`  [INFERRED]
  LvoqShow/Views/Components/LibrarySearchField.swift → LvoqShow/Views/Components/YouTubeEmbedBackgroundView.swift

## Import Cycles
- None detected.

## Communities (134 total, 16 thin omitted)

### Community 0 - "ExternalDisplayManager"
Cohesion: 0.07
Nodes (17): ExternalDisplayDiscovery, ExternalDisplayMetrics, Source, liveContainer, liveWindow, sceneCoordinateSpace, screenBounds, ExternalDisplayManager (+9 more)

### Community 1 - ".`import`"
Cohesion: 0.14
Nodes (12): PendingLyricMediaLinks, ProPresenterImportOptions, ProPresenterImportProgress, Phase, lyrics, media, ProPresenterPlaylistImporter, LoadedPresentation (+4 more)

### Community 2 - "LyricTheme"
Cohesion: 0.21
Nodes (4): LyricTheme, ThemeRepository, ThemeRepositoryProtocol, .recentBibleThemes

### Community 3 - "YouTubePlaybackController"
Cohesion: 0.25
Nodes (3): YouTubePlaybackController, YouTubeEmbedWebViewRepresentable, Coordinator

### Community 4 - ".configure"
Cohesion: 0.31
Nodes (3): VideoSeekRequest, VideoProgressReporter, VideoPlayerConfigurator

### Community 5 - "LyricEditorView"
Cohesion: 0.06
Nodes (35): LyricEditorNavigationOption, .id, lyrics, .systemImage, .title, typography, EditorCard, .cardBackground (+27 more)

### Community 6 - ".font"
Cohesion: 0.31
Nodes (6): PresentationFontPicker, .body, PresentationFontPickerMetrics, PresentationFontPickerSheet, .body, .body

### Community 8 - "AppViewModel"
Cohesion: 0.05
Nodes (25): LyricEditorLaunch, AppViewModel, .airSignature, .bibleSlides, .canRestoreImportedSlideBackground, .canRestoreSlideBackgroundCue, .hasControllableVideoBackgroundSelected, .hasCustomBackgroundSelected (+17 more)

### Community 9 - "LyricPlaySyncServer.swift"
Cohesion: 0.25
Nodes (7): LyricPlaySyncTransportError, emptyResponse, .errorDescription, noLyrioraHost, unexpectedResponse, Network, OSLog

### Community 10 - "BibleVerseLocation"
Cohesion: 0.29
Nodes (4): BibleSearchHintKind, reference, textMatch, BibleVerseLocation

### Community 11 - "LyricSlideCatalogItem"
Cohesion: 0.33
Nodes (4): LyricSlideCatalog, LyricSlideCatalogItem, .displayText, .id

### Community 12 - "ZipError"
Cohesion: 0.29
Nodes (7): ZipError, entryTooLarge, .errorDescription, invalidArchive, missingEntry, unreadableEntry, unsupportedCompression

### Community 13 - "PresentationVideoControls"
Cohesion: 0.29
Nodes (6): .body, PresentationVideoControls, .activeDuration, .displayedCurrentTime, .sliderBinding, .usesYouTubePlayback

### Community 14 - "LyricCardView"
Cohesion: 0.29
Nodes (6): Layout, .trailingControlInset, LyricCardView, .body, .footerShape, .overflowActions

### Community 15 - "State"
Cohesion: 0.33
Nodes (5): State, failed, ready, starting, stopped

### Community 17 - "LyricsLibraryPanelView"
Cohesion: 0.33
Nodes (5): LyricsLibraryPanelView, .deleteAlertBinding, .filteredLyrics, .isPlaylistFiltered, .isSearching

### Community 19 - "SwiftUI"
Cohesion: 0.15
Nodes (9): AppKit, AVFoundation, AVKit, GlassMorphAnimation, EnvironmentValues, .workspaceCompactLayout, WorkspaceCompactLayoutKey, SwiftUI (+1 more)

### Community 20 - "LyricImportError"
Cohesion: 0.40
Nodes (5): LyricImportError, empty, .errorDescription, notText, unsupportedContent

### Community 22 - "ExplicitLinePresentationText"
Cohesion: 0.60
Nodes (3): ExplicitLinePresentationText, .body, .renderedFontSize

### Community 23 - "DefaultBackgroundSettings"
Cohesion: 0.18
Nodes (17): DefaultBackgroundSettings, BibleThemeQuickPicker, .body, ThemeGalleryView, .body, ThemeMiniPreview, ThemePickerCard, .body (+9 more)

### Community 24 - "ImportError"
Cohesion: 0.50
Nodes (4): ImportError, emptyPlaylist, .errorDescription, missingIndex

### Community 26 - "EditorAdaptivePresentationText.swift"
Cohesion: 0.29
Nodes (6): EditorPreviewSizing, exact, scaledApproximation, EnvironmentValues, .previewContainerSize, PreviewContainerSizeKey

### Community 27 - "PresentationFontDesign"
Cohesion: 0.25
Nodes (7): PresentationFontDesign, `default`, .id, .label, monospaced, rounded, serif

### Community 28 - "LoopingVideoBackgroundRepresentable"
Cohesion: 0.19
Nodes (5): LoopingVideoBackground, .body, LoopingVideoBackgroundRepresentable, Coordinator, LoopingVideoPlayerView

### Community 33 - "LyricPlaySyncProtocol.swift"
Cohesion: 0.20
Nodes (9): LinkSectionCommand, LyricAirSnapshot, LyricPlaySync, LyricPlaySyncCodec, LyricPlaySyncMessage, ShowMediaCatalog, ShowMediaCatalogItem, .id (+1 more)

### Community 35 - "LibraryMorphSearchHeader"
Cohesion: 0.11
Nodes (23): .body, GlassCircleIcon, GlassPanel, .panelShape, Layout, LibraryMorphSearchHeader, .collapsedSearchButton, .controlSize (+15 more)

### Community 37 - "TextAnimationEffects.swift"
Cohesion: 0.14
Nodes (10): AnimatedTextSegmentModifier, SequentialWordTransitionModifier, .animatableData, .layoutSegmentIndex, .layoutTotalWords, SlideTransitionModifier, .animatableData, TextAnimationEffects (+2 more)

### Community 38 - "Foundation"
Cohesion: 0.11
Nodes (10): CoreGraphics, Foundation, AppBranding, .displayName, WorkspaceMediaBundle, .isEmpty, .totalCount, YouTubeMetadataLoader (+2 more)

### Community 39 - "TextEffectUniforms"
Cohesion: 0.18
Nodes (9): lyricTextFragment(), TextEffectUniforms, chromaticStrength, glitchStrength, glowStrength, scanlineStrength, time, VertexOut (+1 more)

### Community 41 - "LibraryPlaylist"
Cohesion: 0.15
Nodes (6): LibraryPlaylist, PlaylistRepository, PlaylistRepositoryProtocol, .activeLyricMediaScopeDescription, .filteredAssets, .filteredAssets

### Community 49 - "YouTubeEmbedBackgroundView.swift"
Cohesion: 0.14
Nodes (15): ResolvedBackgroundContentMode, fill, fit, YouTubeEmbedBackgroundView, .body, .playbackRequest, YouTubeEmbedLoader, YouTubeEmbedPlaybackRequest (+7 more)

### Community 53 - "BibleXMLDocumentPicker"
Cohesion: 0.20
Nodes (6): BibleImportPresentation, BibleImportRootModifier, BibleXMLDocumentPicker, Coordinator, UIViewController, View

### Community 55 - "LyrioraUITests"
Cohesion: 0.17
Nodes (4): LyrioraUITests, LyrioraUITestsLaunchTests, .runsForEachTargetApplicationUIConfiguration, XCTest

### Community 56 - "Equatable"
Cohesion: 0.22
Nodes (10): BibleBookIndex, BibleChapterIndex, .verseCount, BibleVerseIndex, BibleXMLParser, BibleXMLParserError, .errorDescription, invalidFormat (+2 more)

### Community 57 - "TextAnimationKind"
Cohesion: 0.04
Nodes (46): TextAnimationKind, .basicCases, blink, blinkSemiRotate, bounce, chromaticShift, .displayName, echoTrail (+38 more)

### Community 60 - "ProPresenterZipReader"
Cohesion: 0.15
Nodes (8): ProPresenterZipInflater, ProPresenterZipEntry, ProPresenterZipReader, CentralDirectoryRecord, EndOfCentralDirectory, Zip64EndOfCentralDirectory, Zip64ExtraField, zlib

### Community 65 - "Identifiable"
Cohesion: 0.13
Nodes (8): BibleVersionManifest, BibleVersionRepository, .importableContentTypes, BibleVersionRepositoryProtocol, String, .nilIfEmpty, .selectedBibleVersion, .versionHeader

### Community 75 - "SlideTransitionTextContainer"
Cohesion: 0.20
Nodes (8): SlideTransitionTiming, SlideTransitionTextContainer, .body, .effectiveWordCount, .enterAnimation, .enterDuration, .exitDuration, .transitionState

### Community 77 - "ProPresenterPresentationParserTests"
Cohesion: 0.31
Nodes (3): ProPresenterPresentationParserTests, Lyriora, Testing

### Community 95 - "ParsedSlideText"
Cohesion: 0.13
Nodes (8): ParsedSlideText, .isEmpty, .totalWordCount, SlideTextTokenizer, TextAnimationSelectionResolver, .wordCount, .parsedSampleText, .scopeTargets

### Community 96 - "PlaylistGlassModal.swift"
Cohesion: 0.10
Nodes (23): .body, PlaylistGlassColumn, .body, PlaylistGlassEmptyState, .body, PlaylistGlassNameField, .body, PlaylistGlassRowButton (+15 more)

### Community 98 - "PlayerLayerView"
Cohesion: 0.36
Nodes (4): AVPlayerLayerRepresentable, PlayerLayerView, .layerClass, .playerLayer

### Community 102 - "LibraryPlaylistKind"
Cohesion: 0.13
Nodes (13): LibraryPlaylistKind, image, lyric, .systemImage, .title, video, GlassOverflowMenu, Action (+5 more)

### Community 103 - "MediaAssetKind"
Cohesion: 0.20
Nodes (6): .index, MediaIndexEntry, MediaRepository, MediaRepositoryError, invalidYouTubeLink, MediaRepositoryProtocol

### Community 108 - "BibleSlideGridView"
Cohesion: 0.15
Nodes (11): BibleSlideGridView, .body, .canGoNext, .header, .slideCounterLabel, .thumbnailWidth, BibleSlideThumbnailView, .borderColor (+3 more)

### Community 109 - "LyricImportParser"
Cohesion: 0.16
Nodes (5): LyricClipboardImporter, LyricImportParser, ParsedSections, LyricSectionParseResult, LyrioraTests

### Community 112 - "PresentationFontFamily"
Cohesion: 0.10
Nodes (21): PresentationFontFamily, americanTypewriter, arial, avenirNext, baskerville, courierNew, didot, futura (+13 more)

### Community 113 - "TextAnimationEditorSection"
Cohesion: 0.10
Nodes (17): TextAnimationEditorSection, .animationResetToolbar, .animationStatusSummary, .body, .defaultTransitionControls, .effectAssignmentControls, .previewWordCount, .proEffectSection (+9 more)

### Community 114 - "MediaThumbnailView"
Cohesion: 0.12
Nodes (16): MediaThumbnailLayoutStyle, expandedGrid, listRail, MediaThumbnailView, .body, .cornerRadius, .expandedGridBody, .listRailBody (+8 more)

### Community 115 - "PresentationPreviewView"
Cohesion: 0.25
Nodes (8): PresentationPreviewView, .isVideoBackground, .previewMetadataBar, .previewStage, .showsSlidePlaceholder, .showsVideoControls, .textConfiguration, .usesLocalVideoPlayerStage

### Community 116 - ".normalize"
Cohesion: 0.18
Nodes (6): LibrarySearch, LyricDocument, .searchableText, LibrarySearchHighlight, HighlightedSearchSnippetText, .body

### Community 117 - "ProPresenterPresentationParser"
Cohesion: 0.32
Nodes (3): ProPresenterPresentationCue, .displayName, ProPresenterPresentationParser

### Community 119 - "VideoAssetMetadataLoader"
Cohesion: 0.31
Nodes (5): VideoAssetMetadataLoader, Metadata, MetadataError, cancelled, thumbnailFailed

### Community 120 - "DefaultBackgroundSettings"
Cohesion: 0.09
Nodes (23): DefaultBackgroundMeshStyle, .colors, daylightWaves, morningHaze, twilightWaves, violetDusk, .wavePoints, DefaultBackgroundMeshView (+15 more)

### Community 121 - "PlaylistEditorSheet"
Cohesion: 0.15
Nodes (8): LyricGradient, PlaylistEditorSheet, .allItemIDs, .availableItems, .availableSearchPlaceholder, .resolvedPlaylist, .showsMediaPreview, PlaylistMediaPreview

### Community 122 - "MediaAsset"
Cohesion: 0.17
Nodes (5): MediaAsset, .listLabel, .isYouTubeLink, MediaLibraryExpandedOverlay, .filteredAvailableItems

### Community 123 - "MediaLibraryPanelView.swift"
Cohesion: 0.15
Nodes (19): MediaLibraryGridToggle, ClipboardLinkReader, .string, ImageLibrarySection, .body, .isPlaylistFiltered, LocalFileThumbnailImage, LocalFileVideoThumbnail (+11 more)

### Community 125 - "SlideGridView"
Cohesion: 0.09
Nodes (17): LyricLanguage, .displayName, english, .id, spanish, unknown, SlideGridView, .slideZoomControl (+9 more)

### Community 128 - "LyricSlideLivePreview"
Cohesion: 0.13
Nodes (16): LyricPreviewBackgroundStyle, borderOnly, settingsDefault, LyricSlideLivePreview, .body, .compactCanvasPreview, .compactHeight, .cornerRadius (+8 more)

### Community 129 - "AppViewModel.swift"
Cohesion: 0.14
Nodes (10): PhotosPickerDisplayNameResolver, MacFileImportPanel, PickedImageFile, .transferRepresentation, PickedVideoFile, .transferRepresentation, VideoControlsReveal, Photos (+2 more)

### Community 131 - "AdaptivePresentationText"
Cohesion: 0.33
Nodes (3): AdaptivePresentationText, .body, .lines

### Community 136 - "LyricSlide"
Cohesion: 0.12
Nodes (12): LyricDocument, .attachedMediaCount, .hasAttachedMedia, .previewSnippet, .resolvedAttachedMediaAssetIDs, .slides, LyricSlide, LyricSlideMetadataPreservation (+4 more)

### Community 142 - "CodingKeys"
Cohesion: 0.18
Nodes (11): CodingKeys, effectAssignments, effectFallback, effectIntensity, effectSpeed, fallbackAnimation, transitionAssignments, transitionIntensity (+3 more)

### Community 146 - "SimplePlaySyncDisplayState"
Cohesion: 0.13
Nodes (17): .slideGridHeader, SimplePlayConnectionIndicator, .body, .shouldAnimateGlow, SimplePlayConnectionInfoSheet, .body, .state, .statusFooter (+9 more)

### Community 166 - "BibleSearchEngine"
Cohesion: 0.17
Nodes (5): BibleSearchHint, BibleSearchEngine, BibleSearchIndex, BibleSearchIndexEntry, .hintsSection

### Community 168 - "PresentationBackground"
Cohesion: 0.16
Nodes (13): PresentationBackground, .isYouTube, AppBackgroundAnimation, .transition, AppBackgroundView, .layerIdentity, .shellBackground, PresentationBackgroundLayer (+5 more)

### Community 169 - "MetalTextEffectRepresentable"
Cohesion: 0.12
Nodes (11): MetalTextEffectParameters, .isActive, MetalTextEffectRenderer, TextEffectUniformsMetal, MetalTextEffectSupport, MetalTextEffectContainer, .body, MetalTextEffectRepresentable (+3 more)

### Community 170 - "AnimatedPresentationText"
Cohesion: 0.11
Nodes (16): SlideTransitionState, .showsPersistentEffects, PresentationAnimationQuality, .effectFrameInterval, live, preview, ProTextRenderQuality, live (+8 more)

### Community 171 - "LyricEditorSlideCard"
Cohesion: 0.15
Nodes (12): CodingKeys, defaultAnimationProfile, defaultStyle, name, tagStyles, LyricEditorSlideCard, .body, .textConfiguration (+4 more)

### Community 173 - "LyricStyleProfile"
Cohesion: 0.13
Nodes (10): LyricStyleProfile, LyricImportResult, MarkdownLyricParser, .activeThemeName, SlideDetailEditorView, .activeStyle, .animationProfileBinding, .body (+2 more)

### Community 174 - "CodingKeys"
Cohesion: 0.10
Nodes (20): CodingKeys, fontDesign, fontFamily, fontWeight, horizontalAlignment, horizontalPaddingRatio, isAdaptiveScalingEnabled, lineSpacing (+12 more)

### Community 175 - "BackgroundContentMode"
Cohesion: 0.12
Nodes (16): BackgroundContentMode, auto, fill, fit, .id, .label, landscape, portrait (+8 more)

### Community 176 - "SlideAnimationProfile"
Cohesion: 0.11
Nodes (14): SlideAnimationProfile, assignments, .hasAnimations, .hasPersistentEffects, .hasProPersistentEffects, .hasTransition, .preferredEffectSelectionTarget, .preferredTransitionSelectionTarget (+6 more)

### Community 178 - ".init"
Cohesion: 0.13
Nodes (8): AppSettings, PresentationTextSettings, BiblePresentationSettings, LyricRepository, .storageDirectoryURL, LyricRepositoryProtocol, SettingsRepository, SettingsRepositoryProtocol

### Community 179 - "PresentationFontWeight"
Cohesion: 0.18
Nodes (10): PresentationFontWeight, bold, .id, .label, medium, regular, semibold, .nsWeight (+2 more)

### Community 181 - "CodingKeys"
Cohesion: 0.11
Nodes (18): CodingKeys, attachedMediaAssetIDs, colorSeed, createdAt, defaultBackgroundMediaAssetID, id, importedDefaultBackgroundMediaAssetID, language (+10 more)

### Community 182 - "BiblePresentationSheet"
Cohesion: 0.14
Nodes (11): BibleBookCatalog, BibleBookInfo, .id, BiblePresentationSheet, .availableVerseCount, .body, .filteredBooks, .manualPassageCard (+3 more)

### Community 183 - "LyricEditorHeaderBar"
Cohesion: 0.19
Nodes (11): LyricEditorChrome, LyricEditorHeaderBar, .body, LyricEditorHeaderButton, .body, LyricEditorNavRow, .body, MacLyricEditorHeaderChrome (+3 more)

### Community 184 - "BibleVersionIndex"
Cohesion: 0.21
Nodes (7): BiblePresentationSlide, BibleReadingSession, .canGoPreviousInStrip, .previewSlide, BibleVersionIndex, BibleSlideBuilder, .body

### Community 185 - "Image"
Cohesion: 0.18
Nodes (18): LocalImageCache, Entry, LocalFileImageBackground, .body, SlideWorkspaceMediaThumbnailImage, .body, SlideWorkspaceMediaVideoThumbnail, .body (+10 more)

### Community 186 - "TypewriterRevealText"
Cohesion: 0.24
Nodes (7): TypewriterRevealText, .body, .cursorVisible, .visibleCharacterCount, TypewriterTransitionModifier, .animatableData, View

### Community 187 - "LyricSlideTag"
Cohesion: 0.11
Nodes (16): LyricSlideTag, bridge, chorus, .displayName, .id, instrumental, intro, outro (+8 more)

### Community 189 - "MainView"
Cohesion: 0.05
Nodes (36): ContentView, .body, VideoPlaybackMode, loop, .loopsVideo, playOnce, .toggled, CenterPanelView (+28 more)

### Community 190 - "GlobalStyleEditorContent"
Cohesion: 0.14
Nodes (14): GlobalStyleEditorContent, .animationProfileBinding, .body, .currentSlide, .lyricDefaultAnimationBinding, .lyricSlides, .previewAnimationProfile, .previewSlideForDisplay (+6 more)

### Community 191 - "MediaLibraryLayout"
Cohesion: 0.29
Nodes (5): MediaLibraryLayout, .expandedGridColumns, .overlayPopTransition, .overlayScrimTransition, .expandedThumbSize

### Community 192 - "SlideTextStyle"
Cohesion: 0.13
Nodes (12): PresentationTextVerticalAlignment, bottom, center, .id, .label, .swiftUI, top, SlideTextStyle (+4 more)

### Community 195 - ".makeSlides"
Cohesion: 0.28
Nodes (4): LyricSlideLayoutEngine, PresentationTextConfiguration, .contentAlignment, PresentationTextMeasurer

### Community 197 - "SlideStyleControlsView"
Cohesion: 0.18
Nodes (9): WordFontSizeOverride, WordFontSizeResolver, SlideStyleControlsView, .fontSizeBinding, .horizontalMarginBinding, .layoutControls, .shadowControls, .verticalMarginBinding (+1 more)

### Community 198 - "AppLocale"
Cohesion: 0.06
Nodes (26): AppLocale, english, .id, .languageCode, .localizedName, portuguese, spanish, AppLocaleCatalog (+18 more)

### Community 199 - "PresentationBackgroundPreference"
Cohesion: 0.40
Nodes (4): PresentationBackgroundPreference, followSlideCue, manual, none

### Community 200 - "LyricPlaySyncMessageKind"
Cohesion: 0.14
Nodes (14): LyricPlaySyncMessageKind, airFrame, catalogRequest, catalogResponse, error, linkSection, linkSectionAck, mediaCatalogRequest (+6 more)

### Community 201 - "CodingKeys"
Cohesion: 0.15
Nodes (10): CodingKeys, linkedSectionID, order, preview, slideID, tag, text, SlideTextMarkup (+2 more)

### Community 202 - "EditorAdaptivePresentationText"
Cohesion: 0.25
Nodes (6): .body, .body, EditorAdaptivePresentationText, .body, .lines, .resolvedConfiguration

### Community 203 - "ClearerAnchorView"
Cohesion: 0.29
Nodes (3): NavigationSplitViewBackgroundClearer, ClearerAnchorView, View

### Community 204 - "PresentationTextHorizontalAlignment"
Cohesion: 0.18
Nodes (10): Alignment, PresentationTextHorizontalAlignment, center, .id, .label, leading, .swiftUI, .textAlignment (+2 more)

### Community 205 - "CodingKeys"
Cohesion: 0.15
Nodes (13): CodingKeys, animationProfile, backgroundMediaAssetID, id, importedBackgroundMediaAssetID, order, proPresenterLabel, simplePlaySectionID (+5 more)

### Community 206 - "ExternalDisplayInfo"
Cohesion: 0.29
Nodes (5): ExternalDisplayInfo, .resolutionDescription, DisplayInfoSheet, .body, .statusDescription

### Community 207 - "GlobalStyleEditorView"
Cohesion: 0.24
Nodes (4): KeyboardDismissal, GlobalStyleEditorView, .body, .hasStyleChanges

### Community 209 - ".videoID"
Cohesion: 0.13
Nodes (6): CharacterSet, YouTubeLinkParser, .embedOrigin, .activePresentationBackground, .mediaPreview, .body

### Community 210 - "BackgroundFitToolbar"
Cohesion: 0.18
Nodes (12): BackgroundFitBadgeLabel, .body, BackgroundFitToggleLabel, .body, BackgroundFitToolbar, .body, Constants, .expandedOptions (+4 more)

### Community 211 - ".activateBackgroundAsset"
Cohesion: 0.26
Nodes (4): SlideWorkspaceMediaTile, .body, .kindIcon, .kindLabel

### Community 212 - "PlaylistPickerSheet"
Cohesion: 0.15
Nodes (11): ProPresenterImportSummary, PlaylistPickerSheet, .body, .createPlaylistCard, .filteredPlaylists, .importErrorBinding, .importSuccessBinding, .isSearching (+3 more)

### Community 215 - "BlurredBackgroundLayer"
Cohesion: 0.18
Nodes (12): ConfigurableDefaultGradientView, .body, .layerIdentity, .body, .body, BlurredBackgroundLayer, .body, BlurredBackgroundModifier (+4 more)

### Community 217 - "StickyPreviewEditorLayout"
Cohesion: 0.29
Nodes (5): .canvasAspectRatio, StickyPreviewEditorLayout, .body, .previewSection, .stickyBackground

### Community 220 - "MediaAssetKind"
Cohesion: 0.18
Nodes (4): MediaAssetKind, image, video, MediaDisplayName

### Community 221 - ".scaleToFit"
Cohesion: 0.29
Nodes (4): PresentationLayout, .presentationLayoutCanvasSize, .body, .canvasSize

### Community 222 - "content"
Cohesion: 0.40
Nodes (5): content, GlassCapsuleToolbar, .body, .body, .body

### Community 224 - "TextAnimationTarget"
Cohesion: 0.14
Nodes (11): AnimationApplyScope, allSlides, currentSlide, .id, .label, TextAnimationTarget, all, .label (+3 more)

### Community 227 - "PresentationState"
Cohesion: 0.29
Nodes (6): PresentationState, BiblePresentationFooterView, .body, PresentationContentView, .body, .textConfiguration

### Community 228 - "ScaledToFitWidthModifier"
Cohesion: 0.32
Nodes (4): NaturalWidthPreferenceKey, ScaledToFitWidthModifier, .scaleAmount, View

### Community 233 - "BibleVersionDisplayFormatter"
Cohesion: 0.29
Nodes (4): BibleVersionDisplayFormatter, .prettyDisplayName, String, .nilIfEmpty

### Community 234 - ".saveSettings"
Cohesion: 0.15
Nodes (9): .bibleAnimationBinding, .bibleStyleBinding, .styleSection, .manualModeBinding, .body, SettingsSheet, .body, .languagePickerSelection (+1 more)

### Community 235 - "ThemeSavePromptSheet"
Cohesion: 0.33
Nodes (4): ThemeSavePromptSheet, .header, .themeNameField, .trimmedThemeName

### Community 237 - "GlassPanel.swift"
Cohesion: 0.17
Nodes (8): .body, GlassControlBorderModifier, GlassControlChrome, GlassToolbarMetrics, .controlHeight, View, .expandedSearchField, .body

### Community 238 - "WorkspaceDevice"
Cohesion: 0.67
Nodes (3): WorkspaceDevice, .isPad, .isPhone

### Community 240 - "CodingKeys"
Cohesion: 0.20
Nodes (10): LyricPlaySyncMediaKind, image, video, ShowMediaCommand, CodingKeys, assetID, hideLyrics, kind (+2 more)

### Community 241 - "Kind"
Cohesion: 0.33
Nodes (6): Kind, blank, lowerThirdLabel, lyrics, mediaFile, other

### Community 243 - "GlassToolbarIconSize"
Cohesion: 0.40
Nodes (5): GlassToolbarIconSize, .frameSize, .iconFont, prominent, regular

## Knowledge Gaps
- **565 isolated node(s):** `.displayMonitorInterval`, `.canBecomeKey`, `.canBecomeMain`, `.isExternalDisplayConnected`, `.defaultValue` (+560 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 640 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **16 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AppViewModel` connect `AppViewModel` to `ExternalDisplayManager`, `AppViewModel.swift`, `LyricTheme`, `YouTubePlaybackController`, `LyricEditorView`, `LyricPlaySyncServer`, `LyricSlide`, `LyricSlideCatalogItem`, `PresentationVideoControls`, `.seekVideo`, `LyricsLibraryPanelView`, `VideoPlaybackController`, `SimplePlaySyncDisplayState`, `.loadInitialData`, `LyricPlaySyncProtocol.swift`, `BibleSearchEngine`, `LyricSectionSource`, `PresentationBackground`, `LibraryPlaylist`, `MetalTextEffectRepresentable`, `LyricStyleProfile`, `.init`, `BibleXMLDocumentPicker`, `BiblePresentationSheet`, `BibleVersionIndex`, `MainView`, `GlobalStyleEditorContent`, `Identifiable`, `.normalize`, `AppLocale`, `PresentationBackgroundPreference`, `CodingKeys`, `ExternalDisplayInfo`, `GlobalStyleEditorView`, `.videoID`, `.activateBackgroundAsset`, `PlaylistPickerSheet`, `MediaAssetKind`, `.scaleToFit`, `PresentationState`, `LibraryPlaylistKind`, `MediaAssetKind`, `.saveSettings`, `BibleSlideGridView`, `PresentationPreviewView`, `PlaylistEditorSheet`, `MediaAsset`, `MediaLibraryPanelView.swift`, `SlideGridView`?**
  _High betweenness centrality (0.362) - this node is a cross-community bridge._
- **Are the 19 inferred relationships involving `AppViewModel` (e.g. with `.body` and `LvoqShowApp`) actually correct?**
  _`AppViewModel` has 19 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.displayMonitorInterval`, `.canBecomeKey`, `.canBecomeMain` to the rest of the system?**
  _565 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `ExternalDisplayManager` be split into smaller, more focused modules?**
  _Cohesion score 0.07040328092959672 - nodes in this community are weakly interconnected._
- **Why does `SwiftUI` connect `SwiftUI` to `LyricSlideLivePreview`, `AppViewModel.swift`, `AdaptivePresentationText`, `LyricEditorView`, `.font`, `LyricSlide`, `LyricCardView`, `SimplePlaySyncDisplayState`, `DefaultBackgroundSettings`, `BibleTransitionStyleSection`, `EditorAdaptivePresentationText.swift`, `LibraryMorphSearchHeader`, `TextAnimationEffects.swift`, `Foundation`, `PresentationBackground`, `MetalTextEffectRepresentable`, `LyricEditorSlideCard`, `LyricStyleProfile`, `YouTubeEmbedBackgroundView.swift`, `BibleXMLDocumentPicker`, `BiblePresentationSheet`, `LyricEditorHeaderBar`, `Image`, `TypewriterRevealText`, `ProTextSegmentView`, `MainView`, `SlideStyleControlsView`, `AppLocale`, `SlideTransitionTextContainer`, `ExternalDisplayInfo`, `GlobalStyleEditorView`, `BackgroundFitToolbar`, `BlurredBackgroundLayer`, `StickyPreviewEditorLayout`, `PlaylistGlassModal.swift`, `PresentationState`, `ScaledToFitWidthModifier`, `LibraryPlaylistKind`, `ThemeSavePromptSheet`, `BibleSlideGridView`, `GlassPanel.swift`, `TextAnimationEditorSection`, `.normalize`, `SlideAttachedMediaCueView`, `DefaultBackgroundSettings`, `PlaylistEditorSheet`, `SlideWorkspaceMissingMediaTile`, `MediaLibraryPanelView.swift`, `SlideGridView`?**
  _High betweenness centrality (0.205) - this node is a cross-community bridge._
- **Are the 9 inferred relationships involving `MediaAsset` (e.g. with `.addYouTubeBackground()` and `.importImageFiles()`) actually correct?**
  _`MediaAsset` has 9 INFERRED edges - model-reasoned connections that need verification._
- **Should `.`import`` be split into smaller, more focused modules?**
  _Cohesion score 0.13675213675213677 - nodes in this community are weakly interconnected._