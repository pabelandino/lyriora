//
//  BiblePresentationSheet.swift
//  Lyriora
//

import SwiftUI

struct BiblePresentationSheet: View {
    @Bindable var viewModel: AppViewModel
    @Environment(\.dismiss) private var dismiss

    private let hintsListHeight: CGFloat = 280

    @State private var showsStyleControls = false
    @State private var passageMessage: String?
    @State private var manualBookNumber = 43
    @State private var manualChapter = 3
    @State private var manualVerse = 16
    @State private var languageFilter = "all"

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    versionHeader
                    searchCard
                    hintsSection
                    manualPassageCard
                    styleSection

                    if let error = viewModel.bibleImportErrorMessage {
                        Text(error)
                            .font(.footnote)
                            .foregroundStyle(.red)
                    }
                }
                .padding(20)
            }
            .navigationTitle(L10n.Bible.title)
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(L10n.Bible.close) { dismiss() }
                }
            }
        }
        .onAppear {
            if let code = viewModel.selectedBibleVersion?.languageCode,
               AppLocale(rawValue: code) != nil {
                languageFilter = code
            }
            syncManualSelection()
        }
        .onChange(of: viewModel.loadedBibleIndex?.books.count) { _, _ in
            syncManualSelection()
        }
    }

    private var versionHeader: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                languageFilterMenu

                Spacer(minLength: 0)

                Button {
                    beginBibleImport()
                } label: {
                    Label(L10n.Bible.importXML, systemImage: "square.and.arrow.down")
                }
                .accessibilityLabel(L10n.Bible.importXML)

                if let selected = viewModel.selectedBibleVersion {
                    Button(role: .destructive) {
                        viewModel.deleteBibleVersion(selected)
                    } label: {
                        Image(systemName: "trash")
                    }
                    .accessibilityLabel(L10n.Bible.removeVersion)
                }
            }

            if viewModel.bibleVersions.isEmpty {
                Label(L10n.Bible.emptyLibrary, systemImage: "book.closed")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            } else if visibleBibleVersions.isEmpty {
                Text(L10n.Bible.noVersionForLanguage)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            } else {
                HStack(spacing: 12) {
                    versionMenu

                    if viewModel.isLoadingBibleIndex {
                        ProgressView()
                            .controlSize(.small)
                    }
                }
            }
        }
    }

    private var languageFilterMenu: some View {
        Menu {
            Button {
                applyLanguageFilter("all")
            } label: {
                languageFilterRow(title: L10n.Bible.allLanguages, isSelected: languageFilter == "all")
            }

            ForEach(AppLocale.allCases) { locale in
                Button {
                    applyLanguageFilter(locale.languageCode)
                } label: {
                    languageFilterRow(
                        title: locale.localizedName,
                        isSelected: languageFilter == locale.languageCode
                    )
                }
            }
        } label: {
            HStack(spacing: 6) {
                Image(systemName: "globe")
                Text(languageFilterTitle)
                Image(systemName: "chevron.up.chevron.down")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background {
                Capsule(style: .continuous)
                    .fill(.primary.opacity(0.06))
            }
        }
        .biblePickerMenu(hugsContent: true)
        .accessibilityLabel(L10n.Bible.language)
    }

    private var versionMenu: some View {
        Menu {
            ForEach(visibleBibleVersions) { version in
                Button {
                    viewModel.selectBibleVersion(version)
                } label: {
                    if version.id == viewModel.selectedBibleVersionID {
                        Label(version.prettyDisplayName, systemImage: "checkmark")
                    } else {
                        Text(version.prettyDisplayName)
                    }
                }
            }
        } label: {
            HStack(spacing: 8) {
                Image(systemName: "book.closed.fill")
                Text(selectedVersionTitle)
                    .font(.headline)
                Image(systemName: "chevron.up.chevron.down")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background {
                Capsule(style: .continuous)
                    .fill(.primary.opacity(0.06))
            }
        }
        .biblePickerMenu(hugsContent: true)
    }

    private var visibleBibleVersions: [BibleVersionManifest] {
        guard languageFilter != "all" else { return viewModel.bibleVersions }
        return viewModel.bibleVersions.filter { $0.languageCode == languageFilter }
    }

    private var languageFilterTitle: String {
        guard languageFilter != "all" else { return L10n.Bible.allLanguages }
        return AppLocale(rawValue: languageFilter)?.localizedName ?? L10n.Bible.allLanguages
    }

    private var selectedVersionTitle: String {
        if let selected = viewModel.selectedBibleVersion,
           visibleBibleVersions.contains(where: { $0.id == selected.id }) {
            return selected.prettyDisplayName
        }
        return visibleBibleVersions.first?.prettyDisplayName ?? L10n.Bible.noVersionForLanguage
    }

    @ViewBuilder
    private func languageFilterRow(title: String, isSelected: Bool) -> some View {
        if isSelected {
            Label(title, systemImage: "checkmark")
        } else {
            Text(title)
        }
    }

    private func beginBibleImport() {
        #if os(macOS)
        guard let url = MacFileImportPanel.pickBibleXML() else { return }
        viewModel.importBibleVersion(from: url)
        #else
        viewModel.isBibleVersionImportPresented = true
        #endif
    }

    private func applyLanguageFilter(_ code: String) {
        languageFilter = code
        let visible = visibleBibleVersions
        guard let selected = viewModel.selectedBibleVersion else {
            if let first = visible.first {
                viewModel.selectBibleVersion(first)
            }
            return
        }
        if !visible.contains(where: { $0.id == selected.id }), let first = visible.first {
            viewModel.selectBibleVersion(first)
        }
    }

    private var searchCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.secondary)
                TextField(L10n.Bible.searchPlaceholder, text: searchBinding)
                    #if os(iOS)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    #endif
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .background {
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(.primary.opacity(0.05))
            }

            Text(L10n.Bible.searchHint)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }

    @ViewBuilder
    private var hintsSection: some View {
        if !viewModel.bibleSearchHints.isEmpty || viewModel.isSearchingBible {
            VStack(alignment: .leading, spacing: 8) {
                HStack(spacing: 8) {
                    Text(L10n.Bible.suggestions)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.secondary)

                    Spacer(minLength: 0)

                    if viewModel.isSearchingBible {
                        ProgressView()
                            .controlSize(.small)
                    }
                }

                ScrollView {
                    LazyVStack(spacing: 8) {
                        ForEach(viewModel.bibleSearchHints) { hint in
                            hintRow(hint)
                        }
                    }
                }
                .frame(height: hintsListHeight)
            }
        } else if !viewModel.bibleSearchQuery.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
                  viewModel.loadedBibleIndex != nil,
                  !viewModel.isLoadingBibleIndex,
                  !viewModel.isSearchingBible {
            VStack(alignment: .leading, spacing: 8) {
                Text(L10n.Bible.suggestions)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.secondary)

                ContentUnavailableView(
                    L10n.Bible.noMatches,
                    systemImage: "text.magnifyingglass",
                    description: Text(L10n.Bible.noMatchesDetail)
                )
                .frame(height: hintsListHeight)
                .frame(maxWidth: .infinity)
            }
        }
    }

    private func hintRow(_ hint: BibleSearchHint) -> some View {
        Button {
            if viewModel.presentBibleHint(hint) {
                dismiss()
            } else {
                passageMessage = Self.passageMissingMessage
            }
        } label: {
            HStack(alignment: .top, spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(hint.title)
                        .font(.body.weight(.semibold))
                        .foregroundStyle(.primary)
                    if let subtitle = hint.subtitle {
                        Text(subtitle)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .lineLimit(2)
                            .multilineTextAlignment(.leading)
                    }
                }
                Spacer(minLength: 0)
                Image(systemName: "arrow.up.right")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.tertiary)
            }
            .padding(14)
            .background {
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(.primary.opacity(0.05))
            }
        }
        .buttonStyle(.plain)
    }

    private var manualPassageCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(L10n.Bible.goToPassage)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.secondary)

            VStack(spacing: 12) {
                HStack(alignment: .top, spacing: 10) {
                    passageMenu(title: L10n.Bible.book, value: selectedBook?.localizedName ?? "—") {
                        ForEach(BibleBookCatalog.books) { book in
                            Button(book.localizedName) {
                                manualBookNumber = book.number
                                passageMessage = nil
                                clampManualChapterAndVerse()
                            }
                        }
                    }

                    if let book = selectedBook {
                        passageMenu(title: L10n.Bible.chapter, value: "\(manualChapter)") {
                            ForEach(1...book.chapterCount, id: \.self) { chapter in
                                Button("\(chapter)") {
                                    manualChapter = chapter
                                    passageMessage = nil
                                    clampManualVerse()
                                }
                            }
                        }

                        passageMenu(
                            title: L10n.Bible.verse,
                            value: indexedVerses.isEmpty ? "—" : "\(manualVerse)"
                        ) {
                            if indexedVerses.isEmpty {
                                Button(Self.noVersesMessage) {}
                                    .disabled(true)
                            } else {
                                ForEach(indexedVerses, id: \.number) { verse in
                                    Button("\(verse.number)") {
                                        manualVerse = verse.number
                                        passageMessage = nil
                                    }
                                }
                            }
                        }
                    }
                }

                Text(manualReferencePreview)
                    .font(.title3.weight(.bold))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 2)

                if let passageMessage {
                    Text(passageMessage)
                        .font(.footnote)
                        .foregroundStyle(.red)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }

                Button {
                    let presented = viewModel.presentBibleSelection(
                        bookNumber: manualBookNumber,
                        chapter: manualChapter,
                        verse: manualVerse
                    )
                    if presented {
                        dismiss()
                    } else {
                        passageMessage = Self.passageMissingMessage
                    }
                } label: {
                    Label(L10n.Bible.present(manualReferencePreview), systemImage: "play.rectangle.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .disabled(viewModel.loadedBibleIndex == nil || indexedVerses.isEmpty)
            }
            .padding(16)
            .background {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(.primary.opacity(0.05))
            }
        }
    }

    private var styleSection: some View {
        DisclosureGroup(isExpanded: $showsStyleControls) {
            VStack(alignment: .leading, spacing: 18) {
                BibleThemeQuickPicker(
                    themes: viewModel.recentBibleThemes,
                    selectedThemeID: viewModel.settings.biblePresentation.selectedThemeID,
                    defaultBackgroundSettings: viewModel.settings.defaultBackground,
                    onSelect: { theme in
                        viewModel.applyBibleTheme(theme)
                    }
                )

                SlideStyleControlsView(
                    style: bibleStyleBinding,
                    showsMaxLinesStepper: true,
                    onMaxLinesPerSlideChange: {
                        viewModel.refreshBibleSlidesIfNeeded()
                    }
                )

                BibleTransitionStyleSection(
                    animationProfile: bibleAnimationBinding
                )
            }
            .padding(.top, 8)
        } label: {
            Text(L10n.Bible.textStyle)
                .font(.subheadline.weight(.semibold))
        }
    }

    private func passageMenu<Content: View>(
        title: String,
        value: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
            Menu {
                content()
            } label: {
                HStack(spacing: 6) {
                    Text(value)
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                    Spacer(minLength: 4)
                    Image(systemName: "chevron.up.chevron.down")
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal, 10)
                .padding(.vertical, 8)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background {
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(.background.opacity(0.55))
                }
            }
            .biblePickerMenu()
        }
        .frame(maxWidth: .infinity)
    }

    private var selectedBook: BibleBookInfo? {
        BibleBookCatalog.book(number: manualBookNumber)
    }

    private var indexedVerses: [BibleVerseIndex] {
        viewModel.loadedBibleIndex?
            .book(manualBookNumber)?
            .chapter(manualChapter)?
            .verses ?? []
    }

    private var manualReferencePreview: String {
        guard let book = BibleBookCatalog.book(number: manualBookNumber) else {
            return "—"
        }
        return book.localizedReference(chapter: manualChapter, verse: manualVerse)
    }

    private var searchBinding: Binding<String> {
        Binding(
            get: { viewModel.bibleSearchQuery },
            set: { viewModel.updateBibleSearchQuery($0) }
        )
    }

    private var bibleStyleBinding: Binding<SlideTextStyle> {
        Binding(
            get: { viewModel.settings.biblePresentation.style },
            set: { newValue in
                viewModel.settings.biblePresentation.style = newValue
                viewModel.settings.biblePresentation.selectedThemeID = nil
                viewModel.saveSettings()
            }
        )
    }

    private var bibleAnimationBinding: Binding<SlideAnimationProfile> {
        Binding(
            get: { viewModel.settings.biblePresentation.animationProfile },
            set: { newValue in
                var profile = newValue
                profile.resetEffects()
                viewModel.settings.biblePresentation.animationProfile = profile
                viewModel.saveSettings()
            }
        )
    }

    private var availableVerseCount: Int {
        viewModel.loadedBibleIndex?
            .book(manualBookNumber)?
            .chapter(manualChapter)?
            .verseCount ?? 0
    }

    private func syncManualSelection() {
        clampManualChapterAndVerse()
    }

    private func clampManualChapterAndVerse() {
        if let book = BibleBookCatalog.book(number: manualBookNumber) {
            manualChapter = min(max(1, manualChapter), book.chapterCount)
        }
        clampManualVerse()
    }

    private static var passageMissingMessage: String {
        String(
            localized: "This passage is not in the imported Bible.",
            locale: AppLocalization.resolvedLocale
        )
    }

    private static var noVersesMessage: String {
        String(
            localized: "No verses in this chapter.",
            locale: AppLocalization.resolvedLocale
        )
    }

    private func clampManualVerse() {
        let count = max(1, availableVerseCount)
        manualVerse = min(max(1, manualVerse), count)
    }
}

private extension View {
    /// One custom menu label. The system menu button was drawing a second border and chevron on top.
    func biblePickerMenu(hugsContent: Bool = false) -> some View {
        #if os(macOS)
        self
            .buttonStyle(.plain)
            .menuStyle(.borderlessButton)
            .menuIndicator(.hidden)
            .fixedSize(horizontal: hugsContent, vertical: false)
        #else
        self.buttonStyle(.plain)
        #endif
    }
}
