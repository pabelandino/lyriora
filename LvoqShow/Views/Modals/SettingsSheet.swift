//
//  SettingsSheet.swift
//  Lyriora
//

import PhotosUI
import SwiftUI
import UniformTypeIdentifiers

struct SettingsSheet: View {
    @Bindable var viewModel: AppViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var isResetConfirmationPresented = false
    @State private var isDeleteAllLyricsConfirmationPresented = false
    @State private var isDefaultBackgroundImporterPresented = false
    @State private var isDefaultBackgroundPhotoPickerPresented = false
    @State private var defaultBackgroundPhotoItems: [PhotosPickerItem] = []

    var body: some View {
        NavigationStack {
            Form {
                languageSection
                bibleCitationSection
                appTourSection
                lyricsLibrarySection
                defaultBackgroundSection

                Section {
                    Button(AppLocalization.text("Reset to Default Settings"), role: .destructive) {
                        isResetConfirmationPresented = true
                    }
                } footer: {
                    Text(AppLocalization.text("Restores the default background and the other saved options."))
                }
            }
            #if os(macOS)
            .formStyle(.grouped)
            #endif
            .navigationTitle(AppLocalization.text("Settings"))
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(AppLocalization.text("Done")) {
                        viewModel.saveSettings()
                        dismiss()
                    }
                }
            }
            .onChange(of: viewModel.settings) { _, _ in
                viewModel.saveSettings()
            }
            .alert(AppLocalization.text("Delete All Lyrics?"), isPresented: $isDeleteAllLyricsConfirmationPresented) {
                Button(AppLocalization.text("Cancel"), role: .cancel) {}

                Button(AppLocalization.text("Delete All"), role: .destructive) {
                    viewModel.deleteAllLyrics()
                }
            } message: {
                Text(AppLocalization.text("This permanently removes every lyric JSON file in your library folder. Playlists that reference those items will be updated. Media files are not deleted."))
            }
            .alert(AppLocalization.text("Reset Settings?"), isPresented: $isResetConfirmationPresented) {
                Button(AppLocalization.text("Cancel"), role: .cancel) {}

                Button(AppLocalization.text("Reset Settings"), role: .destructive) {
                    viewModel.resetSettings()
                }
            } message: {
                Text(AppLocalization.text("All settings, including the default background, will be restored to their defaults. This action cannot be undone."))
            }
        }
        .refreshOnLanguageChange(viewModel.languageRevision)
        #if os(macOS)
        .frame(width: 540, height: 640)
        #endif
    }

    private var languageSection: some View {
        Section {
            Picker(L10n.Settings.languageSection, selection: languagePickerSelection) {
                Text(L10n.Settings.languageSystem).tag("system")
                ForEach(AppLocale.allCases) { locale in
                    Text(L10n.Settings.languageName(for: locale))
                        .tag(locale.languageCode)
                }
            }
            #if os(macOS)
            .pickerStyle(.radioGroup)
            #endif
        } footer: {
            Text(L10n.Settings.languageFooter)
        }
    }

    private var languagePickerSelection: Binding<String> {
        Binding(
            get: { viewModel.settings.uiLanguageCode ?? "system" },
            set: { newValue in
                viewModel.settings.uiLanguageCode = newValue == "system" ? nil : newValue
                viewModel.saveSettings()
            }
        )
    }

    private var bibleCitationSection: some View {
        Section {
            Toggle(L10n.Settings.bibleCitationToggle, isOn: $viewModel.settings.showsBibleCitation)
            Button(L10n.Settings.bibleCitationReset) {
                viewModel.settings.bibleCitationPlacement = .standard
            }
            .disabled(viewModel.settings.bibleCitationPlacement.isStandard)
        } header: {
            Text(L10n.Settings.bibleCitationSection)
        } footer: {
            Text(L10n.Settings.bibleCitationFooter)
        }
    }

    private var appTourSection: some View {
        Section {
            Button(L10n.AppTour.settingsAction) {
                viewModel.presentAppTour()
                dismiss()
            }
        } header: {
            Text(L10n.AppTour.settingsTitle)
        } footer: {
            Text(L10n.AppTour.settingsFooter)
        }
    }

    private var lyricsLibrarySection: some View {
        Section {
            lyricsStorageRow

            Button(AppLocalization.text("Delete All Lyrics"), role: .destructive) {
                isDeleteAllLyricsConfirmationPresented = true
            }
            .disabled(viewModel.lyrics.isEmpty)
        } header: {
            Text(AppLocalization.text("Lyrics Library"))
        } footer: {
            Text(AppLocalization.text("Each song is a `.lyric` JSON file in that folder. Deleting all lyrics does not remove imported media from Documents/Media."))
        }
    }

    private var defaultBackgroundSection: some View {
        Section {
            DefaultBackgroundPreviewCard(settings: viewModel.settings.defaultBackground)
                .frame(height: previewCardHeight)
                .listRowInsets(EdgeInsets(top: 8, leading: 12, bottom: 8, trailing: 12))

            if viewModel.settings.defaultBackground.showsPhotoCredit {
                DefaultBackgroundCreditLabel()
            }

            Button(L10n.Settings.defaultBackgroundUsePhoto) {
                viewModel.useBundledDefaultBackground()
            }
            .disabled(viewModel.settings.defaultBackground.usesBundledPhoto)

            if viewModel.imageAssets.isEmpty {
                Text(L10n.Settings.defaultBackgroundEmpty)
                    .foregroundStyle(.secondary)
            } else {
                Text(L10n.Settings.defaultBackgroundChooseLoaded)
                    .font(.subheadline.weight(.medium))

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(viewModel.imageAssets) { asset in
                            defaultBackgroundChoice(asset)
                        }
                    }
                    .padding(.vertical, 4)
                }
                .frame(height: 78)
            }

            Button(L10n.Settings.defaultBackgroundImport) {
                #if os(macOS)
                importDefaultBackgroundFromMac()
                #else
                isDefaultBackgroundImporterPresented = true
                #endif
            }

            #if os(iOS)
            Button(AppLocalization.text("Photo Library")) {
                isDefaultBackgroundPhotoPickerPresented = true
            }
            #endif

            VStack(alignment: .leading, spacing: 8) {
                Text(AppLocalization.format("Blur: %lld pt", Int(viewModel.settings.defaultBackground.blurRadius)))
                Slider(
                    value: $viewModel.settings.defaultBackground.blurRadius,
                    in: 0...80,
                    step: 1
                )
            }

            VStack(alignment: .leading, spacing: 8) {
                Text(AppLocalization.format("Overlay: %lld%%", Int(viewModel.settings.defaultBackground.overlayOpacity * 100)))
                Slider(
                    value: $viewModel.settings.defaultBackground.overlayOpacity,
                    in: 0.10...0.50,
                    step: 0.01
                )
            }
        } header: {
            Text(AppLocalization.text("Default Background"))
        } footer: {
            Text(L10n.Settings.defaultBackgroundFooter)
        }
        .fileImporter(
            isPresented: $isDefaultBackgroundImporterPresented,
            allowedContentTypes: [.image, .jpeg, .png, .heic, .gif, .webP, .tiff],
            allowsMultipleSelection: false
        ) { result in
            if case .success(let urls) = result {
                Task { await viewModel.importDefaultBackgroundImages(from: urls) }
            }
        }
        .photosPicker(
            isPresented: $isDefaultBackgroundPhotoPickerPresented,
            selection: $defaultBackgroundPhotoItems,
            maxSelectionCount: 1,
            matching: .images
        )
        .onChange(of: defaultBackgroundPhotoItems) { _, items in
            guard !items.isEmpty else { return }
            Task {
                await viewModel.importDefaultBackgroundPhotos(items)
                defaultBackgroundPhotoItems = []
            }
        }
    }

    private func defaultBackgroundChoice(_ asset: MediaAsset) -> some View {
        let isSelected = viewModel.settings.defaultBackground.customImageAssetID == asset.id
        return Button {
            viewModel.useLibraryImageAsDefaultBackground(asset)
        } label: {
            VStack(spacing: 4) {
                defaultBackgroundThumbnail(asset)
                    .frame(width: 72, height: 44)
                    .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                    .overlay {
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .strokeBorder(isSelected ? Color.accentColor : Color.primary.opacity(0.12), lineWidth: isSelected ? 2 : 1)
                    }
                Text(asset.listLabel)
                    .font(.caption2)
                    .lineLimit(1)
                    .frame(width: 72)
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(asset.listLabel)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    @ViewBuilder
    private func defaultBackgroundThumbnail(_ asset: MediaAsset) -> some View {
        let url = viewModel.fileURL(for: asset)
        if let image = LocalFileImageBackground.loadThumbnailImage(from: url) {
            image
                .resizable()
                .scaledToFill()
        } else {
            Color.secondary.opacity(0.2)
        }
    }

    #if os(macOS)
    private func importDefaultBackgroundFromMac() {
        let urls = MacFileImportPanel.pickFiles(
            contentTypes: [.image, .jpeg, .png, .heic, .gif, .webP, .tiff],
            allowsMultipleSelection: false
        )
        guard !urls.isEmpty else { return }
        Task { await viewModel.importDefaultBackgroundImages(from: urls) }
    }
    #endif

    private var previewCardHeight: CGFloat {
        #if os(macOS)
        132
        #else
        88
        #endif
    }

    @ViewBuilder
    private var lyricsStorageRow: some View {
        #if os(macOS)
        VStack(alignment: .leading, spacing: 6) {
            Text(AppLocalization.text("Stored in"))
                .font(.subheadline.weight(.medium))
            Text(viewModel.lyricsStorageDirectoryPath)
                .font(.callout.monospaced())
                .foregroundStyle(.secondary)
                .textSelection(.enabled)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.vertical, 4)
        #else
        LabeledContent(AppLocalization.text("Stored in"), value: viewModel.lyricsStorageDirectoryPath)
            .font(.caption)
            .textSelection(.enabled)
        #endif
    }
}

private struct DefaultBackgroundPreviewCard: View {
    let settings: DefaultBackgroundSettings

    var body: some View {
        BlurredBackgroundLayer(
            blurRadius: settings.blurRadius * Metrics.previewBlurScale,
            overlayOpacity: settings.overlayOpacity
        ) {
            ConfigurableDefaultGradientView(settings: settings)
        }
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .strokeBorder(.primary.opacity(0.12), lineWidth: 1)
        }
    }
}

private enum Metrics {
    /// Stage blur is sized for a full screen. The settings card is much smaller,
    /// so the same radius would hide the photo.
    static let previewBlurScale: CGFloat = 0.22
}
