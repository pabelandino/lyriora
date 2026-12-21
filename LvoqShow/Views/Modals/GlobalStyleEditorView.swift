//
//  GlobalStyleEditorView.swift
//  Lyriora
//

import SwiftUI

struct GlobalStyleEditorContent: View {
    @Bindable var viewModel: AppViewModel
    @Binding var style: SlideTextStyle
    @Binding var profileName: String
    @Binding var selectedThemeID: UUID?
    var styleProfile: Binding<LyricStyleProfile>? = nil
    var defaultAnimationProfile: Binding<SlideAnimationProfile>? = nil
    var slides: Binding<[LyricSlide]>?
    var language: LyricLanguage = .english
    var defaultBackgroundSettings: DefaultBackgroundSettings = .default
    var onLayoutStyleChange: (() -> Void)? = nil
    var onArtDirectionSlidesChanged: (([LyricSlide]) -> Void)? = nil

    @State private var previewSlideIndex = 0
    @State private var animationApplyScope: AnimationApplyScope = .allSlides
    @State private var didConfigureInitialAnimationScope = false
    @State private var fallbackAnimationProfile = SlideAnimationProfile()
    @State private var selectedTransitionTarget: TextAnimationTarget?
    @State private var selectedEffectTarget: TextAnimationTarget?
    @State private var selectedFontSizeTarget: TextAnimationTarget?
    @State private var isAnimationPreviewPlaying = true
    @State private var transitionReplayToken = 0
    @State private var transitionSettingsReplayTask: Task<Void, Never>?
    @State private var artDirectionNote: String?
    @State private var wordColorsEnabled = false
    @State private var sampleDirection: SlideTypographyDirection?
    @State private var sampleAnimation = SlideAnimationProfile()
    /// Profile updates caused by selecting another slide are not a new replay.
    @State private var isSwitchingPreviewSlide = false

    private var lyricSlides: [LyricSlide] {
        slides?.wrappedValue ?? []
    }

    private var usesLyricSlides: Bool {
        !lyricSlides.isEmpty
    }

    private var currentSlide: LyricSlide? {
        guard usesLyricSlides, lyricSlides.indices.contains(previewSlideIndex) else { return nil }
        return lyricSlides[previewSlideIndex]
    }

    private var lyricDefaultAnimationBinding: Binding<SlideAnimationProfile> {
        defaultAnimationProfile ?? $fallbackAnimationProfile
    }

    private var previewStyle: SlideTextStyle {
        previewStyleBinding.wrappedValue
    }

    private var previewStyleBinding: Binding<SlideTextStyle> {
        if let slides,
           slides.wrappedValue.indices.contains(previewSlideIndex),
           slides.wrappedValue[previewSlideIndex].style != nil {
            return Binding(
                get: { slides.wrappedValue[previewSlideIndex].style ?? style },
                set: { slides.wrappedValue[previewSlideIndex].style = $0 }
            )
        }

        if let styleProfile,
           let tag = currentSlide?.tag.rawValue,
           styleProfile.wrappedValue.tagStyles[tag] != nil {
            return Binding(
                get: { styleProfile.wrappedValue.tagStyles[tag] ?? style },
                set: { styleProfile.wrappedValue.tagStyles[tag] = $0 }
            )
        }

        return $style
    }

    private var editsSharedStyle: Bool {
        if currentSlide?.style != nil { return false }
        if let styleProfile,
           let tag = currentSlide?.tag.rawValue,
           styleProfile.wrappedValue.tagStyles[tag] != nil {
            return false
        }
        return true
    }

    private var previewAnimationProfile: SlideAnimationProfile {
        if let currentSlide,
           let override = currentSlide.animationProfile,
           override.hasAnimations {
            return override
        }
        return lyricDefaultAnimationBinding.wrappedValue
    }

    private var previewText: String {
        if let currentSlide {
            return currentSlide.text
        }
        return LyricTheme.previewSampleText(maxLines: style.maxLinesPerSlide)
    }

    private var previewSlideForDisplay: LyricSlide? {
        if let currentSlide {
            return currentSlide
        }
        return LyricSlide(
            order: 0,
            text: previewText,
            tag: .chorus
        )
    }

    private var previewWordFontSizeOverrides: [WordFontSizeOverride] {
        currentSlide?.wordFontSizeOverrides ?? []
    }

    private var wordFontSizeOverridesBinding: Binding<[WordFontSizeOverride]>? {
        guard let slides, slides.wrappedValue.indices.contains(previewSlideIndex) else { return nil }
        return Binding(
            get: { slides.wrappedValue[previewSlideIndex].wordFontSizeOverrides },
            set: { newValue in
                slides.wrappedValue[previewSlideIndex].wordFontSizeOverrides = newValue
            }
        )
    }

    private var animationProfileBinding: Binding<SlideAnimationProfile> {
        switch animationApplyScope {
        case .allSlides:
            return lyricDefaultAnimationBinding
        case .currentSlide:
            return Binding(
                get: {
                    guard let slides, slides.wrappedValue.indices.contains(previewSlideIndex) else {
                        return SlideAnimationProfile()
                    }
                    let slide = slides.wrappedValue[previewSlideIndex]
                    if let override = slide.animationProfile, override.hasAnimations {
                        return override
                    }
                    return lyricDefaultAnimationBinding.wrappedValue
                },
                set: { newValue in
                    guard var slides, slides.wrappedValue.indices.contains(previewSlideIndex) else { return }
                    let defaultProfile = lyricDefaultAnimationBinding.wrappedValue
                    if !newValue.hasAnimations || newValue == defaultProfile {
                        slides.wrappedValue[previewSlideIndex].animationProfile = nil
                    } else {
                        slides.wrappedValue[previewSlideIndex].animationProfile = newValue
                    }
                }
            )
        }
    }

    var body: some View {
        StickyPreviewEditorLayout {
            LyricSlideLivePreview(
                slide: previewSlideForDisplay,
                style: previewStyle,
                language: language,
                scopeLabel: usesLyricSlides ? AppLocalization.text("Lyric Preview") : AppLocalization.text("Sample Preview"),
                compact: true,
                backgroundStyle: .settingsDefault(defaultBackgroundSettings),
                animationProfile: displayedAnimationProfile,
                selectedTransitionTarget: selectedTransitionTarget,
                selectedEffectTarget: selectedEffectTarget,
                selectedFontSizeTarget: selectedFontSizeTarget,
                wordFontSizeOverrides: previewWordFontSizeOverrides,
                isAnimationPlaying: isAnimationPreviewPlaying,
                showsAnimations: isAnimationPreviewPlaying,
                isInteractive: true,
                transitionReplayToken: transitionReplayToken,
                skipsTransitionOnSlideChange: usesLyricSlides && displayedTypographyDirection == nil,
                onWordTap: handleWordTap,
                onTransitionReplay: replayTransitionPreview,
                editableStyle: previewStyleBinding,
                onTextFrameFontCommitted: {
                    if editsSharedStyle {
                        onLayoutStyleChange?()
                    }
                },
                typographyDirection: displayedTypographyDirection,
                artDirectionCaption: artDirectionNote,
                onInspectArtDirection: inspectAutomaticDirection,
                wordColorsEnabled: $wordColorsEnabled,
                onGenerateArtDirection: artDirect
            )
            .onChange(of: previewSlideIndex) { _, _ in
                artDirectionNote = nil
            }
        } content: {
            VStack(alignment: .leading, spacing: 24) {
                if usesLyricSlides {
                    TextStyleSlidePreviewNavigator(
                        slides: lyricSlides,
                        language: language,
                        selectedIndex: $previewSlideIndex,
                        onArtDirectSlide: artDirectSlide,
                        wordColorsEnabled: $wordColorsEnabled
                    )

                    if let currentSlide, currentSlide.typographyDirection != nil {
                        Label(
                            L10n.ArtDirection.slideTypographyHint,
                            systemImage: "textformat.size"
                        )
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    } else if let currentSlide, currentSlide.style != nil {
                        Label(
                            L10n.ArtDirection.customStyleNote,
                            systemImage: "textformat.size"
                        )
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    }
                }

                WordColorCheckbox(isOn: $wordColorsEnabled)

                ThemePickerMenu(
                    themes: viewModel.themes,
                    selectedThemeID: $selectedThemeID,
                    defaultBackgroundSettings: viewModel.settings.defaultBackground,
                    onSelect: applyTheme
                )

                SlideStyleControlsView(
                    style: typographyStyleBinding,
                    showsMaxLinesStepper: true,
                    selectedWordTarget: selectedFontSizeTarget,
                    wordFontSizeOverrides: wordFontSizeOverridesBinding,
                    onMaxLinesPerSlideChange: editsSharedStyle ? onLayoutStyleChange : nil,
                    onFontSizeChange: editsSharedStyle ? onLayoutStyleChange : nil,
                    onLayoutStyleChange: editsSharedStyle ? onLayoutStyleChange : nil
                )

                GroupBox("Text Animations") {
                    TextAnimationEditorSection(
                        animationProfile: animationProfileBinding,
                        selectedTransitionTarget: $selectedTransitionTarget,
                        selectedEffectTarget: $selectedEffectTarget,
                        isPreviewPlaying: $isAnimationPreviewPlaying,
                        sampleText: previewText,
                        animationApplyScope: usesLyricSlides ? $animationApplyScope : nil,
                        showsPreviewAnimations: true,
                        onTransitionReplayRequested: replayTransitionPreview,
                        onTransitionSettingsChanged: { scheduleDebouncedTransitionReplay() }
                    )
                }
            }
        }
        .onAppear {
            configureInitialAnimationEditorStateIfNeeded()
            syncWordColorsEnabled()
        }
        .onChange(of: wordColorsEnabled) { _, enabled in
            applyWordColorPreference(enabled)
        }
        .onChange(of: lyricSlides.count) { oldCount, count in
            guard count > 0 else {
                previewSlideIndex = 0
                return
            }
            previewSlideIndex = min(previewSlideIndex, count - 1)
            if oldCount == 0 {
                configureInitialAnimationEditorStateIfNeeded()
            }
        }
        .onChange(of: previewSlideIndex) { _, _ in
            isSwitchingPreviewSlide = true
            transitionSettingsReplayTask?.cancel()
            restoreAnimationSelectionTargets()
            // Generated slides already enter once from the slide change.
            // Plain slides have no container entrance, so start that one here.
            if displayedTypographyDirection == nil {
                isAnimationPreviewPlaying = true
                transitionReplayToken += 1
            }
            Task { @MainActor in
                isSwitchingPreviewSlide = false
            }
        }
        .onChange(of: animationApplyScope) { _, _ in
            restoreAnimationSelectionTargets()
        }
        .onChange(of: selectedTransitionTarget) { _, _ in
            replayTransitionPreview()
        }
        .onChange(of: animationProfileBinding.wrappedValue.transitionKind) { _, _ in
            replayTransitionPreview()
        }
        .onChange(of: animationProfileBinding.wrappedValue.transitionIntensity) { _, _ in
            scheduleDebouncedTransitionReplay()
        }
        .onChange(of: animationProfileBinding.wrappedValue.transitionAssignments.map(\.speed)) { _, _ in
            scheduleDebouncedTransitionReplay()
        }
        .onChange(of: animationProfileBinding.wrappedValue.transitionWordStagger) { _, _ in
            replayTransitionPreview()
        }
        .onChange(of: isAnimationPreviewPlaying) { _, isPlaying in
            if isPlaying {
                replayTransitionPreview()
            }
        }
    }

    private func configureInitialAnimationEditorStateIfNeeded() {
        guard usesLyricSlides, !didConfigureInitialAnimationScope, !lyricSlides.isEmpty else { return }

        didConfigureInitialAnimationScope = true
        let initial = AnimationApplyScope.preferredEditorState(slides: lyricSlides)
        animationApplyScope = initial.scope
        previewSlideIndex = min(initial.slideIndex, lyricSlides.count - 1)
        restoreAnimationSelectionTargets()
        replayTransitionPreview()
    }

    private func restoreAnimationSelectionTargets() {
        let profile = animationProfileBinding.wrappedValue
        selectedTransitionTarget = profile.preferredTransitionSelectionTarget
        selectedEffectTarget = profile.preferredEffectSelectionTarget
    }

    private func scheduleDebouncedTransitionReplay() {
        guard !isSwitchingPreviewSlide else { return }
        transitionSettingsReplayTask?.cancel()
        transitionSettingsReplayTask = Task {
            try? await Task.sleep(for: .milliseconds(160))
            guard !Task.isCancelled else { return }
            await MainActor.run {
                replayTransitionPreview()
            }
        }
    }

    private var displayedTypographyDirection: SlideTypographyDirection? {
        if let currentSlide {
            return currentSlide.typographyDirection
        }
        return sampleDirection
    }

    private var displayedAnimationProfile: SlideAnimationProfile {
        if let currentSlide, currentSlide.typographyDirection != nil {
            return currentSlide.animationProfile ?? SlideAnimationProfile()
        }
        if !usesLyricSlides, sampleDirection != nil {
            return sampleAnimation
        }
        return animationProfileBinding.wrappedValue
    }

    /// Font and weight edits on a generated slide replace the per-word face so the picker wins.
    private var typographyStyleBinding: Binding<SlideTextStyle> {
        let base: Binding<SlideTextStyle> = editsSharedStyle ? $style : previewStyleBinding
        return Binding(
            get: { base.wrappedValue },
            set: { newValue in
                let previous = base.wrappedValue
                base.wrappedValue = newValue
                guard !editsSharedStyle else { return }
                clearGeneratedFaceOverrides(
                    familyChanged: previous.fontFamily != newValue.fontFamily,
                    weightChanged: previous.fontWeight != newValue.fontWeight
                )
            }
        )
    }

    private func clearGeneratedFaceOverrides(familyChanged: Bool, weightChanged: Bool) {
        guard familyChanged || weightChanged,
              let slides,
              slides.wrappedValue.indices.contains(previewSlideIndex),
              var direction = slides.wrappedValue[previewSlideIndex].typographyDirection
        else { return }
        direction.poses = direction.poses.map { pose in
            var pose = pose
            if familyChanged { pose.fontFamily = nil }
            if weightChanged { pose.fontWeight = nil }
            return pose
        }
        slides.wrappedValue[previewSlideIndex].typographyDirection = direction
    }

    private func inspectAutomaticDirection() {
        if let direction = displayedTypographyDirection {
            artDirectionNote = L10n.ArtDirection.recipeTitle(for: direction.recipeID)
        } else {
            artDirectionNote = L10n.ArtDirection.inspectEmpty
        }
        replayTransitionPreview()
    }

    private func syncWordColorsEnabled() {
        if usesLyricSlides {
            wordColorsEnabled = lyricSlides.contains { $0.typographyDirection?.wordColorsEnabled == true }
        } else {
            wordColorsEnabled = sampleDirection?.wordColorsEnabled == true
        }
    }

    private func applyWordColorPreference(_ enabled: Bool) {
        if let slides, !slides.wrappedValue.isEmpty {
            var values = slides.wrappedValue
            KineticTypographyDirector.setWordColorsEnabled(enabled, on: &values)
            slides.wrappedValue = values
            onArtDirectionSlidesChanged?(values)
        } else if var direction = sampleDirection {
            if enabled, direction.wordColorCues.isEmpty {
                let parsed = SlideTextTokenizer.parse(SlideTextMarkup.displayText(for: previewText))
                let words = parsed.lines.enumerated().flatMap { line, words in
                    words.indices.map { (line: line, word: $0) }
                }
                direction.wordColorCues = WordColorMotion.cues(words: words, seed: 1)
            }
            direction.wordColorsEnabled = enabled && !direction.wordColorCues.isEmpty
            sampleDirection = direction
        }
    }

    private func artDirect(mood: LyricMotionMood, wordColors: Bool) {
        wordColorsEnabled = wordColors
        if let slides, !slides.wrappedValue.isEmpty {
            var values = slides.wrappedValue
            KineticTypographyDirector.apply(
                mood: mood,
                to: &values,
                fallbackStyle: style,
                wordColorsEnabled: wordColors
            )
            slides.wrappedValue = values
            if previewSlideIndex >= values.count {
                previewSlideIndex = max(0, values.count - 1)
            }
            animationApplyScope = .currentSlide
            sampleDirection = nil
            onArtDirectionSlidesChanged?(values)
            style.maxLinesPerSlide = 1
        } else {
            var sample = [
                LyricSlide(
                    order: 0,
                    text: previewText.isEmpty ? "Amazing grace" : previewText,
                    tag: .verse
                )
            ]
            KineticTypographyDirector.apply(
                mood: mood,
                to: &sample,
                fallbackStyle: style,
                wordColorsEnabled: wordColors
            )
            if let designed = sample.first {
                if let designedStyle = designed.style {
                    style = designedStyle
                }
                sampleAnimation = designed.animationProfile ?? SlideAnimationProfile()
                sampleDirection = designed.typographyDirection
                lyricDefaultAnimationBinding.wrappedValue = sampleAnimation
            }
        }
        artDirectionNote = displayedTypographyDirection.map {
            L10n.ArtDirection.recipeTitle(for: $0.recipeID)
        }
        replayTransitionPreview()
    }

    private func artDirectSlide(index: Int, mood: LyricMotionMood, wordColors: Bool) {
        wordColorsEnabled = wordColors
        guard let slides, slides.wrappedValue.indices.contains(index) else { return }
        var slide = slides.wrappedValue[index]
        KineticTypographyDirector.restyle(
            &slide,
            mood: mood,
            fallbackStyle: style,
            wordColorsEnabled: wordColors
        )
        slides.wrappedValue[index] = slide
        var values = slides.wrappedValue
        KineticTypographyDirector.setWordColorsEnabled(wordColors, on: &values)
        slides.wrappedValue = values
        onArtDirectionSlidesChanged?(values)
        previewSlideIndex = index
        animationApplyScope = .currentSlide
        sampleDirection = nil
        artDirectionNote = slide.typographyDirection.map {
            L10n.ArtDirection.recipeTitle(for: $0.recipeID)
        }
        replayTransitionPreview()
    }

    private func replayTransitionPreview() {
        guard !isSwitchingPreviewSlide else { return }
        isAnimationPreviewPlaying = true
        transitionReplayToken += 1
    }

    private func handleWordTap(lineIndex: Int, wordIndex: Int) {
        let parsed = SlideTextTokenizer.parse(previewText)
        selectedTransitionTarget = TextAnimationSelectionResolver.escalateSelection(
            current: selectedTransitionTarget,
            tappedLine: lineIndex,
            tappedWord: wordIndex,
            parsed: parsed
        )
        selectedEffectTarget = TextAnimationSelectionResolver.escalateSelection(
            current: selectedEffectTarget,
            tappedLine: lineIndex,
            tappedWord: wordIndex,
            parsed: parsed
        )
        selectedFontSizeTarget = TextAnimationSelectionResolver.escalateSelection(
            current: selectedFontSizeTarget,
            tappedLine: lineIndex,
            tappedWord: wordIndex,
            parsed: parsed
        )
    }

    private func applyTheme(_ theme: LyricTheme) {
        style = theme.style
        profileName = theme.name
        selectedThemeID = theme.id
    }
}

struct GlobalStyleEditorView: View {
    @Bindable var viewModel: AppViewModel
    @Binding var style: SlideTextStyle
    @Binding var profileName: String

    @Environment(\.dismiss) private var dismiss

    @State private var styleSnapshot: SlideTextStyle = .default
    @State private var selectedThemeID: UUID?
    @State private var showExitThemePrompt = false
    @State private var themeNameDraft = ""

    private var hasStyleChanges: Bool {
        style != styleSnapshot
    }

    var body: some View {
        GlobalStyleEditorContent(
            viewModel: viewModel,
            style: $style,
            profileName: $profileName,
            selectedThemeID: $selectedThemeID
        )
        .navigationTitle("Text Style")
        #if os(iOS)
        .navigationBarTitleDisplayMode(.inline)
        #endif
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Back") {
                    handleBack()
                }
            }
        }
        .onAppear {
            styleSnapshot = style
            themeNameDraft = profileName.isEmpty ? L10n.ThemePrompt.defaultName : profileName
            syncSelectedThemeID()
        }
        .onChange(of: style) { _, _ in
            syncSelectedThemeID()
        }
        .sheet(isPresented: $showExitThemePrompt) {
            ThemeSavePromptSheet(
                isPresented: $showExitThemePrompt,
                themeName: $themeNameDraft,
                message: L10n.ThemePrompt.exitMessage,
                secondaryButtonTitle: L10n.ThemePrompt.dontSave,
                onSaveTheme: {
                    saveTheme(named: themeNameDraft)
                    dismiss()
                },
                onSecondary: {
                    dismiss()
                }
            )
        }
    }

    private func handleBack() {
        if hasStyleChanges {
            themeNameDraft = profileName.isEmpty ? L10n.ThemePrompt.defaultName : profileName
            KeyboardDismissal.dismissIfNeeded()
            showExitThemePrompt = true
        } else {
            dismiss()
        }
    }

    private func syncSelectedThemeID() {
        if let match = viewModel.themes.first(where: { $0.style == style }) {
            selectedThemeID = match.id
        }
    }

    private func saveTheme(named name: String) {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        viewModel.saveTheme(name: trimmed, style: style)
        profileName = trimmed
        if let saved = viewModel.themes.first(where: { $0.name == trimmed }) {
            selectedThemeID = saved.id
        }
        styleSnapshot = style
    }
}
