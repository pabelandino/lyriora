# Graph Report - LvoqShow  (2026-11-29)

## Corpus Check
- 156 files · ~75,493 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 10 file(s) not represented in the graph (top: (none) 2, .xcstrings 2, .pro 2)

## Summary
- 3456 nodes · 6895 edges · 728 communities (116 shown, 612 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 623 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `5fa660fd`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- ExternalDisplayManager
- LyricEditorView
- AppViewModel
- MediaSectionKind
- VideoPlaybackController
- SwiftUI
- .resolvedMetrics
- LyricTheme
- ExplicitLinePresentationText
- PresentationFontDesign
- .configure
- LvoqShowApp
- Sendable
- MetalTextEffectRenderer
- LibraryMorphSearchHeader
- AppLocale
- Foundation
- TextEffectUniforms
- LibraryPlaylist
- YouTubePlaybackController
- GlassIconButton
- BibleXMLDocumentPicker
- ExternalDisplaySceneCoordinator
- LyrioraUITests
- Equatable
- TextAnimationKind
- View
- String
- Identifiable
- CodingKey
- ExternalPresentationContainerViewController
- SlideTransitionTextContainer
- ProPresenterPresentationParserTests
- ParsedSlideText
- PlaylistGlassModal.swift
- PlayerLayerView
- GlassCircleIcon
- MediaAssetKind
- BibleReadingSession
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
- .selectBackgroundMedia
- SlideGridView
- CLAUDE.md
- .claude/CLAUDE.md
- LyricSlideLivePreview
- AppViewModel.swift
- YouTubeThumbnailView
- AdaptivePresentationText
- UniformTypeIdentifiers
- LyricSlide
- DefaultBackgroundMeshStyle
- CodingKeys
- MetadataError
- SimplePlaySyncDisplayState
- BibleSearchEngine
- LyricSectionSource
- PresentationBackground
- MetalTextEffectRepresentable
- AnimatedPresentationText
- LyricLanguage
- TextAnimationAssignment
- LyricStyleProfile
- CodingKeys
- BackgroundContentMode
- SlideAnimationProfile
- RichTextSlide
- AppSettings
- PresentationFontWeight
- LyricDocument
- CodingKeys
- BiblePresentationSheet
- LyricEditorHeaderBar
- BibleVersionIndex
- LocalFileImageBackground
- TypewriterRevealText
- LyricSlideTag
- .showPresentation
- MainView
- GlobalStyleEditorContent
- MediaLibraryLayout
- SlideTextStyle
- VideoPlaybackMode
- LyricRepository
- .makeSlides
- .workspaceMediaBundle
- SlideStyleControlsView
- Settings
- .activateBackgroundAsset
- LyricPlaySyncMessageKind
- CodingKeys
- .measureSingleLine
- ClearerAnchorView
- PresentationTextHorizontalAlignment
- CodingKeys
- ExternalDisplayInfo
- GlobalStyleEditorView
- PresentationTextConfiguration
- .videoID
- BackgroundFitToolbar
- SlideWorkspaceMediaTile
- PlaylistPickerSheet
- BibleBookInfo
- WordFontSizeOverride
- BlurredBackgroundLayer
- Image
- .body
- PlaylistRepository
- .resolve
- .scaleToFit
- GlassPanel.swift
- PresentationTextVerticalAlignment
- TextAnimationTarget
- MacWindowConfigurator
- CenterPanelView
- PresentationBackgroundView
- ScaledToFitWidthModifier
- TransitionSpeedControl
- PresentationAnimationQuality
- .shadowColor
- .importLyricsFromClipboard
- BibleVersionDisplayFormatter
- SettingsSheet
- ThemeSavePromptSheet
- WorkspaceMediaBundle
- View
- WorkspaceCompactLayout.swift
- .encode
- CodingKeys
- Kind
- .inflateDeflate
- GlassToolbarIconSize
- SlideAttachedMediaCueView
- MetalTextEffectRenderer.swift
- Source
- .parse
- .playbackTime
- UIViewController
- SlideWorkspaceMissingMediaTile
- ContentView
- BibleVersionDisplayFormatter.swift
- GlassMorphAnimation.swift
- LyricPlaySync

## God Nodes (most connected - your core abstractions)
1. `AppViewModel` - 243 edges
2. `MediaAsset` - 85 edges
3. `TextAnimationKind` - 76 edges
4. `LyricSlide` - 70 edges
5. `LyricEditorView` - 67 edges
6. `SlideAnimationProfile` - 66 edges
7. `Image` - 59 edges
8. `ExternalDisplayManager` - 51 edges
9. `TextAnimationEditorSection` - 46 edges
10. `PresentationTextConfiguration` - 43 edges

## Surprising Connections (you probably didn't know these)
- `.body` --calls--> `content`  [INFERRED]
  LvoqShow/Views/Components/BlurredBackgroundModifier.swift → LvoqShow/Models/LyricDocument.swift
- `.body` --calls--> `content`  [INFERRED]
  LvoqShow/Views/Components/GlassPanel.swift → LvoqShow/Models/LyricDocument.swift
- `.body` --calls--> `content`  [INFERRED]
  LvoqShow/Views/Components/StickyPreviewEditorLayout.swift → LvoqShow/Models/LyricDocument.swift
- `.slidesRefreshID` --references--> `LyricSlide`  [INFERRED]
  LvoqShow/Views/Components/LyricEditorSlideHorizontalListView.swift → LvoqShow/Models/LyricSlide.swift
- `.headerRow` --references--> `LyricSlide`  [INFERRED]
  LvoqShow/Views/Components/LyricSlideLivePreview.swift → LvoqShow/Models/LyricSlide.swift

## Import Cycles
- None detected.

## Communities (728 total, 612 thin omitted)

### Community 0 - "ExternalDisplayManager"
Cohesion: 0.12
Nodes (6): ExternalDisplayManager, .displayMonitorInterval, ExternalPresentationWindow, .canBecomeKey, .canBecomeMain, .isExternalDisplayConnected

### Community 5 - "LyricEditorView"
Cohesion: 0.05
Nodes (34): LyricEditorNavigationOption, .id, lyrics, .systemImage, .title, typography, EditorCard, .cardBackground (+26 more)

### Community 8 - "AppViewModel"
Cohesion: 0.05
Nodes (28): AppViewModel, .airSignature, .bibleSlides, .canRestoreImportedSlideBackground, .canRestoreSlideBackgroundCue, .hasControllableVideoBackgroundSelected, .hasCustomBackgroundSelected, .hasVideoBackgroundSelected (+20 more)

### Community 10 - "MediaSectionKind"
Cohesion: 0.27
Nodes (5): MediaSectionFramesKey, .defaultValue, MediaSectionKind, images, videos

### Community 19 - "SwiftUI"
Cohesion: 0.19
Nodes (5): AppKit, AVFoundation, AVKit, SwiftUI, UIKit

### Community 23 - "LyricTheme"
Cohesion: 0.06
Nodes (25): LyricTheme, ThemeRepository, ThemeRepositoryProtocol, .recentBibleThemes, .styleSection, BibleThemeQuickPicker, .body, BibleTransitionStyleSection (+17 more)

### Community 26 - "ExplicitLinePresentationText"
Cohesion: 0.12
Nodes (16): .body, .body, EditorAdaptivePresentationText, .body, .displayText, .lines, EditorPreviewSizing, exact (+8 more)

### Community 27 - "PresentationFontDesign"
Cohesion: 0.17
Nodes (8): LyricEditorLaunch, PresentationFontDesign, `default`, .id, .label, monospaced, rounded, serif

### Community 28 - ".configure"
Cohesion: 0.10
Nodes (8): VideoSeekRequest, VideoProgressReporter, LoopingVideoBackground, .body, LoopingVideoBackgroundRepresentable, Coordinator, LoopingVideoPlayerView, VideoPlayerConfigurator

### Community 33 - "Sendable"
Cohesion: 0.15
Nodes (15): LinkSectionCommand, LyricAirSnapshot, LyricPlaySyncMediaKind, image, video, LyricPlaySyncMessage, LyricSlideCatalog, LyricSlideCatalogItem (+7 more)

### Community 35 - "LibraryMorphSearchHeader"
Cohesion: 0.09
Nodes (19): Layout, LibraryMorphSearchHeader, .collapsedSearchButton, .controlSize, .isSearchActive, .resolvedHorizontalPadding, .resolvedTitleIconSize, .searchSlot (+11 more)

### Community 37 - "AppLocale"
Cohesion: 0.06
Nodes (24): AppLocale, english, .id, .languageCode, .localizedName, portuguese, spanish, AppLocaleCatalog (+16 more)

### Community 38 - "Foundation"
Cohesion: 0.12
Nodes (5): CoreGraphics, Foundation, AppBranding, .displayName, Observation

### Community 39 - "TextEffectUniforms"
Cohesion: 0.13
Nodes (10): lyricTextFragment(), lyricTextVertex(), TextEffectUniforms, chromaticStrength, glitchStrength, glowStrength, scanlineStrength, time (+2 more)

### Community 41 - "LibraryPlaylist"
Cohesion: 0.09
Nodes (17): LibraryPlaylist, LibraryPlaylistKind, image, lyric, .systemImage, .title, video, .activeLyricMediaScopeDescription (+9 more)

### Community 49 - "YouTubePlaybackController"
Cohesion: 0.08
Nodes (17): YouTubeMetadataLoader, OEmbedResponse, YouTubePlaybackController, YouTubeEmbedBackgroundView, .body, .playbackRequest, YouTubeEmbedLoader, YouTubeEmbedPlaybackRequest (+9 more)

### Community 52 - "GlassIconButton"
Cohesion: 0.20
Nodes (7): .body, GlassIconButton, .body, .foregroundColor, Action, GlassToolbarIconStyle, .videoControlsCapsule

### Community 53 - "BibleXMLDocumentPicker"
Cohesion: 0.16
Nodes (4): BibleImportPresentation, BibleXMLDocumentPicker, Coordinator, View

### Community 55 - "LyrioraUITests"
Cohesion: 0.15
Nodes (4): LyrioraUITests, LyrioraUITestsLaunchTests, .runsForEachTargetApplicationUIConfiguration, XCTest

### Community 56 - "Equatable"
Cohesion: 0.14
Nodes (15): BibleBookIndex, BibleChapterIndex, .verseCount, BiblePresentationSettings, BibleSearchHintKind, reference, textMatch, BibleVerseIndex (+7 more)

### Community 57 - "TextAnimationKind"
Cohesion: 0.04
Nodes (46): TextAnimationKind, .basicCases, blink, blinkSemiRotate, bounce, chromaticShift, .displayName, echoTrail (+38 more)

### Community 60 - "String"
Cohesion: 0.07
Nodes (26): PendingLyricMediaLinks, ProPresenterImportOptions, ProPresenterImportProgress, Phase, lyrics, media, ProPresenterPlaylistImporter, ImportError (+18 more)

### Community 65 - "Identifiable"
Cohesion: 0.08
Nodes (12): BibleSearchHint, BibleVersionManifest, BibleVersionRepository, .importableContentTypes, BibleVersionRepositoryProtocol, String, .nilIfEmpty, .selectedBibleVersion (+4 more)

### Community 67 - "CodingKey"
Cohesion: 0.40
Nodes (4): CodingKeys, defaultAnimationProfile, defaultStyle, name

### Community 75 - "SlideTransitionTextContainer"
Cohesion: 0.06
Nodes (18): LyricPlaySyncServer, State, failed, ready, starting, stopped, LyricPlaySyncTransportError, emptyResponse (+10 more)

### Community 77 - "ProPresenterPresentationParserTests"
Cohesion: 0.27
Nodes (3): ProPresenterPresentationParserTests, Lyriora, Testing

### Community 95 - "ParsedSlideText"
Cohesion: 0.11
Nodes (8): ParsedSlideText, .isEmpty, .totalWordCount, SlideTextTokenizer, TextAnimationSelectionResolver, .wordCount, .parsedSampleText, .scopeTargets

### Community 96 - "PlaylistGlassModal.swift"
Cohesion: 0.08
Nodes (26): content, .body, .body, .body, PlaylistGlassColumn, .body, PlaylistGlassEmptyState, .body (+18 more)

### Community 98 - "PlayerLayerView"
Cohesion: 0.14
Nodes (7): AVPlayerLayerRepresentable, PlayerLayerView, .layerClass, .playerLayer, AVPlayerLayerView, .body, AVPlayerViewRepresentable

### Community 102 - "GlassCircleIcon"
Cohesion: 0.09
Nodes (15): GlassCircleIcon, GlassOverflowMenu, .body, MediaLibraryPlaylistActions, .filteredPlaylists, Layout, .trailingControlInset, LyricCardView (+7 more)

### Community 103 - "MediaAssetKind"
Cohesion: 0.16
Nodes (8): .index, MediaAssetKind, image, video, MediaIndexEntry, MediaRepository, MediaRepositoryProtocol, .activePresentationBackground

### Community 108 - "BibleReadingSession"
Cohesion: 0.09
Nodes (15): BibleReadingSession, .canGoPreviousInStrip, .previewSlide, BibleSlideGridView, .body, .canGoNext, .header, .slideCounterLabel (+7 more)

### Community 109 - "LyricImportParser"
Cohesion: 0.14
Nodes (10): LyricImportError, empty, .errorDescription, notText, unsupportedContent, LyricImportParser, ParsedSections, LyricImportResult (+2 more)

### Community 112 - "PresentationFontFamily"
Cohesion: 0.07
Nodes (27): PresentationFontFamily, americanTypewriter, arial, avenirNext, baskerville, courierNew, didot, futura (+19 more)

### Community 113 - "TextAnimationEditorSection"
Cohesion: 0.13
Nodes (14): TextAnimationEditorSection, .activeEffectKind, .activeTransitionKind, .animationStatusSummary, .body, .effectAssignmentControls, .previewWordCount, .proEffectSection (+6 more)

### Community 114 - "MediaThumbnailView"
Cohesion: 0.09
Nodes (23): ClipboardLinkReader, .string, LocalFileThumbnailImage, LocalFileVideoThumbnail, MediaImportContentTypes, .videosAndAudio, MediaThumbnailLayoutStyle, expandedGrid (+15 more)

### Community 115 - "PresentationPreviewView"
Cohesion: 0.09
Nodes (17): PresentationState, PresentationContentView, .textConfiguration, PresentationPreviewView, .body, .isVideoBackground, .previewMetadataBar, .previewStage (+9 more)

### Community 116 - ".normalize"
Cohesion: 0.14
Nodes (7): LibrarySearch, LyricDocument, .searchableText, LibrarySearchHighlight, HighlightedSearchSnippetText, .body, .body

### Community 117 - "ProPresenterPresentationParser"
Cohesion: 0.20
Nodes (5): ProPresenterParsedPresentation, .hasImportableContent, ProPresenterPresentationCue, .displayName, ProPresenterPresentationParser

### Community 120 - "DefaultBackgroundSettings"
Cohesion: 0.09
Nodes (21): ConfigurableDefaultGradientView, .body, .layerIdentity, DefaultBackgroundMeshView, .body, .style, DefaultBackgroundPreset, daylightWaves (+13 more)

### Community 121 - "PlaylistEditorSheet"
Cohesion: 0.12
Nodes (8): LyricGradient, PlaylistEditorSheet, .allItemIDs, .availableItems, .availableSearchPlaceholder, .body, .resolvedPlaylist, .showsMediaPreview

### Community 122 - "MediaAsset"
Cohesion: 0.13
Nodes (5): MediaAsset, .listLabel, PhotosPickerDisplayNameResolver, .isYouTubeLink, .body

### Community 123 - ".selectBackgroundMedia"
Cohesion: 0.15
Nodes (11): LibrarySearchEmptyState, ImageLibrarySection, .imageAssetList, .isPlaylistFiltered, MediaLibraryPanelView, .body, .mediaImportErrorPresented, VideoLibrarySection (+3 more)

### Community 125 - "SlideGridView"
Cohesion: 0.10
Nodes (13): SlideGridView, .slideGridHeader, .slideZoomControl, .thumbnailWidth, .workspaceHasTimelineContent, SlideThumbnailView, .body, .textInset (+5 more)

### Community 128 - "LyricSlideLivePreview"
Cohesion: 0.10
Nodes (16): LyricPreviewBackgroundStyle, borderOnly, settingsDefault, LyricSlideLivePreview, .body, .compactCanvasPreview, .compactHeight, .cornerRadius (+8 more)

### Community 129 - "AppViewModel.swift"
Cohesion: 0.22
Nodes (7): PickedImageFile, .transferRepresentation, PickedVideoFile, .transferRepresentation, VideoControlsReveal, Photos, PhotosUI

### Community 131 - "AdaptivePresentationText"
Cohesion: 0.15
Nodes (4): AdaptivePresentationText, .body, .lines, .resolvedConfiguration

### Community 136 - "LyricSlide"
Cohesion: 0.12
Nodes (4): LyricSlide, LyricSlideMetadataPreservation, TextStyleSlidePreviewNavigator, .body

### Community 139 - "DefaultBackgroundMeshStyle"
Cohesion: 0.20
Nodes (7): DefaultBackgroundMeshStyle, .colors, daylightWaves, morningHaze, twilightWaves, violetDusk, .wavePoints

### Community 142 - "CodingKeys"
Cohesion: 0.11
Nodes (16): AnimationApplyScope, allSlides, currentSlide, .id, .label, CodingKeys, effectAssignments, effectFallback (+8 more)

### Community 143 - "MetadataError"
Cohesion: 0.33
Nodes (5): MediaRepositoryError, invalidYouTubeLink, MetadataError, cancelled, thumbnailFailed

### Community 146 - "SimplePlaySyncDisplayState"
Cohesion: 0.10
Nodes (17): SimplePlayConnectionIndicator, .body, .shouldAnimateGlow, SimplePlayConnectionInfoSheet, .body, .manualModeBinding, .state, .statusFooter (+9 more)

### Community 166 - "BibleSearchEngine"
Cohesion: 0.22
Nodes (3): BibleSearchEngine, BibleSearchIndex, BibleSearchIndexEntry

### Community 168 - "PresentationBackground"
Cohesion: 0.11
Nodes (14): PresentationBackground, .isYouTube, AppBackgroundAnimation, .transition, AppBackgroundView, .body, .layerIdentity, .shellBackground (+6 more)

### Community 169 - "MetalTextEffectRepresentable"
Cohesion: 0.15
Nodes (7): MetalTextEffectParameters, .isActive, TextEffectUniformsMetal, MetalTextEffectContainer, .body, MetalTextEffectRepresentable, ContainerView

### Community 170 - "AnimatedPresentationText"
Cohesion: 0.20
Nodes (6): AnimatedPresentationText, .allowsEffectTimelineUpdates, .animatedBody, .proRenderQuality, .shouldRenderAnimatedContent, .shouldRunEffectTimeline

### Community 171 - "LyricLanguage"
Cohesion: 0.11
Nodes (13): LyricLanguage, .displayName, english, .id, spanish, unknown, tagStyles, LyricEditorSlideCard (+5 more)

### Community 172 - "TextAnimationAssignment"
Cohesion: 0.18
Nodes (9): .preferredEffectSelectionTarget, .preferredTransitionSelectionTarget, SlideTransitionState, .showsPersistentEffects, SlideTransitionTiming, TextAnimationAssignment, .appliesToGroup, .enterDuration (+1 more)

### Community 173 - "LyricStyleProfile"
Cohesion: 0.14
Nodes (8): LyricStyleProfile, .activeThemeName, SlideDetailEditorView, .activeStyle, .animationProfileBinding, .body, .previewAnimationProfile, .resolvedStyleForWordSizing

### Community 174 - "CodingKeys"
Cohesion: 0.10
Nodes (20): CodingKeys, fontDesign, fontFamily, fontWeight, horizontalAlignment, horizontalPaddingRatio, isAdaptiveScalingEnabled, lineSpacing (+12 more)

### Community 175 - "BackgroundContentMode"
Cohesion: 0.11
Nodes (16): BackgroundContentMode, auto, fill, fit, .id, .label, landscape, portrait (+8 more)

### Community 176 - "SlideAnimationProfile"
Cohesion: 0.13
Nodes (8): SlideAnimationProfile, .hasAnimations, .hasPersistentEffects, .hasProPersistentEffects, .hasTransition, .transitionsOnly, TextAnimationStylePreset, .animationResetToolbar

### Community 178 - "AppSettings"
Cohesion: 0.20
Nodes (4): AppSettings, PresentationTextSettings, SettingsRepository, SettingsRepositoryProtocol

### Community 179 - "PresentationFontWeight"
Cohesion: 0.13
Nodes (10): PresentationFontWeight, bold, .id, .label, medium, regular, semibold, .nsWeight (+2 more)

### Community 180 - "LyricDocument"
Cohesion: 0.16
Nodes (6): LyricDocument, .attachedMediaCount, .hasAttachedMedia, .previewSnippet, .resolvedAttachedMediaAssetIDs, .slides

### Community 181 - "CodingKeys"
Cohesion: 0.11
Nodes (18): CodingKeys, attachedMediaAssetIDs, colorSeed, createdAt, defaultBackgroundMediaAssetID, id, importedDefaultBackgroundMediaAssetID, language (+10 more)

### Community 182 - "BiblePresentationSheet"
Cohesion: 0.17
Nodes (8): BiblePresentationSheet, .availableVerseCount, .body, .filteredBooks, .manualPassageCard, .manualReferencePreview, .searchBinding, .searchCard

### Community 183 - "LyricEditorHeaderBar"
Cohesion: 0.22
Nodes (10): LyricEditorChrome, LyricEditorHeaderBar, .body, LyricEditorHeaderButton, .body, LyricEditorNavRow, .body, MacLyricEditorHeaderChrome (+2 more)

### Community 184 - "BibleVersionIndex"
Cohesion: 0.43
Nodes (3): BiblePresentationSlide, BibleVersionIndex, BibleSlideBuilder

### Community 185 - "LocalFileImageBackground"
Cohesion: 0.24
Nodes (9): LocalImageCache, Entry, LocalFileImageBackground, .body, .body, .body, .body, .body (+1 more)

### Community 186 - "TypewriterRevealText"
Cohesion: 0.21
Nodes (7): TypewriterRevealText, .body, .cursorVisible, .visibleCharacterCount, TypewriterTransitionModifier, .animatableData, View

### Community 187 - "LyricSlideTag"
Cohesion: 0.12
Nodes (16): LyricSlideTag, bridge, chorus, .displayName, .id, instrumental, intro, outro (+8 more)

### Community 189 - "MainView"
Cohesion: 0.18
Nodes (8): MainView, .adaptiveWorkspace, .iPadPortraitWorkspace, .iPhoneLandscapeWorkspace, .iPhonePortraitPrompt, .landscapeWorkspace, WorkspaceLayout, .iPhoneLyricsPanelWidth

### Community 190 - "GlobalStyleEditorContent"
Cohesion: 0.13
Nodes (12): GlobalStyleEditorContent, .animationProfileBinding, .currentSlide, .lyricDefaultAnimationBinding, .lyricSlides, .previewAnimationProfile, .previewSlideForDisplay, .previewStyle (+4 more)

### Community 191 - "MediaLibraryLayout"
Cohesion: 0.17
Nodes (5): MediaLibraryLayout, .expandedGridColumns, .overlayPopTransition, .overlayScrimTransition, .expandedThumbSize

### Community 192 - "SlideTextStyle"
Cohesion: 0.20
Nodes (4): SlideTextStyle, .fontSize, CodableColor, .color

### Community 193 - "VideoPlaybackMode"
Cohesion: 0.13
Nodes (9): VideoPlaybackMode, loop, .loopsVideo, playOnce, .toggled, Constants, PresentationActionsToolbar, .body (+1 more)

### Community 194 - "LyricRepository"
Cohesion: 0.24
Nodes (3): LyricRepository, .storageDirectoryURL, LyricRepositoryProtocol

### Community 197 - "SlideStyleControlsView"
Cohesion: 0.18
Nodes (7): SlideStyleControlsView, .fontSizeBinding, .horizontalMarginBinding, .layoutControls, .shadowControls, .verticalMarginBinding, .wordSizeSection

### Community 198 - "Settings"
Cohesion: 0.18
Nodes (11): L10n, App, .displayName, Main, .rotateIPhoneBody, .rotateIPhoneTitle, Settings, .languageFooter (+3 more)

### Community 199 - ".activateBackgroundAsset"
Cohesion: 0.20
Nodes (4): PresentationBackgroundPreference, followSlideCue, manual, none

### Community 200 - "LyricPlaySyncMessageKind"
Cohesion: 0.14
Nodes (14): LyricPlaySyncMessageKind, airFrame, catalogRequest, catalogResponse, error, linkSection, linkSectionAck, mediaCatalogRequest (+6 more)

### Community 201 - "CodingKeys"
Cohesion: 0.18
Nodes (9): CodingKeys, linkedSectionID, order, preview, slideID, tag, text, SlideTextMarkup (+1 more)

### Community 203 - "ClearerAnchorView"
Cohesion: 0.23
Nodes (3): NavigationSplitViewBackgroundClearer, ClearerAnchorView, View

### Community 204 - "PresentationTextHorizontalAlignment"
Cohesion: 0.17
Nodes (9): PresentationTextHorizontalAlignment, center, .id, .label, leading, .swiftUI, .textAlignment, trailing (+1 more)

### Community 205 - "CodingKeys"
Cohesion: 0.15
Nodes (13): CodingKeys, animationProfile, backgroundMediaAssetID, id, importedBackgroundMediaAssetID, order, proPresenterLabel, simplePlaySectionID (+5 more)

### Community 206 - "ExternalDisplayInfo"
Cohesion: 0.15
Nodes (5): ExternalDisplayInfo, .resolutionDescription, DisplayInfoSheet, .body, .statusDescription

### Community 207 - "GlobalStyleEditorView"
Cohesion: 0.21
Nodes (4): KeyboardDismissal, GlobalStyleEditorView, .body, .hasStyleChanges

### Community 208 - "PresentationTextConfiguration"
Cohesion: 0.24
Nodes (4): PresentationTextConfiguration, .contentAlignment, SlideTextStyle, .emptyLinePlaceholder

### Community 209 - ".videoID"
Cohesion: 0.28
Nodes (3): YouTubeLinkParser, .embedOrigin, .body

### Community 210 - "BackgroundFitToolbar"
Cohesion: 0.22
Nodes (9): BackgroundFitBadgeLabel, BackgroundFitToggleLabel, .body, BackgroundFitToolbar, .body, Constants, .expandedOptions, Layout (+1 more)

### Community 211 - "SlideWorkspaceMediaTile"
Cohesion: 0.21
Nodes (7): SlideWorkspaceMediaThumbnailImage, SlideWorkspaceMediaTile, .body, .kindIcon, .kindLabel, .mediaPreview, SlideWorkspaceMediaVideoThumbnail

### Community 212 - "PlaylistPickerSheet"
Cohesion: 0.18
Nodes (8): PlaylistPickerSheet, .createPlaylistCard, .importErrorBinding, .importSuccessBinding, .isSearching, .lyricsOnlyImportBinding, .proPresenterAllowedTypes, .totalItemCount

### Community 213 - "BibleBookInfo"
Cohesion: 0.36
Nodes (3): BibleBookCatalog, BibleBookInfo, .id

### Community 215 - "BlurredBackgroundLayer"
Cohesion: 0.26
Nodes (5): .body, BlurredBackgroundLayer, .body, BlurredBackgroundModifier, View

### Community 216 - "Image"
Cohesion: 0.27
Nodes (8): .body, Image, PlaylistImagePreview, .body, PlaylistMediaPreview, .body, PlaylistVideoPreview, .body

### Community 217 - ".body"
Cohesion: 0.24
Nodes (4): StickyPreviewEditorLayout, .body, .stickyBackground, .body

### Community 221 - ".scaleToFit"
Cohesion: 0.27
Nodes (5): PresentationLayout, .presentationLayoutCanvasSize, .canvasAspectRatio, .canvasSize, .previewSection

### Community 222 - "GlassPanel.swift"
Cohesion: 0.22
Nodes (8): .body, GlassCapsuleToolbar, .body, GlassControlChrome, GlassPanel, .panelShape, GlassToolbarMetrics, .controlHeight

### Community 223 - "PresentationTextVerticalAlignment"
Cohesion: 0.20
Nodes (8): Alignment, PresentationTextVerticalAlignment, bottom, center, .id, .label, .swiftUI, top

### Community 224 - "TextAnimationTarget"
Cohesion: 0.22
Nodes (7): assignments, TextAnimationTarget, all, .label, line, paragraph, word

### Community 226 - "CenterPanelView"
Cohesion: 0.22
Nodes (7): CenterPanelView, .presentationToolbar, .slideGridSection, WorkspaceDisplayToolbar, .displayButtonAccessibilityLabel, .iPadPortraitDetailWorkspace, .iPhoneLandscapeDetailWorkspace

### Community 227 - "PresentationBackgroundView"
Cohesion: 0.20
Nodes (6): BiblePresentationFooterView, .body, .body, PresentationBackgroundView, .backgroundContent, .body

### Community 228 - "ScaledToFitWidthModifier"
Cohesion: 0.31
Nodes (4): NaturalWidthPreferenceKey, ScaledToFitWidthModifier, .scaleAmount, View

### Community 229 - "TransitionSpeedControl"
Cohesion: 0.20
Nodes (4): .defaultTransitionControls, TransitionSpeedControl, .body, .durationLabel

### Community 230 - "PresentationAnimationQuality"
Cohesion: 0.22
Nodes (7): PresentationAnimationQuality, .effectFrameInterval, live, preview, ProTextRenderQuality, live, preview

### Community 231 - ".shadowColor"
Cohesion: 0.31
Nodes (3): .body, .expandedSearchField, .themeNameField

### Community 234 - "SettingsSheet"
Cohesion: 0.36
Nodes (4): SettingsSheet, .body, .languagePickerSelection, .lyricsLibrarySection

### Community 235 - "ThemeSavePromptSheet"
Cohesion: 0.25
Nodes (3): ThemeSavePromptSheet, .header, .trimmedThemeName

### Community 236 - "WorkspaceMediaBundle"
Cohesion: 0.29
Nodes (3): WorkspaceMediaBundle, .isEmpty, .totalCount

### Community 238 - "WorkspaceCompactLayout.swift"
Cohesion: 0.33
Nodes (5): EnvironmentValues, .workspaceCompactLayout, WorkspaceDevice, .isPad, .isPhone

### Community 240 - "CodingKeys"
Cohesion: 0.33
Nodes (6): CodingKeys, assetID, hideLyrics, kind, projectID, sectionID

### Community 241 - "Kind"
Cohesion: 0.33
Nodes (6): Kind, blank, lowerThirdLabel, lyrics, mediaFile, other

### Community 243 - "GlassToolbarIconSize"
Cohesion: 0.33
Nodes (5): GlassToolbarIconSize, .frameSize, .iconFont, prominent, regular

### Community 245 - "MetalTextEffectRenderer.swift"
Cohesion: 0.40
Nodes (3): MetalTextEffectSupport, Metal, MetalKit

### Community 246 - "Source"
Cohesion: 0.40
Nodes (5): Source, liveContainer, liveWindow, sceneCoordinateSpace, screenBounds

## Knowledge Gaps
- **565 isolated node(s):** `.displayName`, `english`, `spanish`, `portuguese`, `.id` (+560 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1480 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **612 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AppViewModel` connect `AppViewModel` to `ExternalDisplayManager`, `AppViewModel.swift`, `LyricEditorView`, `LyricSlide`, `VideoPlaybackController`, `SimplePlaySyncDisplayState`, `LyricTheme`, `PresentationFontDesign`, `LvoqShowApp`, `Sendable`, `LibraryMorphSearchHeader`, `AppLocale`, `BibleSearchEngine`, `LyricSectionSource`, `PresentationBackground`, `LibraryPlaylist`, `MetalTextEffectRepresentable`, `YouTubePlaybackController`, `AppSettings`, `BiblePresentationSheet`, `BibleVersionIndex`, `.showPresentation`, `String`, `MainView`, `GlobalStyleEditorContent`, `Identifiable`, `VideoPlaybackMode`, `LyricRepository`, `.workspaceMediaBundle`, `.activateBackgroundAsset`, `CodingKeys`, `SlideTransitionTextContainer`, `GlobalStyleEditorView`, `.videoID`, `PlaylistPickerSheet`, `PlaylistRepository`, `.scaleToFit`, `CenterPanelView`, `GlassCircleIcon`, `MediaAssetKind`, `.importLyricsFromClipboard`, `SettingsSheet`, `.selectBackgroundMedia`, `BibleReadingSession`, `PresentationPreviewView`, `PlaylistEditorSheet`, `MediaAsset`, `ContentView`, `SlideGridView`?**
  _High betweenness centrality (0.129) - this node is a cross-community bridge._
- **Are the 19 inferred relationships involving `AppViewModel` (e.g. with `.body` and `LvoqShowApp`) actually correct?**
  _`AppViewModel` has 19 INFERRED edges - model-reasoned connections that need verification._
- **What connects `.displayName`, `english`, `spanish` to the rest of the system?**
  _565 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `ExternalDisplayManager` be split into smaller, more focused modules?**
  _Cohesion score 0.11594202898550725 - nodes in this community are weakly interconnected._
- **Why does `SwiftUI` connect `SwiftUI` to `LyricSlideLivePreview`, `AppViewModel.swift`, `AdaptivePresentationText`, `LyricEditorView`, `LyricSlide`, `MediaSectionKind`, `SimplePlaySyncDisplayState`, `LyricTheme`, `ExplicitLinePresentationText`, `LvoqShowApp`, `LibraryMorphSearchHeader`, `AppLocale`, `Foundation`, `PresentationBackground`, `LyricLanguage`, `LyricStyleProfile`, `RichTextSlide`, `YouTubePlaybackController`, `BibleXMLDocumentPicker`, `BiblePresentationSheet`, `LyricEditorHeaderBar`, `TypewriterRevealText`, `MainView`, `VideoPlaybackMode`, `SlideStyleControlsView`, `ClearerAnchorView`, `SlideTransitionTextContainer`, `ExternalDisplayInfo`, `GlobalStyleEditorView`, `BackgroundFitToolbar`, `SlideWorkspaceMediaTile`, `BlurredBackgroundLayer`, `Image`, `.body`, `GlassMorphAnimation.swift`, `GlassPanel.swift`, `PlaylistGlassModal.swift`, `MacWindowConfigurator`, `CenterPanelView`, `ScaledToFitWidthModifier`, `TransitionSpeedControl`, `GlassCircleIcon`, `ThemeSavePromptSheet`, `BibleReadingSession`, `WorkspaceCompactLayout.swift`, `PresentationFontFamily`, `MediaThumbnailView`, `.normalize`, `MetalTextEffectRenderer.swift`, `SlideAttachedMediaCueView`, `DefaultBackgroundSettings`, `PlaylistEditorSheet`, `SlideWorkspaceMissingMediaTile`, `ContentView`, `SlideGridView`?**
  _High betweenness centrality (0.063) - this node is a cross-community bridge._
- **Are the 9 inferred relationships involving `MediaAsset` (e.g. with `.addYouTubeBackground()` and `.importImageFiles()`) actually correct?**
  _`MediaAsset` has 9 INFERRED edges - model-reasoned connections that need verification._
- **Should `LyricEditorView` be split into smaller, more focused modules?**
  _Cohesion score 0.0517120894479385 - nodes in this community are weakly interconnected._