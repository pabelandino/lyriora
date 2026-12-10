# Graph Report - LvoqShow  (2026-12-10)

## Corpus Check
- 158 files · ~76,155 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 10 file(s) not represented in the graph (top: (none) 2, .xcstrings 2, .pro 2)

## Summary
- 2319 nodes · 5107 edges · 140 communities (126 shown, 14 thin omitted)
- Extraction: 88% EXTRACTED · 12% INFERRED · 0% AMBIGUOUS · INFERRED: 620 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `fe839b55`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- ExternalDisplayManager
- CodingKeys
- LyricTheme
- Entry
- .configure
- LyricEditorView
- .font
- LyricPlaySyncServer
- AppViewModel
- LyricPlaySyncServer.swift
- BibleVerseLocation
- SlideWorkspaceMediaTile
- ZipError
- TestError
- GlassCircleIcon
- Tier
- DefaultBackgroundPreset
- LyricsLibraryPanelView
- VideoPlaybackController
- SwiftUI
- LyricImportError
- GlassIconButton
- ExplicitLinePresentationText
- DefaultBackgroundSettings
- ImportError
- .styleSection
- EditorAdaptivePresentationText.swift
- PresentationFontDesign
- LoopingVideoBackgroundRepresentable
- AppLocale
- AppLocalization.swift
- View
- SlideTextStyle
- LyricPlaySyncProtocol.swift
- MediaSectionKind
- LibraryMorphSearchHeader
- CenterPanelView
- TextAnimationEffects.swift
- Foundation
- TextEffectUniforms
- YouTubeThumbnailView
- LibraryPlaylist
- Settings
- VideoPlaybackMode
- .body
- WorkspaceMediaBundle
- ProPresenterZipInflater.swift
- .body
- .body
- YouTubePlaybackController
- MainView.swift
- BibleXMLDocumentPicker
- LyrioraUITests
- Equatable
- TextAnimationKind
- ProTextSegmentView
- ProPresenterZipReader
- Identifiable
- SlideTransitionTextContainer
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
- DefaultBackgroundMeshStyle
- PlaylistEditorSheet
- MediaAsset
- MediaLibraryPanelView.swift
- LyricLanguage
- CLAUDE.md
- .claude/CLAUDE.md
- LyricSlideLivePreview
- AppViewModel.swift
- PresentationTextConfiguration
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
- RichTextSlide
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
- L10n
- LyricPlaySyncMessageKind
- CodingKeys
- PresentationTextHorizontalAlignment
- CodingKeys
- GlobalStyleEditorView
- .videoID
- BackgroundFitToolbar
- .activateBackgroundAsset
- PlaylistPickerSheet
- BlurredBackgroundLayer
- StickyPreviewEditorLayout
- MediaAssetKind
- SlideThumbnailView
- content
- MacWindowConfigurator
- ScaledToFitWidthModifier
- BibleVersionDisplayFormatter
- SettingsSheet
- ThemeSavePromptSheet
- GlassPanel.swift
- WorkspaceCompactLayout.swift
- LyricPlaySyncMediaKind
- Kind
- GlassToolbarIconSize
- SlideAttachedMediaCueView
- SlideWorkspaceMissingMediaTile

## God Nodes (most connected - your core abstractions)
1. `AppViewModel` - 244 edges
2. `MediaAsset` - 77 edges
3. `TextAnimationKind` - 70 edges
4. `LyricSlide` - 62 edges
5. `Image` - 61 edges
6. `SlideAnimationProfile` - 61 edges
7. `LyricEditorView` - 58 edges
8. `ExternalDisplayManager` - 41 edges
9. `TextAnimationEditorSection` - 40 edges
10. `PresentationTextConfiguration` - 38 edges

## Surprising Connections (you probably didn't know these)
- `.availableVerseCount` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Bible/BiblePresentationSheet.swift → LvoqShow/ViewModels/AppViewModel.swift
- `.activeTheme` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Modals/LyricEditorView.swift → LvoqShow/ViewModels/AppViewModel.swift
- `.allItemIDs` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Modals/PlaylistSheets.swift → LvoqShow/ViewModels/AppViewModel.swift
- `.resolvedPlaylist` --references--> `AppViewModel`  [INFERRED]
  LvoqShow/Views/Modals/PlaylistSheets.swift → LvoqShow/ViewModels/AppViewModel.swift
- `.searchCard` --calls--> `Image`  [INFERRED]
  LvoqShow/Views/Bible/BiblePresentationSheet.swift → LvoqShow/Views/Components/YouTubeEmbedBackgroundView.swift

## Import Cycles
- None detected.

## Communities (140 total, 14 thin omitted)

### Community 0 - "ExternalDisplayManager"
Cohesion: 0.07
Nodes (17): ExternalDisplayDiscovery, ExternalDisplayMetrics, Source, liveContainer, liveWindow, sceneCoordinateSpace, screenBounds, ExternalDisplayManager (+9 more)

### Community 1 - "CodingKeys"
Cohesion: 0.12
Nodes (13): CodingKeys, assetID, hideLyrics, kind, projectID, sectionID, PendingLyricMediaLinks, ProPresenterImportOptions (+5 more)

### Community 2 - "LyricTheme"
Cohesion: 0.19
Nodes (4): LyricTheme, ThemeRepository, ThemeRepositoryProtocol, .recentBibleThemes

### Community 3 - "Entry"
Cohesion: 0.25
Nodes (6): LocalImageCache, BoxedEntry, CacheKey, Entry, .body, .body

### Community 4 - ".configure"
Cohesion: 0.31
Nodes (3): VideoSeekRequest, VideoProgressReporter, VideoPlayerConfigurator

### Community 5 - "LyricEditorView"
Cohesion: 0.06
Nodes (34): LyricEditorNavigationOption, .id, lyrics, .systemImage, .title, typography, EditorCard, .cardBackground (+26 more)

### Community 6 - ".font"
Cohesion: 0.31
Nodes (6): PresentationFontPicker, .body, PresentationFontPickerMetrics, PresentationFontPickerSheet, .body, .body

### Community 8 - "AppViewModel"
Cohesion: 0.05
Nodes (25): LyricEditorLaunch, ShowSlideCommand, AppViewModel, .airSignature, .bibleSlides, .canRestoreImportedSlideBackground, .canRestoreSlideBackgroundCue, .hasControllableVideoBackgroundSelected (+17 more)

### Community 9 - "LyricPlaySyncServer.swift"
Cohesion: 0.25
Nodes (7): LyricPlaySyncTransportError, emptyResponse, .errorDescription, noLyrioraHost, unexpectedResponse, Network, OSLog

### Community 10 - "BibleVerseLocation"
Cohesion: 0.21
Nodes (6): BibleSearchHint, BibleSearchHintKind, reference, textMatch, BibleVerseLocation, .hintsSection

### Community 11 - "SlideWorkspaceMediaTile"
Cohesion: 0.21
Nodes (7): SlideWorkspaceMediaThumbnailImage, SlideWorkspaceMediaTile, .body, .kindIcon, .kindLabel, .mediaPreview, SlideWorkspaceMediaVideoThumbnail

### Community 12 - "ZipError"
Cohesion: 0.29
Nodes (7): ZipError, entryTooLarge, .errorDescription, invalidArchive, missingEntry, unreadableEntry, unsupportedCompression

### Community 13 - "TestError"
Cohesion: 0.20
Nodes (6): LocalImageDecoderTests, TestError, failedToCreateContext, failedToCreateDestination, failedToCreateImage, failedToWriteJPEG

### Community 14 - "GlassCircleIcon"
Cohesion: 0.27
Nodes (7): GlassCircleIcon, .collapsedSearchButton, .controlSize, .body, MediaLibraryGridToggle, .body, .body

### Community 15 - "Tier"
Cohesion: 0.24
Nodes (5): LocalImageDecoder, Tier, .maxPixelSize, presentation, thumbnail

### Community 16 - "DefaultBackgroundPreset"
Cohesion: 0.20
Nodes (9): DefaultBackgroundPreset, daylightWaves, .id, .isAdaptive, .label, meshWaves, morningHaze, twilightWaves (+1 more)

### Community 17 - "LyricsLibraryPanelView"
Cohesion: 0.40
Nodes (5): LyricsLibraryPanelView, .deleteAlertBinding, .filteredLyrics, .isPlaylistFiltered, .isSearching

### Community 18 - "VideoPlaybackController"
Cohesion: 0.09
Nodes (9): VideoDurationFormatter, VideoPlaybackController, .body, PresentationVideoControls, .activeDuration, .body, .displayedCurrentTime, .sliderBinding (+1 more)

### Community 19 - "SwiftUI"
Cohesion: 0.18
Nodes (6): AppKit, AVFoundation, AVKit, GlassMorphAnimation, SwiftUI, UIKit

### Community 20 - "LyricImportError"
Cohesion: 0.40
Nodes (5): LyricImportError, empty, .errorDescription, notText, unsupportedContent

### Community 21 - "GlassIconButton"
Cohesion: 0.24
Nodes (8): .presentationToolbar, GlassIconButton, .body, Constants, PresentationActionsToolbar, .body, .clearActionsCapsule, .videoControlsCapsule

### Community 22 - "ExplicitLinePresentationText"
Cohesion: 0.60
Nodes (3): ExplicitLinePresentationText, .body, .renderedFontSize

### Community 23 - "DefaultBackgroundSettings"
Cohesion: 0.20
Nodes (15): DefaultBackgroundSettings, ThemeGalleryView, .body, ThemeMiniPreview, ThemePickerCard, .body, ThemePickerMenu, .body (+7 more)

### Community 24 - "ImportError"
Cohesion: 0.50
Nodes (4): ImportError, emptyPlaylist, .errorDescription, missingIndex

### Community 25 - ".styleSection"
Cohesion: 0.31
Nodes (5): .styleSection, BibleThemeQuickPicker, .body, BibleTransitionStyleSection, .body

### Community 26 - "EditorAdaptivePresentationText.swift"
Cohesion: 0.22
Nodes (9): .body, EditorAdaptivePresentationText, .body, EditorPreviewSizing, exact, scaledApproximation, EnvironmentValues, .previewContainerSize (+1 more)

### Community 27 - "PresentationFontDesign"
Cohesion: 0.25
Nodes (7): PresentationFontDesign, `default`, .id, .label, monospaced, rounded, serif

### Community 28 - "LoopingVideoBackgroundRepresentable"
Cohesion: 0.19
Nodes (5): LoopingVideoBackground, .body, LoopingVideoBackgroundRepresentable, Coordinator, LoopingVideoPlayerView

### Community 29 - "AppLocale"
Cohesion: 0.25
Nodes (8): AppLocale, english, .id, .languageCode, .localizedName, portuguese, spanish, AppLocaleCatalog

### Community 30 - "AppLocalization.swift"
Cohesion: 0.25
Nodes (5): AppLocaleEnvironmentModifier, AppLocalization, .environmentLocale, .resolvedLocale, View

### Community 31 - "View"
Cohesion: 0.39
Nodes (4): PlaylistImagePreview, PlaylistMediaPreview, .body, PlaylistVideoPreview

### Community 32 - "SlideTextStyle"
Cohesion: 0.29
Nodes (4): SlideTextStyle, .fontSize, CodableColor, .color

### Community 33 - "LyricPlaySyncProtocol.swift"
Cohesion: 0.19
Nodes (9): LinkSectionCommand, LyricAirSnapshot, LyricPlaySync, LyricPlaySyncCodec, LyricPlaySyncMessage, LyricSlideCatalog, LyricSlideCatalogItem, .displayText (+1 more)

### Community 34 - "MediaSectionKind"
Cohesion: 0.32
Nodes (5): MediaSectionFramesKey, .defaultValue, MediaSectionKind, images, videos

### Community 35 - "LibraryMorphSearchHeader"
Cohesion: 0.13
Nodes (13): Layout, LibraryMorphSearchHeader, .isSearchActive, .resolvedHorizontalPadding, .resolvedTitleIconSize, .searchSlot, .titleLabel, LibraryPanelMetrics (+5 more)

### Community 36 - "CenterPanelView"
Cohesion: 0.33
Nodes (6): CenterPanelView, .slideGridSection, WorkspaceDisplayToolbar, .displayButtonAccessibilityLabel, .iPadPortraitDetailWorkspace, .iPhoneLandscapeDetailWorkspace

### Community 37 - "TextAnimationEffects.swift"
Cohesion: 0.13
Nodes (10): AnimatedTextSegmentModifier, SequentialWordTransitionModifier, .animatableData, .layoutSegmentIndex, .layoutTotalWords, SlideTransitionModifier, .animatableData, TextAnimationEffects (+2 more)

### Community 38 - "Foundation"
Cohesion: 0.12
Nodes (10): CoreGraphics, Foundation, ImageIO, LvoqShow, AppBranding, .displayName, YouTubeMetadataLoader, OEmbedResponse (+2 more)

### Community 39 - "TextEffectUniforms"
Cohesion: 0.18
Nodes (9): lyricTextFragment(), TextEffectUniforms, chromaticStrength, glitchStrength, glowStrength, scanlineStrength, time, VertexOut (+1 more)

### Community 41 - "LibraryPlaylist"
Cohesion: 0.13
Nodes (7): LibraryPlaylist, PlaylistRepository, PlaylistRepositoryProtocol, .activeLyricMediaScopeDescription, ProPresenterImportSummary, .filteredAssets, .filteredAssets

### Community 42 - "Settings"
Cohesion: 0.33
Nodes (5): Settings, .languageFooter, .languageSection, .languageSystem, .languageSection

### Community 43 - "VideoPlaybackMode"
Cohesion: 0.33
Nodes (5): VideoPlaybackMode, loop, .loopsVideo, playOnce, .toggled

### Community 45 - "WorkspaceMediaBundle"
Cohesion: 0.50
Nodes (3): WorkspaceMediaBundle, .isEmpty, .totalCount

### Community 47 - ".body"
Cohesion: 0.50
Nodes (3): .body, GlassCapsuleToolbar, .body

### Community 49 - "YouTubePlaybackController"
Cohesion: 0.07
Nodes (20): ResolvedBackgroundContentMode, fill, fit, YouTubePlaybackController, .resolvedMode, YouTubeEmbedBackgroundView, .body, .playbackRequest (+12 more)

### Community 53 - "BibleXMLDocumentPicker"
Cohesion: 0.12
Nodes (9): BibleImportPresentation, BibleImportRootModifier, BibleXMLDocumentPicker, Coordinator, UIViewController, View, NavigationSplitViewBackgroundClearer, ClearerAnchorView (+1 more)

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
Cohesion: 0.17
Nodes (6): ProPresenterZipEntry, ProPresenterZipReader, CentralDirectoryRecord, EndOfCentralDirectory, Zip64EndOfCentralDirectory, Zip64ExtraField

### Community 65 - "Identifiable"
Cohesion: 0.14
Nodes (8): BibleVersionManifest, BibleVersionRepository, .importableContentTypes, BibleVersionRepositoryProtocol, String, .nilIfEmpty, .selectedBibleVersion, .versionHeader

### Community 75 - "SlideTransitionTextContainer"
Cohesion: 0.13
Nodes (13): SlideTransitionTiming, State, failed, ready, starting, stopped, SlideTransitionTextContainer, .body (+5 more)

### Community 95 - "ParsedSlideText"
Cohesion: 0.13
Nodes (8): ParsedSlideText, .isEmpty, .totalWordCount, SlideTextTokenizer, TextAnimationSelectionResolver, .wordCount, .parsedSampleText, .scopeTargets

### Community 96 - "PlaylistGlassModal.swift"
Cohesion: 0.10
Nodes (21): .body, PlaylistGlassEmptyState, .body, PlaylistGlassNameField, .body, PlaylistGlassRowButton, .body, PlaylistGlassSearchField (+13 more)

### Community 98 - "PlayerLayerView"
Cohesion: 0.20
Nodes (6): AVPlayerLayerRepresentable, PlayerLayerView, .layerClass, .playerLayer, .body, AVPlayerViewRepresentable

### Community 102 - "LibraryPlaylistKind"
Cohesion: 0.11
Nodes (14): LibraryPlaylistKind, image, lyric, .systemImage, .title, video, GlassOverflowMenu, Action (+6 more)

### Community 103 - "MediaAssetKind"
Cohesion: 0.25
Nodes (5): .index, MediaIndexEntry, MediaRepository, MediaRepositoryError, invalidYouTubeLink

### Community 108 - "BibleSlideGridView"
Cohesion: 0.14
Nodes (12): BibleSlideGridView, .body, .canGoNext, .header, .slideCounterLabel, .thumbnailWidth, BibleSlideThumbnailView, .borderColor (+4 more)

### Community 109 - "LyricImportParser"
Cohesion: 0.18
Nodes (4): LyricClipboardImporter, LyricImportParser, ParsedSections, LyricSectionParseResult

### Community 112 - "PresentationFontFamily"
Cohesion: 0.10
Nodes (21): PresentationFontFamily, americanTypewriter, arial, avenirNext, baskerville, courierNew, didot, futura (+13 more)

### Community 113 - "TextAnimationEditorSection"
Cohesion: 0.09
Nodes (19): TextAnimationEditorSection, .activeEffectKind, .activeTransitionKind, .animationResetToolbar, .animationStatusSummary, .body, .defaultTransitionControls, .effectAssignmentControls (+11 more)

### Community 114 - "MediaThumbnailView"
Cohesion: 0.10
Nodes (16): MediaThumbnailLayoutStyle, expandedGrid, listRail, MediaThumbnailView, .body, .cornerRadius, .expandedGridBody, .listRailBody (+8 more)

### Community 115 - "PresentationPreviewView"
Cohesion: 0.09
Nodes (22): ExternalDisplayInfo, .resolutionDescription, .presentationLayoutCanvasSize, PresentationState, BiblePresentationFooterView, .body, .body, PresentationContentView (+14 more)

### Community 116 - ".normalize"
Cohesion: 0.12
Nodes (12): LibrarySearch, LyricDocument, .searchableText, LibrarySearchHighlight, HighlightedSearchSnippetText, .body, Layout, .trailingControlInset (+4 more)

### Community 117 - "ProPresenterPresentationParser"
Cohesion: 0.17
Nodes (4): ProPresenterPresentationCue, .displayName, ProPresenterPresentationParser, ProPresenterPresentationParserTests

### Community 119 - "VideoAssetMetadataLoader"
Cohesion: 0.27
Nodes (6): VideoAssetMetadataLoader, Metadata, MetadataError, cancelled, thumbnailFailed, .body

### Community 120 - "DefaultBackgroundMeshStyle"
Cohesion: 0.18
Nodes (11): DefaultBackgroundMeshStyle, .colors, daylightWaves, morningHaze, twilightWaves, violetDusk, .wavePoints, DefaultBackgroundMeshView (+3 more)

### Community 121 - "PlaylistEditorSheet"
Cohesion: 0.15
Nodes (8): LyricGradient, PlaylistEditorSheet, .allItemIDs, .availableItems, .availableSearchPlaceholder, .body, .resolvedPlaylist, .showsMediaPreview

### Community 122 - "MediaAsset"
Cohesion: 0.16
Nodes (3): MediaLibraryExpandedOverlay, VideoLibrarySection, .isPlaylistFiltered

### Community 123 - "MediaLibraryPanelView.swift"
Cohesion: 0.13
Nodes (18): ClipboardLinkReader, .string, ImageLibrarySection, .isPlaylistFiltered, LocalFileThumbnailImage, LocalFileVideoThumbnail, MediaImportContentTypes, .videosAndAudio (+10 more)

### Community 125 - "LyricLanguage"
Cohesion: 0.13
Nodes (12): LyricLanguage, .displayName, english, .id, spanish, unknown, SlideDetailEditorView, .activeStyle (+4 more)

### Community 128 - "LyricSlideLivePreview"
Cohesion: 0.13
Nodes (16): LyricPreviewBackgroundStyle, borderOnly, settingsDefault, LyricSlideLivePreview, .body, .compactCanvasPreview, .compactHeight, .cornerRadius (+8 more)

### Community 129 - "AppViewModel.swift"
Cohesion: 0.14
Nodes (10): PhotosPickerDisplayNameResolver, MacFileImportPanel, PickedImageFile, .transferRepresentation, PickedVideoFile, .transferRepresentation, VideoControlsReveal, Photos (+2 more)

### Community 131 - "PresentationTextConfiguration"
Cohesion: 0.22
Nodes (8): PresentationTextConfiguration, .contentAlignment, PresentationTextMeasurer, AdaptivePresentationText, .body, .lines, .body, .lines

### Community 136 - "LyricSlide"
Cohesion: 0.13
Nodes (10): LyricDocument, .attachedMediaCount, .hasAttachedMedia, .previewSnippet, .resolvedAttachedMediaAssetIDs, .slides, LyricSlide, LyricSlideMetadataPreservation (+2 more)

### Community 142 - "CodingKeys"
Cohesion: 0.18
Nodes (11): CodingKeys, effectAssignments, effectFallback, effectIntensity, effectSpeed, fallbackAnimation, transitionAssignments, transitionIntensity (+3 more)

### Community 146 - "SimplePlaySyncDisplayState"
Cohesion: 0.07
Nodes (26): SlideGridView, .slideGridHeader, .slideZoomControl, .thumbnailWidth, .workspaceHasTimelineContent, SlideWorkspaceItem, .id, media (+18 more)

### Community 166 - "BibleSearchEngine"
Cohesion: 0.19
Nodes (4): BibleSearchEngine, BibleSearchIndex, BibleSearchIndexEntry, .searchBinding

### Community 168 - "PresentationBackground"
Cohesion: 0.20
Nodes (10): PresentationBackground, .isYouTube, AppBackgroundAnimation, .transition, PresentationBackgroundLayer, .layerIdentity, ToggleablePresentationBackgroundLayer, .body (+2 more)

### Community 169 - "MetalTextEffectRepresentable"
Cohesion: 0.13
Nodes (11): MetalTextEffectParameters, .isActive, MetalTextEffectRenderer, TextEffectUniformsMetal, MetalTextEffectSupport, MetalTextEffectContainer, .body, MetalTextEffectRepresentable (+3 more)

### Community 170 - "AnimatedPresentationText"
Cohesion: 0.10
Nodes (16): SlideTransitionState, .showsPersistentEffects, PresentationAnimationQuality, .effectFrameInterval, live, preview, ProTextRenderQuality, live (+8 more)

### Community 171 - "LyricEditorSlideCard"
Cohesion: 0.15
Nodes (12): CodingKeys, defaultAnimationProfile, defaultStyle, name, tagStyles, LyricEditorSlideCard, .body, .textConfiguration (+4 more)

### Community 173 - "LyricStyleProfile"
Cohesion: 0.16
Nodes (6): LyricStyleProfile, LyricImportResult, MarkdownLyricParser, .activeThemeName, .importSection, LvoqShowTests

### Community 174 - "CodingKeys"
Cohesion: 0.10
Nodes (20): CodingKeys, fontDesign, fontFamily, fontWeight, horizontalAlignment, horizontalPaddingRatio, isAdaptiveScalingEnabled, lineSpacing (+12 more)

### Community 175 - "BackgroundContentMode"
Cohesion: 0.15
Nodes (13): BackgroundContentMode, auto, fill, fit, .id, .label, landscape, portrait (+5 more)

### Community 176 - "SlideAnimationProfile"
Cohesion: 0.09
Nodes (18): SlideAnimationProfile, assignments, .hasAnimations, .hasPersistentEffects, .hasProPersistentEffects, .hasTransition, .preferredEffectSelectionTarget, .preferredTransitionSelectionTarget (+10 more)

### Community 177 - "RichTextSlide"
Cohesion: 0.17
Nodes (4): ProPresenterParsedPresentation, .hasImportableContent, RichTextSlide, RTFLyricBridge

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
Cohesion: 0.13
Nodes (12): BibleBookCatalog, BibleBookInfo, .id, BiblePresentationSheet, .availableVerseCount, .bibleAnimationBinding, .bibleStyleBinding, .body (+4 more)

### Community 183 - "LyricEditorHeaderBar"
Cohesion: 0.19
Nodes (11): LyricEditorChrome, LyricEditorHeaderBar, .body, LyricEditorHeaderButton, .body, LyricEditorNavRow, .body, MacLyricEditorHeaderChrome (+3 more)

### Community 184 - "BibleVersionIndex"
Cohesion: 0.24
Nodes (6): BiblePresentationSlide, BibleReadingSession, .canGoPreviousInStrip, .previewSlide, BibleVersionIndex, BibleSlideBuilder

### Community 185 - "Image"
Cohesion: 0.33
Nodes (6): LocalFileImageBackground, .body, .body, Image, .body, .body

### Community 186 - "TypewriterRevealText"
Cohesion: 0.24
Nodes (7): TypewriterRevealText, .body, .cursorVisible, .visibleCharacterCount, TypewriterTransitionModifier, .animatableData, View

### Community 187 - "LyricSlideTag"
Cohesion: 0.12
Nodes (16): LyricSlideTag, bridge, chorus, .displayName, .id, instrumental, intro, outro (+8 more)

### Community 189 - "MainView"
Cohesion: 0.31
Nodes (6): MainView, .adaptiveWorkspace, .iPadPortraitWorkspace, .iPhoneLandscapeWorkspace, .iPhonePortraitPrompt, .landscapeWorkspace

### Community 190 - "GlobalStyleEditorContent"
Cohesion: 0.10
Nodes (19): AnimationApplyScope, allSlides, currentSlide, .id, .label, GlobalStyleEditorContent, .animationProfileBinding, .body (+11 more)

### Community 191 - "MediaLibraryLayout"
Cohesion: 0.33
Nodes (5): MediaLibraryLayout, .expandedGridColumns, .overlayPopTransition, .overlayScrimTransition, .expandedThumbSize

### Community 192 - "SlideTextStyle"
Cohesion: 0.20
Nodes (8): PresentationTextVerticalAlignment, bottom, center, .id, .label, .swiftUI, top, SlideTextStyle

### Community 196 - ".normalize"
Cohesion: 0.15
Nodes (3): ProPresenterMediaLinking, ProPresenterPlaylistImporter, LoadedPresentation

### Community 197 - "SlideStyleControlsView"
Cohesion: 0.18
Nodes (9): WordFontSizeOverride, WordFontSizeResolver, SlideStyleControlsView, .fontSizeBinding, .horizontalMarginBinding, .layoutControls, .shadowControls, .verticalMarginBinding (+1 more)

### Community 198 - "L10n"
Cohesion: 0.20
Nodes (8): L10n, App, .displayName, Main, .rotateIPhoneBody, .rotateIPhoneTitle, LvoqShowApp, .body

### Community 200 - "LyricPlaySyncMessageKind"
Cohesion: 0.14
Nodes (14): LyricPlaySyncMessageKind, airFrame, catalogRequest, catalogResponse, error, linkSection, linkSectionAck, mediaCatalogRequest (+6 more)

### Community 201 - "CodingKeys"
Cohesion: 0.15
Nodes (10): CodingKeys, linkedSectionID, order, preview, slideID, tag, text, SlideTextMarkup (+2 more)

### Community 204 - "PresentationTextHorizontalAlignment"
Cohesion: 0.18
Nodes (10): Alignment, PresentationTextHorizontalAlignment, center, .id, .label, leading, .swiftUI, .textAlignment (+2 more)

### Community 205 - "CodingKeys"
Cohesion: 0.15
Nodes (13): CodingKeys, animationProfile, backgroundMediaAssetID, id, importedBackgroundMediaAssetID, order, proPresenterLabel, simplePlaySectionID (+5 more)

### Community 207 - "GlobalStyleEditorView"
Cohesion: 0.31
Nodes (4): KeyboardDismissal, GlobalStyleEditorView, .body, .hasStyleChanges

### Community 209 - ".videoID"
Cohesion: 0.15
Nodes (4): CharacterSet, YouTubeLinkParser, .embedOrigin, .activePresentationBackground

### Community 210 - "BackgroundFitToolbar"
Cohesion: 0.18
Nodes (12): BackgroundFitBadgeLabel, .body, BackgroundFitToggleLabel, .body, BackgroundFitToolbar, .body, Constants, .expandedOptions (+4 more)

### Community 211 - ".activateBackgroundAsset"
Cohesion: 0.16
Nodes (4): PresentationBackgroundPreference, followSlideCue, manual, none

### Community 212 - "PlaylistPickerSheet"
Cohesion: 0.14
Nodes (9): PlaylistPickerSheet, .createPlaylistCard, .filteredPlaylists, .importErrorBinding, .importSuccessBinding, .isSearching, .lyricsOnlyImportBinding, .proPresenterAllowedTypes (+1 more)

### Community 215 - "BlurredBackgroundLayer"
Cohesion: 0.12
Nodes (15): ConfigurableDefaultGradientView, .body, .layerIdentity, AppBackgroundView, .body, .layerIdentity, .shellBackground, .body (+7 more)

### Community 217 - "StickyPreviewEditorLayout"
Cohesion: 0.29
Nodes (5): .canvasAspectRatio, StickyPreviewEditorLayout, .body, .previewSection, .stickyBackground

### Community 220 - "MediaAssetKind"
Cohesion: 0.12
Nodes (11): MediaAsset, .listLabel, MediaAssetKind, image, video, MediaRepositoryProtocol, MediaDisplayName, .isYouTubeLink (+3 more)

### Community 221 - "SlideThumbnailView"
Cohesion: 0.22
Nodes (6): PresentationLayout, SlideThumbnailView, .body, .textInset, .thumbnailScale, .resolvedConfiguration

### Community 222 - "content"
Cohesion: 0.22
Nodes (9): content, .body, GlassPanel, .body, .panelShape, .body, .body, PlaylistGlassColumn (+1 more)

### Community 228 - "ScaledToFitWidthModifier"
Cohesion: 0.32
Nodes (4): NaturalWidthPreferenceKey, ScaledToFitWidthModifier, .scaleAmount, View

### Community 233 - "BibleVersionDisplayFormatter"
Cohesion: 0.29
Nodes (4): BibleVersionDisplayFormatter, .prettyDisplayName, String, .nilIfEmpty

### Community 234 - "SettingsSheet"
Cohesion: 0.27
Nodes (7): DefaultBackgroundPresetPreview, DefaultBackgroundPreviewCard, SettingsSheet, .body, .defaultBackgroundSection, .languagePickerSelection, .lyricsLibrarySection

### Community 235 - "ThemeSavePromptSheet"
Cohesion: 0.22
Nodes (7): .body, .expandedSearchField, ThemeSavePromptSheet, .header, .themeNameField, .trimmedThemeName, .body

### Community 237 - "GlassPanel.swift"
Cohesion: 0.24
Nodes (5): GlassControlBorderModifier, GlassControlChrome, GlassToolbarMetrics, .controlHeight, View

### Community 238 - "WorkspaceCompactLayout.swift"
Cohesion: 0.29
Nodes (6): EnvironmentValues, .workspaceCompactLayout, WorkspaceCompactLayoutKey, WorkspaceDevice, .isPad, .isPhone

### Community 240 - "LyricPlaySyncMediaKind"
Cohesion: 0.28
Nodes (7): LyricPlaySyncMediaKind, image, video, ShowMediaCatalog, ShowMediaCatalogItem, .id, ShowMediaCommand

### Community 241 - "Kind"
Cohesion: 0.33
Nodes (6): Kind, blank, lowerThirdLabel, lyrics, mediaFile, other

### Community 243 - "GlassToolbarIconSize"
Cohesion: 0.40
Nodes (5): GlassToolbarIconSize, .frameSize, .iconFont, prominent, regular

## Knowledge Gaps
- **572 isolated node(s):** `thumbnail`, `presentation`, `.maxPixelSize`, `.selectedLyric`, `.lyricsStorageDirectoryPath` (+567 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 694 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **14 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AppViewModel` connect `AppViewModel` to `ExternalDisplayManager`, `AppViewModel.swift`, `LyricTheme`, `LyricEditorView`, `LyricPlaySyncServer`, `LyricSlide`, `BibleVerseLocation`, `LyricsLibraryPanelView`, `VideoPlaybackController`, `SimplePlaySyncDisplayState`, `GlassIconButton`, `.styleSection`, `LyricPlaySyncProtocol.swift`, `CenterPanelView`, `BibleSearchEngine`, `LyricSectionSource`, `PresentationBackground`, `LibraryPlaylist`, `VideoPlaybackMode`, `.body`, `LyricStyleProfile`, `.body`, `.body`, `YouTubePlaybackController`, `.init`, `BibleXMLDocumentPicker`, `BiblePresentationSheet`, `BibleVersionIndex`, `MainView`, `GlobalStyleEditorContent`, `Identifiable`, `L10n`, `CodingKeys`, `GlobalStyleEditorView`, `.videoID`, `.activateBackgroundAsset`, `PlaylistPickerSheet`, `MediaAssetKind`, `PlaylistGlassModal.swift`, `LibraryPlaylistKind`, `SettingsSheet`, `BibleSlideGridView`, `LyricPlaySyncMediaKind`, `PresentationPreviewView`, `PlaylistEditorSheet`, `MediaAsset`, `MediaLibraryPanelView.swift`?**
  _High betweenness centrality (0.393) - this node is a cross-community bridge._
- **Are the 19 inferred relationships involving `AppViewModel` (e.g. with `.body` and `LvoqShowApp`) actually correct?**
  _`AppViewModel` has 19 INFERRED edges - model-reasoned connections that need verification._
- **What connects `thumbnail`, `presentation`, `.maxPixelSize` to the rest of the system?**
  _572 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `ExternalDisplayManager` be split into smaller, more focused modules?**
  _Cohesion score 0.07040328092959672 - nodes in this community are weakly interconnected._
- **Why does `SwiftUI` connect `SwiftUI` to `LyricSlideLivePreview`, `AppViewModel.swift`, `PresentationTextConfiguration`, `LyricEditorView`, `.font`, `LyricSlide`, `SlideWorkspaceMediaTile`, `GlassCircleIcon`, `SimplePlaySyncDisplayState`, `GlassIconButton`, `DefaultBackgroundSettings`, `.styleSection`, `EditorAdaptivePresentationText.swift`, `AppLocalization.swift`, `View`, `MediaSectionKind`, `LibraryMorphSearchHeader`, `CenterPanelView`, `TextAnimationEffects.swift`, `Foundation`, `PresentationBackground`, `MetalTextEffectRepresentable`, `LyricEditorSlideCard`, `.body`, `YouTubePlaybackController`, `MainView.swift`, `BibleXMLDocumentPicker`, `BiblePresentationSheet`, `LyricEditorHeaderBar`, `TypewriterRevealText`, `ProTextSegmentView`, `SlideStyleControlsView`, `L10n`, `SlideTransitionTextContainer`, `GlobalStyleEditorView`, `BackgroundFitToolbar`, `BlurredBackgroundLayer`, `StickyPreviewEditorLayout`, `PlaylistGlassModal.swift`, `MacWindowConfigurator`, `ScaledToFitWidthModifier`, `LibraryPlaylistKind`, `SettingsSheet`, `ThemeSavePromptSheet`, `BibleSlideGridView`, `GlassPanel.swift`, `WorkspaceCompactLayout.swift`, `TextAnimationEditorSection`, `PresentationPreviewView`, `.normalize`, `SlideAttachedMediaCueView`, `DefaultBackgroundMeshStyle`, `PlaylistEditorSheet`, `SlideWorkspaceMissingMediaTile`, `MediaLibraryPanelView.swift`, `LyricLanguage`?**
  _High betweenness centrality (0.168) - this node is a cross-community bridge._
- **Are the 9 inferred relationships involving `MediaAsset` (e.g. with `.addYouTubeBackground()` and `.importImageFiles()`) actually correct?**
  _`MediaAsset` has 9 INFERRED edges - model-reasoned connections that need verification._
- **Should `CodingKeys` be split into smaller, more focused modules?**
  _Cohesion score 0.125 - nodes in this community are weakly interconnected._