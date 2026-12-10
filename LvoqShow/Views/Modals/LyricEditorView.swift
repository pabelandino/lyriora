//
//  LyricEditorView.swift
//  Lyriora
//

import SwiftUI
#if os(macOS)
import AppKit
#else
import UIKit
#endif

struct LyricEditorView: View {
    @Bindable var viewModel: AppViewModel
    let existingLyricID: UUID?

    @Environment(\.dismiss) private var dismiss
    #if os(macOS)
    @Environment(\.dismissWindow) private var dismissWindow
    #endif
    #if os(iOS)
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    #endif

    @State private var title = ""
    @State private var author = ""
    @State private var rawContent = ""
    @State private var sourceSections: [LyricSectionSource] = []
    @State private var slides: [LyricSlide] = []
    @State private var styleProfile = LyricStyleProfile.default
    @State private var language: LyricLanguage = .unknown
    @State private var importError: String?
    @State private var didLoadInitialState = false
    @State private var preferredColumn: NavigationSplitViewColumn = .detail
    @State private var compactColumnVisibility = NavigationSplitViewVisibility.doubleColumn
    @State private var selectedPage: LyricEditorNavigationOption = .lyrics
    @State private var path = NavigationPath()
    @State private var selectedThemeID: UUID?
    @State private var styleSnapshotAtLoad: SlideTextStyle = .default
    @State private var showSaveThemePrompt = false
    @State private var themeNameDraft = ""
    @State private var suppressMaxLinesReparse = true
    /// Art direction rewrites the slides itself. The next max-lines update must
    /// not rebuild them and collapse the song back into the first phrase.
    @State private var skipNextLayoutRechunk = false
    @State private var revealedSlideID: UUID?
    @State private var lyricSelection: TextSelection?
    @State private var revealToken = 0
    @State private var revealedRange: NSRange?

    private let sidebarWidth: CGFloat = 224

    private var isEditing: Bool { existingLyricID != nil }

    private var editorTitle: String {
        isEditing ? L10n.LyricEditor.editTitle : L10n.LyricEditor.newTitle
    }

    private var usesPersistentSidebar: Bool {
        #if os(macOS)
        true
        #else
        horizontalSizeClass == .regular
        #endif
    }

    private var canSave: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !slides.isEmpty
    }

    private var referenceStyle: SlideTextStyle {
        if let activeTheme {
            return activeTheme.style
        }
        return styleSnapshotAtLoad
    }

    private var hasStyleChanges: Bool {
        styleProfile.defaultStyle != referenceStyle
    }

    private var activeTheme: LyricTheme? {
        if let selectedThemeID,
           let theme = viewModel.themes.first(where: { $0.id == selectedThemeID }) {
            return theme
        }
        if let match = viewModel.themes.first(where: { $0.style == styleProfile.defaultStyle }) {
            return match
        }
        return viewModel.themes.first { $0.name == styleProfile.name }
    }

    private var activeThemeName: String {
        if let activeTheme {
            return activeTheme.name
        }

        let profileName = styleProfile.name.trimmingCharacters(in: .whitespacesAndNewlines)
        if profileName.isEmpty {
            return L10n.LyricEditor.customStyle
        }
        return profileName
    }

    var body: some View {
        #if os(macOS)
        macEditorRoot
        #else
        iosEditorRoot
        #endif
    }

    #if os(macOS)
    private var macEditorRoot: some View {
        VStack(spacing: 0) {
            macEditorHeaderChrome
            editorWorkspace
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(editorBackground)
        .ignoresSafeArea(edges: .top)
        .modifier(LyricEditorLifecycleModifier(
            configureOnAppear: handleEditorAppear,
            importError: $importError,
            showSaveThemePrompt: $showSaveThemePrompt,
            themeNameDraft: $themeNameDraft,
            saveThemeAndLyric: saveThemeAndLyric,
            performSaveLyric: performSaveLyric,
            suppressMaxLinesReparse: suppressMaxLinesReparse,
            skipNextLayoutRechunk: $skipNextLayoutRechunk,
            rechunkSlides: rechunkSlides,
            style: styleProfile.defaultStyle
        ))
    }
    #endif

    #if os(iOS)
    private var iosEditorRoot: some View {
        editorWorkspace
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(editorBackground)
            .toolbar {
                toolbarContent
            }
            .toolbarBackground(editorBackgroundColor, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .navigationBarTitleDisplayMode(.inline)
            .tint(.primary)
            .modifier(LyricEditorLifecycleModifier(
                configureOnAppear: handleEditorAppear,
                importError: $importError,
                showSaveThemePrompt: $showSaveThemePrompt,
                themeNameDraft: $themeNameDraft,
                saveThemeAndLyric: saveThemeAndLyric,
                performSaveLyric: performSaveLyric,
                suppressMaxLinesReparse: suppressMaxLinesReparse,
                skipNextLayoutRechunk: $skipNextLayoutRechunk,
                rechunkSlides: rechunkSlides,
                style: styleProfile.defaultStyle
            ))
    }
    #endif

    @ViewBuilder
    private var editorWorkspace: some View {
        Group {
            if usesPersistentSidebar {
                persistentSidebarLayout
            } else {
                compactSplitLayout
            }
        }
        .clipped()
    }

    private var macEditorHeaderChrome: some View {
        MacLyricEditorHeaderChrome(
            title: editorTitle,
            canSave: canSave,
            saveHint: saveHint,
            onCancel: closeEditor,
            onSave: handleSaveTapped
        )
    }

    private func handleEditorAppear() {
        guard !didLoadInitialState else { return }
        didLoadInitialState = true
        loadInitialState()
        styleSnapshotAtLoad = styleProfile.defaultStyle
        syncSelectedThemeID()
        suppressMaxLinesReparse = false
        selectedPage = .lyrics
        compactColumnVisibility = .doubleColumn
        preferredColumn = .detail
    }

    @ViewBuilder
    private var persistentSidebarLayout: some View {
        HStack(spacing: 0) {
            sidebarList
                .frame(width: sidebarWidth)
                .background(sidebarBackground)

            Divider()

            detailNavigationStack(for: selectedPage)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }

    @ViewBuilder
    private var compactSplitLayout: some View {
        NavigationSplitView(
            columnVisibility: $compactColumnVisibility,
            preferredCompactColumn: $preferredColumn
        ) {
            sidebarList
                .navigationSplitViewColumnWidth(min: 240, ideal: 260, max: 300)
        } detail: {
            detailNavigationStack(for: selectedPage)
        }
        .navigationSplitViewStyle(.balanced)
    }

    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .cancellationAction) {
            Button(L10n.Common.cancel) {
                closeEditor()
            }
        }

        ToolbarItem(placement: .principal) {
            Text(editorTitle)
                .font(.headline)
        }

        ToolbarItem(placement: .confirmationAction) {
            Button(L10n.Common.save) {
                handleSaveTapped()
            }
            .fontWeight(.semibold)
            .disabled(!canSave)
            .opacity(canSave ? 1 : 0.45)
        }
    }

    private var saveHint: String? {
        canSave ? nil : L10n.LyricEditor.saveHint
    }

    @ViewBuilder
    private var sidebarList: some View {
        VStack(alignment: .leading, spacing: 0) {
            VStack(alignment: .leading, spacing: 16) {
                #if os(iOS)
                sidebarHeader
                #endif

                VStack(spacing: 6) {
                    ForEach(LyricEditorNavigationOption.mainPages) { page in
                        LyricEditorNavRow(
                            title: page.title,
                            systemImage: page.systemImage,
                            isSelected: selectedPage == page
                        ) {
                            selectPage(page)
                        }
                    }
                }
            }
            .padding(LyricEditorChrome.sidebarInset)

            Spacer(minLength: 12)

            sidebarActiveTheme
                .padding(LyricEditorChrome.sidebarInset)
        }
        .frame(maxHeight: .infinity, alignment: .top)
        .frame(minWidth: 200)
    }

    private var sidebarBackground: Color {
        editorBackgroundColor
    }

    private func selectPage(_ page: LyricEditorNavigationOption) {
        if selectedPage == page {
            preferredColumn = .detail
            return
        }

        path = NavigationPath()
        selectedPage = page
        preferredColumn = .detail
        compactColumnVisibility = .doubleColumn
    }

    @ViewBuilder
    private func detailNavigationStack(for page: LyricEditorNavigationOption) -> some View {
        NavigationStack(path: $path) {
            detailContent(for: page)
                .navigationDestination(for: UUID.self) { slideID in
                    slideDetailView(slideID: slideID)
                }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(editorBackground)
    }

    #if os(iOS)
    @ViewBuilder
    private var sidebarHeader: some View {
        Text(editorTitle)
            .font(.title2.weight(.bold))
            .foregroundStyle(.primary)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.vertical, 4)
    }
    #endif

    @ViewBuilder
    private var sidebarActiveTheme: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(L10n.LyricEditor.styleSection)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)

            Button {
                selectPage(.typography)
            } label: {
                HStack(spacing: 10) {
                    ThemeMiniPreview(
                        style: styleProfile.defaultStyle,
                        height: 36,
                        defaultBackgroundSettings: viewModel.settings.defaultBackground
                    )
                    .frame(width: 48)

                    VStack(alignment: .leading, spacing: 2) {
                        Text(activeThemeName)
                            .font(.caption.weight(.semibold))
                            .lineLimit(1)

                        Text(styleProfile.defaultStyle.fontFamily.label)
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }

                    Spacer(minLength: 0)

                    Image(systemName: "chevron.right")
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(.tertiary)
                }
                .padding(10)
                .background {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(Color.primary.opacity(0.04))
                }
                .overlay {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .strokeBorder(Color.primary.opacity(0.08), lineWidth: 1)
                }
            }
            .buttonStyle(.plain)
            .accessibilityLabel("\(L10n.LyricEditor.openTextStyle), \(activeThemeName)")
        }
    }

    @ViewBuilder
    private func detailContent(for page: LyricEditorNavigationOption) -> some View {
        Group {
            switch page {
            case .lyrics:
                lyricsSectionContent
            case .typography:
                typographyEditorContent
            }
        }
        .onChange(of: styleProfile.defaultStyle) { _, _ in
            syncSelectedThemeID()
        }
    }

    @ViewBuilder
    private var typographyEditorContent: some View {
        GlobalStyleEditorContent(
            viewModel: viewModel,
            style: $styleProfile.defaultStyle,
            profileName: $styleProfile.name,
            selectedThemeID: $selectedThemeID,
            styleProfile: $styleProfile,
            defaultAnimationProfile: $styleProfile.defaultAnimationProfile,
            slides: $slides,
            language: language,
            defaultBackgroundSettings: viewModel.settings.defaultBackground,
            onLayoutStyleChange: rechunkSlides,
            onArtDirectionSlidesChanged: { newSlides in
                skipNextLayoutRechunk = styleProfile.defaultStyle.maxLinesPerSlide != 1
                sourceSections = LyricImportParser.sections(from: newSlides)
            }
        )
    }

    @ViewBuilder
    private func slideDetailView(slideID: UUID) -> some View {
        if let index = slides.firstIndex(where: { $0.id == slideID }) {
            SlideDetailEditorView(
                slide: $slides[index],
                styleProfile: $styleProfile,
                language: language,
                defaultBackgroundSettings: viewModel.settings.defaultBackground,
                onDelete: { deleteSlide(id: slideID) },
                onSlideContentChanged: { syncSectionFromEditedSlide(slideID) }
            )
        }
    }

    @ViewBuilder
    private var lyricsSectionContent: some View {
        VStack(spacing: 0) {
            lyricIdentityBar
            Divider()

            if usesPersistentSidebar {
                HStack(spacing: 0) {
                    LyricEditorSlideRail(
                        slides: slides,
                        styleProfile: styleProfile,
                        language: language,
                        defaultBackgroundSettings: viewModel.settings.defaultBackground,
                        revealedSlideID: revealedSlideID,
                        onSelect: revealSlideInSource
                    )
                    .frame(width: 340)

                    Divider()

                    lyricSourcePane
                }
            } else {
                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        LyricEditorSlideRail(
                            slides: slides,
                            styleProfile: styleProfile,
                            language: language,
                            defaultBackgroundSettings: viewModel.settings.defaultBackground,
                            revealedSlideID: revealedSlideID,
                            scrollsIndependently: false,
                            onSelect: revealSlideInSource
                        )
                        Divider()
                        lyricSourcePane
                            .frame(minHeight: 320)
                    }
                }
                .scrollDismissesKeyboard(.interactively)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }

    private var lyricIdentityBar: some View {
        Group {
            if usesPersistentSidebar {
                HStack(alignment: .bottom, spacing: 12) {
                    identityField(
                        title: L10n.LyricEditor.title,
                        prompt: L10n.LyricEditor.titlePlaceholder,
                        text: $title
                    )
                    identityField(
                        title: L10n.LyricEditor.artist,
                        prompt: L10n.LyricEditor.artistPlaceholder,
                        text: $author
                    )
                    pasteLyricsButton
                }
            } else {
                VStack(alignment: .leading, spacing: 12) {
                    identityField(
                        title: L10n.LyricEditor.title,
                        prompt: L10n.LyricEditor.titlePlaceholder,
                        text: $title
                    )
                    identityField(
                        title: L10n.LyricEditor.artist,
                        prompt: L10n.LyricEditor.artistPlaceholder,
                        text: $author
                    )
                    pasteLyricsButton
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
    }

    private func identityField(title: String, prompt: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)

            TextField("", text: text, prompt: Text(prompt))
                .textFieldStyle(.roundedBorder)
                .accessibilityLabel(title)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var pasteLyricsButton: some View {
        Button(action: importFromClipboard) {
            Label(L10n.LyricEditor.pasteLyrics, systemImage: "doc.on.clipboard")
        }
        .buttonStyle(.bordered)
        .fixedSize()
        .help(L10n.LyricEditor.pasteHelp)
        .accessibilityHint(L10n.LyricEditor.pasteHelp)
    }

    private var lyricSourcePane: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .top, spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(L10n.LyricEditor.source)
                        .font(.subheadline.weight(.semibold))

                    Text(L10n.LyricEditor.sourceHelp(maxLines: styleProfile.defaultStyle.maxLinesPerSlide))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 12)

                Button(action: reparseFromRawContent) {
                    Label(L10n.LyricEditor.updateSlides, systemImage: "arrow.clockwise")
                }
                .buttonStyle(.borderedProminent)
                .disabled(rawContent.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                .fixedSize()
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
            .padding(.bottom, 12)

            ZStack(alignment: .topLeading) {
                TextEditor(text: $rawContent, selection: $lyricSelection)
                    .font(.body)
                    .scrollContentBackground(.hidden)
                    .padding(.horizontal, 12)
                    .padding(.bottom, 12)
                    .accessibilityLabel(L10n.LyricEditor.source)

                LyricSourceSelectionScroller(token: revealToken, range: revealedRange)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .allowsHitTesting(false)
                    .accessibilityHidden(true)

                if rawContent.isEmpty {
                    Text(L10n.LyricEditor.sourcePlaceholder)
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .padding(.top, 8)
                        .padding(.leading, 17)
                        .padding(.trailing, 20)
                        .allowsHitTesting(false)
                        .accessibilityHidden(true)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }

    private var editorBackgroundColor: Color {
        #if os(macOS)
        Color(nsColor: .windowBackgroundColor)
        #else
        Color(uiColor: .systemGroupedBackground)
        #endif
    }

    @ViewBuilder
    private var editorBackground: some View {
        editorBackgroundColor
    }

    private func revealSlideInSource(_ slide: LyricSlide) {
        revealToken += 1
        let token = revealToken
        let match = LyricSlideTextSpan.range(of: slide, in: rawContent, slides: slides)
        withAnimation(.easeOut(duration: 0.2)) {
            revealedSlideID = slide.id
        }
        if let match {
            lyricSelection = TextSelection(range: match)
            revealedRange = NSRange(match, in: rawContent)
        } else {
            lyricSelection = nil
            revealedRange = nil
        }

        Task {
            try? await Task.sleep(for: .milliseconds(1400))
            guard token == revealToken else { return }
            withAnimation(.easeOut(duration: 0.35)) {
                revealedSlideID = nil
            }
            lyricSelection = nil
            revealedRange = nil
        }
    }

    private func syncSelectedThemeID() {
        if let match = viewModel.themes.first(where: { $0.style == styleProfile.defaultStyle }) {
            selectedThemeID = match.id
        } else if let match = viewModel.themes.first(where: { $0.name == styleProfile.name }) {
            selectedThemeID = match.id
        }
    }

    private func loadInitialState() {
        guard let existingLyricID,
              let existingLyric = viewModel.lyrics.first(where: { $0.id == existingLyricID }) else {
            return
        }
        title = existingLyric.title
        styleProfile = existingLyric.styleProfile
        language = existingLyric.language

        slides = existingLyric.storedSlides.isEmpty
            ? existingLyric.slides
            : existingLyric.storedSlides.sorted { $0.order < $1.order }

        if !existingLyric.sourceSections.isEmpty {
            sourceSections = existingLyric.sourceSections
        } else if !existingLyric.content.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            sourceSections = LyricImportParser.parseSections(existingLyric.content).sections
        } else {
            sourceSections = LyricImportParser.sections(from: slides)
        }

        if !slides.isEmpty {
            let linkedSectionIDs = Set(slides.compactMap(\.sourceSectionID))
            let canonicalSectionIDs = Set(sourceSections.map(\.id))
            if linkedSectionIDs.isEmpty || !linkedSectionIDs.isSubset(of: canonicalSectionIDs) {
                sourceSections = LyricImportParser.sections(from: slides)
            }
        }

        if !sourceSections.isEmpty, !slides.isEmpty {
            sourceSections = LyricSlideMetadataPreservation.syncSections(
                from: slides,
                into: sourceSections
            )
        }
        if !sourceSections.isEmpty {
            rechunkSlides()
        } else {
            slides = []
        }

        syncRawContentFromSections()
    }

    private func importFromClipboard() {
        do {
            let result = try viewModel.importLyricsFromClipboard(styleProfile: styleProfile)
            applyImportResult(result)
        } catch {
            importError = error.localizedDescription
        }
    }

    private func applyImportResult(_ result: LyricImportResult) {
        if let inferredTitle = result.title, title.isEmpty {
            title = inferredTitle
        }
        sourceSections = result.sections
        language = result.language
        rechunkSlides()
        syncRawContentFromSections()
        if let warning = result.warnings.first, result.slides.isEmpty {
            importError = warning
        }
    }

    private func rechunkSlides() {
        guard !sourceSections.isEmpty else {
            slides = []
            return
        }

        let previousSlides = slides
        let rechunks = LyricImportParser.makeSlides(
            from: sourceSections,
            style: styleProfile.defaultStyle
        )
        let preserved = LyricSlideMetadataPreservation.apply(previousSlides: previousSlides, to: rechunks)
        slides = LyricSlideMetadataPreservation.applySectionTags(from: sourceSections, to: preserved)
    }

    private func reparseFromRawContent() {
        rawContent = LyricImportParser.normalizedLineBreaks(rawContent)
        let result = LyricImportParser.parseSections(rawContent)
        sourceSections = result.sections
        language = result.language
        rechunkSlides()
        syncRawContentFromSections()
        if sourceSections.isEmpty {
            importError = LyricImportError.empty.errorDescription
        }
    }

    private func syncRawContentFromSections() {
        rawContent = LyricImportParser.rawText(from: sourceSections, language: language)
    }

    /// Applies slide-level edits (tag/text) back onto canonical sections before save or re-chunking.
    private func syncSourceSectionsFromSlides() {
        guard !sourceSections.isEmpty else {
            if !slides.isEmpty {
                sourceSections = LyricImportParser.sections(from: slides)
            }
            return
        }

        sourceSections = LyricSlideMetadataPreservation.syncSections(
            from: slides,
            into: sourceSections
        )

        let tagsBySectionID = Dictionary(uniqueKeysWithValues: sourceSections.map { ($0.id, $0.tag) })
        for index in slides.indices {
            guard let sectionID = slides[index].sourceSectionID,
                  let canonicalTag = tagsBySectionID[sectionID] else { continue }
            slides[index].tag = canonicalTag
        }
    }

    private func syncRawContentIfEdited() {
        let expectedRaw = LyricImportParser.rawText(from: sourceSections, language: language)
        let normalizedExpected = LyricImportParser.normalizedLineBreaks(expectedRaw)
        let normalizedRaw = LyricImportParser.normalizedLineBreaks(rawContent)
        guard normalizedRaw != normalizedExpected else { return }

        let parsed = LyricImportParser.parseSections(rawContent)
        sourceSections = parsed.sections
        language = parsed.language
        if parsed.sections.isEmpty {
            slides = []
        }
    }

    private func syncSectionFromEditedSlide(_ slideID: UUID) {
        _ = slideID
        syncSourceSectionsFromSlides()
        rechunkSlides()
        syncRawContentFromSections()
    }

    private func deleteSlide(id: UUID) {
        if let slide = slides.first(where: { $0.id == id }),
           let sectionID = slide.sourceSectionID,
           let sectionIndex = sourceSections.firstIndex(where: { $0.id == sectionID }) {
            let sectionSlides = slides
                .filter { $0.sourceSectionID == sectionID }
                .sorted { $0.order < $1.order }

            var lineOffset = 0
            for sectionSlide in sectionSlides {
                let slideLines = LyricImportParser.lines(from: sectionSlide.text)
                if sectionSlide.id == id {
                    let end = lineOffset + slideLines.count
                    if lineOffset < end, end <= sourceSections[sectionIndex].lines.count {
                        sourceSections[sectionIndex].lines.removeSubrange(lineOffset..<end)
                    }
                    if sourceSections[sectionIndex].lines.isEmpty {
                        sourceSections.remove(at: sectionIndex)
                    }
                    break
                }
                lineOffset += slideLines.count
            }
        } else {
            slides.removeAll { $0.id == id }
            sourceSections = LyricImportParser.sections(from: slides)
        }

        rechunkSlides()
        syncRawContentFromSections()
    }

    private func handleSaveTapped() {
        if hasStyleChanges {
            themeNameDraft = styleProfile.name.isEmpty ? L10n.ThemePrompt.defaultName : styleProfile.name
            KeyboardDismissal.dismissIfNeeded()
            showSaveThemePrompt = true
        } else {
            performSaveLyric()
        }
    }

    private func saveThemeAndLyric() {
        let trimmed = themeNameDraft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        viewModel.saveTheme(name: trimmed, style: styleProfile.defaultStyle)
        styleProfile.name = trimmed
        if let saved = viewModel.themes.first(where: { $0.name == trimmed }) {
            selectedThemeID = saved.id
        }
        performSaveLyric()
    }

    private func performSaveLyric() {
        syncRawContentIfEdited()
        syncSourceSectionsFromSlides()
        if !sourceSections.isEmpty {
            rechunkSlides()
        }
        syncRawContentFromSections()
        viewModel.saveLyric(
            id: existingLyricID,
            title: title,
            slides: slides,
            styleProfile: styleProfile,
            language: language,
            rawContent: rawContent,
            sourceSections: sourceSections
        )
        closeEditor()
    }

    private func closeEditor() {
        #if os(macOS)
        dismissWindow(id: "lyric-editor")
        #else
        viewModel.dismissLyricEditor()
        #endif
        dismiss()
    }
}

private struct LyricEditorLifecycleModifier: ViewModifier {
    let configureOnAppear: () -> Void
    @Binding var importError: String?
    @Binding var showSaveThemePrompt: Bool
    @Binding var themeNameDraft: String
    let saveThemeAndLyric: () -> Void
    let performSaveLyric: () -> Void
    let suppressMaxLinesReparse: Bool
    @Binding var skipNextLayoutRechunk: Bool
    let rechunkSlides: () -> Void
    let style: SlideTextStyle

    private var importErrorPresented: Binding<Bool> {
        Binding(
            get: { importError != nil },
            set: { if !$0 { importError = nil } }
        )
    }

    func body(content: Content) -> some View {
        content
            .onAppear(perform: configureOnAppear)
            .alert(L10n.LyricEditor.importError, isPresented: importErrorPresented) {
                Button(L10n.Common.ok, role: .cancel) {}
            } message: {
                Text(importError ?? "")
            }
            .sheet(isPresented: $showSaveThemePrompt) {
                ThemeSavePromptSheet(
                    isPresented: $showSaveThemePrompt,
                    themeName: $themeNameDraft,
                    message: L10n.ThemePrompt.lyricMessage,
                    secondaryButtonTitle: L10n.ThemePrompt.saveLyricOnly,
                    onSaveTheme: saveThemeAndLyric,
                    onSecondary: performSaveLyric
                )
            }
            .onChange(of: style.maxLinesPerSlide) { _, _ in
                if skipNextLayoutRechunk {
                    skipNextLayoutRechunk = false
                    return
                }
                guard !suppressMaxLinesReparse else { return }
                rechunkSlides()
            }
            .onChange(of: style.maxFontSize) { _, _ in
                guard !suppressMaxLinesReparse else { return }
                rechunkSlides()
            }
            .onChange(of: style.lineSpacing) { _, _ in
                guard !suppressMaxLinesReparse else { return }
                rechunkSlides()
            }
            .onChange(of: style.horizontalPaddingRatio) { _, _ in
                guard !suppressMaxLinesReparse else { return }
                rechunkSlides()
            }
            .onChange(of: style.verticalPaddingRatio) { _, _ in
                guard !suppressMaxLinesReparse else { return }
                rechunkSlides()
            }
    }
}

/// Scrolls the lyric editor to a passage and flashes it, without leaving the caret there.
private struct LyricSourceSelectionScroller: View {
    let token: Int
    let range: NSRange?

    var body: some View {
        #if os(macOS)
        MacLyricSourceSelectionScroller(token: token, range: range)
        #else
        IOSLyricSourceSelectionScroller(token: token, range: range)
        #endif
    }
}

#if os(macOS)
private struct MacLyricSourceSelectionScroller: NSViewRepresentable {
    let token: Int
    let range: NSRange?

    func makeNSView(context: Context) -> NSView {
        let view = NSView(frame: .zero)
        view.isHidden = true
        return view
    }

    func updateNSView(_ nsView: NSView, context: Context) {
        guard let range, context.coordinator.token != token else { return }
        context.coordinator.token = token
        DispatchQueue.main.async {
            guard let textView = Self.textView(near: nsView) else { return }
            guard range.location != NSNotFound, NSMaxRange(range) <= textView.string.utf16.count else { return }
            textView.scrollRangeToVisible(range)
            textView.showFindIndicator(for: range)
        }
    }

    func makeCoordinator() -> Coordinator { Coordinator() }

    final class Coordinator {
        var token = 0
    }

    private static func textView(near view: NSView) -> NSTextView? {
        var ancestor: NSView? = view.superview
        while let current = ancestor {
            if let textView = findTextView(in: current) { return textView }
            ancestor = current.superview
        }
        return nil
    }

    private static func findTextView(in view: NSView) -> NSTextView? {
        if let textView = view as? NSTextView { return textView }
        for subview in view.subviews {
            if let textView = findTextView(in: subview) { return textView }
        }
        return nil
    }
}
#else
private struct IOSLyricSourceSelectionScroller: UIViewRepresentable {
    let token: Int
    let range: NSRange?

    func makeUIView(context: Context) -> UIView {
        let view = UIView(frame: .zero)
        view.isHidden = true
        return view
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        guard let range, context.coordinator.token != token else { return }
        context.coordinator.token = token
        DispatchQueue.main.async {
            guard let textView = Self.textView(near: uiView) else { return }
            guard range.location != NSNotFound, NSMaxRange(range) <= textView.text.utf16.count else { return }
            textView.scrollRangeToVisible(range)
        }
    }

    func makeCoordinator() -> Coordinator { Coordinator() }

    final class Coordinator {
        var token = 0
    }

    private static func textView(near view: UIView) -> UITextView? {
        var ancestor: UIView? = view.superview
        while let current = ancestor {
            if let textView = findTextView(in: current) { return textView }
            ancestor = current.superview
        }
        return nil
    }

    private static func findTextView(in view: UIView) -> UITextView? {
        if let textView = view as? UITextView { return textView }
        for subview in view.subviews {
            if let textView = findTextView(in: subview) { return textView }
        }
        return nil
    }
}
#endif
