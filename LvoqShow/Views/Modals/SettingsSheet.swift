//
//  SettingsSheet.swift
//  Lyriora
//

import SwiftUI

struct SettingsSheet: View {
    @Bindable var viewModel: AppViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var isResetConfirmationPresented = false
    @State private var isDeleteAllLyricsConfirmationPresented = false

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
        .frame(width: 540)
        .frame(minHeight: 640)
        .presentationSizing(.fitted)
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

            VStack(alignment: .leading, spacing: 8) {
                Text(AppLocalization.format("Blur: %lld pt", Int(viewModel.settings.defaultBackground.blurRadius)))
                Slider(
                    value: $viewModel.settings.defaultBackground.blurRadius,
                    in: 24...80,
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
            Text(AppLocalization.text("Follows light and dark mode. Used when no image is selected across the app, preview, slides, and external display."))
        }
    }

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
