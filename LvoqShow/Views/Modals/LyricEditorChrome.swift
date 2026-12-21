//
//  LyricEditorChrome.swift
//  Lyriora
//

import SwiftUI

enum LyricEditorChrome {
    /// One row, aligned with the window traffic lights.
    static let macHeaderHeight: CGFloat = 38
    static let macTrafficLightGutter: CGFloat = 74
    static let navCornerRadius: CGFloat = 10
    static let sidebarInset: CGFloat = 16

    static func navSelectionFill(isSelected: Bool) -> Color {
        isSelected ? Color.primary.opacity(0.10) : .clear
    }

    static func navSelectionStroke(isSelected: Bool) -> Color {
        isSelected ? Color.primary.opacity(0.14) : .clear
    }
}

struct LyricEditorNavRow: View {
    let title: String
    let systemImage: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Image(systemName: systemImage)
                    .font(.body.weight(.semibold))
                    .frame(width: 22, alignment: .center)

                Text(title)
                    .font(.body.weight(isSelected ? .semibold : .regular))

                Spacer(minLength: 0)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background {
                RoundedRectangle(cornerRadius: LyricEditorChrome.navCornerRadius, style: .continuous)
                    .fill(LyricEditorChrome.navSelectionFill(isSelected: isSelected))
            }
            .overlay {
                RoundedRectangle(cornerRadius: LyricEditorChrome.navCornerRadius, style: .continuous)
                    .strokeBorder(LyricEditorChrome.navSelectionStroke(isSelected: isSelected), lineWidth: 1)
            }
            .contentShape(RoundedRectangle(cornerRadius: LyricEditorChrome.navCornerRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .foregroundStyle(isSelected ? Color.primary : Color.secondary)
    }
}

struct LyricEditorActionButton: View {
    @Environment(\.colorScheme) private var colorScheme

    let title: String
    let systemImage: String
    var isEnabled: Bool = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Label(title, systemImage: systemImage)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(isEnabled ? Color.primary : Color.secondary)
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .disabled(!isEnabled)
        .opacity(isEnabled ? 1 : 0.45)
        .glassEffect(isEnabled ? .regular.interactive() : .regular, in: .capsule)
        .glassControlBorder(Capsule())
        .shadow(
            color: GlassControlChrome.shadowColor(for: colorScheme),
            radius: 2,
            y: 1
        )
        .fixedSize()
    }
}

struct LyricEditorHeaderButton: View {
    @Environment(\.colorScheme) private var colorScheme

    let title: String
    var isEmphasized: Bool = false
    var isEnabled: Bool = true
    var helpText: String? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline.weight(isEmphasized ? .semibold : .medium))
                .foregroundStyle(.primary)
                .padding(.horizontal, isEmphasized ? 14 : 12)
                .padding(.vertical, 3)
                .background {
                    Capsule()
                        .fill(.clear)
                        .glassEffect(.regular, in: .capsule)
                        .glassControlBorder(Capsule())
                }
                .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .disabled(!isEnabled)
        .opacity(isEnabled ? 1 : 0.45)
        .lyricEditorHelp(helpText)
        .shadow(
            color: GlassControlChrome.shadowColor(for: colorScheme).opacity(isEmphasized ? 0.7 : 0.35),
            radius: 1,
            y: 0.5
        )
    }
}

struct LyricEditorHeaderBar: View {
    let title: String
    let canSave: Bool
    let saveHint: String?
    let onCancel: () -> Void
    let onSave: () -> Void

    var body: some View {
        ZStack {
            Text(title)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.primary)
                .lineLimit(1)
                .padding(.horizontal, 148)

            HStack(spacing: 0) {
                Color.clear
                    .frame(width: LyricEditorChrome.macTrafficLightGutter)
                    .accessibilityHidden(true)

                LyricEditorHeaderButton(title: L10n.Common.cancel, action: onCancel)

                Spacer(minLength: 8)

                LyricEditorHeaderButton(
                    title: L10n.Common.save,
                    isEmphasized: true,
                    isEnabled: canSave,
                    helpText: canSave ? nil : saveHint,
                    action: onSave
                )
            }
            .padding(.trailing, 12)
        }
        .frame(height: LyricEditorChrome.macHeaderHeight)
        .frame(maxWidth: .infinity)
    }
}

struct MacLyricEditorHeaderChrome: View {
    let title: String
    let canSave: Bool
    let saveHint: String?
    let onCancel: () -> Void
    let onSave: () -> Void

    var body: some View {
        #if os(macOS)
        VStack(spacing: 0) {
            LyricEditorHeaderBar(
                title: title,
                canSave: canSave,
                saveHint: saveHint,
                onCancel: onCancel,
                onSave: onSave
            )

            Divider()
        }
        .frame(maxWidth: .infinity)
        .background(Color(nsColor: .windowBackgroundColor))
        .zIndex(1)
        #else
        EmptyView()
        #endif
    }
}

private extension View {
    @ViewBuilder
    func lyricEditorHelp(_ text: String?) -> some View {
        if let text, !text.isEmpty {
            help(text)
        } else {
            self
        }
    }
}
