//
//  LibrarySearchField.swift
//  Lyriora
//

import SwiftUI

enum LibraryPanelMetrics {
    static func actionDiameter(compact: Bool) -> CGFloat {
        compact ? 32 : 36
    }

    static func actionSymbolSize(compact: Bool) -> CGFloat {
        compact ? 13 : 15
    }
}

struct LibraryMorphSearchHeader<Leading: View, Trailing: View>: View {
    let title: String
    let systemImage: String
    @Binding var searchText: String
    let placeholder: String
    var horizontalPadding: CGFloat?
    var iconOnlyTitle: Bool = false
    var titleIconPointSize: CGFloat? = nil
    @ViewBuilder var leading: () -> Leading
    @ViewBuilder var trailing: () -> Trailing

    @Environment(\.workspaceCompactLayout) private var workspaceCompactLayout
    @Environment(\.colorScheme) private var colorScheme
    @FocusState private var isFocused: Bool
    @State private var isExpanded = false

    private var isSearchActive: Bool {
        isExpanded || !LibrarySearch.normalize(searchText).isEmpty
    }

    private var controlSize: CGFloat {
        LibraryPanelMetrics.actionDiameter(compact: workspaceCompactLayout)
    }

    private var resolvedHorizontalPadding: CGFloat {
        horizontalPadding ?? (workspaceCompactLayout ? 10 : 12)
    }

    var body: some View {
        HStack(spacing: isSearchActive ? 0 : Layout.contentSpacing) {
            if !isSearchActive {
                leading()
                    .fixedSize(horizontal: true, vertical: false)
            }

            titleLabel
                .layoutPriority(0)
                .opacity(isSearchActive ? 0 : 1)
                .frame(minWidth: 0, maxWidth: isSearchActive ? 0 : .infinity, alignment: .leading)
                .clipped()
                .allowsHitTesting(!isSearchActive)

            if !isSearchActive {
                Spacer(minLength: 4)
            }

            trailing()
                .fixedSize(horizontal: true, vertical: false)
                .layoutPriority(1)
                .opacity(isSearchActive ? 0 : 1)
                .scaleEffect(isSearchActive ? 0.85 : 1, anchor: .trailing)
                .frame(width: isSearchActive ? 0 : nil)
                .clipped()
                .allowsHitTesting(!isSearchActive)

            searchSlot
                .layoutPriority(isSearchActive ? 2 : 1)
                .fixedSize(horizontal: !isSearchActive, vertical: false)
                .frame(maxWidth: isSearchActive ? .infinity : nil, alignment: .trailing)
        }
        .padding(.horizontal, resolvedHorizontalPadding)
        .animation(GlassMorphAnimation.standard, value: isSearchActive)
        .onChange(of: searchText) { _, newValue in
            if !LibrarySearch.normalize(newValue).isEmpty {
                isExpanded = true
            }
        }
    }

    private var localizedTitle: String {
        AppLocalization.text(String.LocalizationValue(stringLiteral: title))
    }

    private var localizedPlaceholder: String {
        AppLocalization.text(String.LocalizationValue(stringLiteral: placeholder))
    }

    private var resolvedTitleIconSize: CGFloat {
        if let titleIconPointSize {
            return titleIconPointSize
        }
        return workspaceCompactLayout ? 17 : 20
    }

    @ViewBuilder
    private var titleLabel: some View {
        if iconOnlyTitle {
            Image(systemName: systemImage)
                .font(.system(size: resolvedTitleIconSize, weight: .semibold))
                .foregroundStyle(.primary)
                .frame(width: resolvedTitleIconSize + 6, height: resolvedTitleIconSize + 6)
                .accessibilityLabel(localizedTitle)
        } else {
            ViewThatFits(in: .horizontal) {
                Label(localizedTitle, systemImage: systemImage)
                    .font(workspaceCompactLayout ? .subheadline.weight(.semibold) : .headline)
                    .foregroundStyle(.primary)
                    .lineLimit(1)

                HStack(spacing: 6) {
                    Image(systemName: systemImage)
                    Text(localizedTitle)
                        .lineLimit(1)
                        .truncationMode(.tail)
                }
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.primary)

                Image(systemName: systemImage)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)
                    .accessibilityLabel(localizedTitle)
            }
        }
    }

    private var searchSlot: some View {
        Group {
            if isSearchActive {
                expandedSearchField
            } else {
                collapsedSearchButton
            }
        }
    }

    private var collapsedSearchButton: some View {
        Button {
            withAnimation(GlassMorphAnimation.standard) {
                isExpanded = true
            }
            isFocused = true
        } label: {
            GlassCircleIcon(
                systemName: "magnifyingglass",
                diameter: controlSize,
                symbolSize: LibraryPanelMetrics.actionSymbolSize(compact: workspaceCompactLayout)
            )
        }
        .buttonStyle(.plain)
        .accessibilityLabel(AppLocalization.format("Search %@", localizedTitle.lowercased()))
    }

    private var expandedSearchField: some View {
        HStack(spacing: Layout.fieldSpacing) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: workspaceCompactLayout ? 13 : 14, weight: .bold))
                .foregroundStyle(GlassControlChrome.iconForeground(for: colorScheme))
                .frame(width: controlSize, height: controlSize)

            TextField(localizedPlaceholder, text: $searchText)
                .font(workspaceCompactLayout ? .caption : .subheadline)
                .textFieldStyle(.plain)
                .focused($isFocused)
                .autocorrectionDisabled()
                .submitLabel(.search)
                #if os(iOS)
                .background(Color.clear)
                #endif

            if !searchText.isEmpty {
                Button(action: collapseSearch) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: workspaceCompactLayout ? 14 : 16))
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Clear search")
            } else {
                Button(action: collapseSearch) {
                    Image(systemName: "xmark")
                        .font(.system(size: workspaceCompactLayout ? 12 : 13, weight: .semibold))
                        .foregroundStyle(.secondary)
                        .frame(width: controlSize, height: controlSize)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Close search")
            }
        }
        .padding(.leading, 4)
        .padding(.trailing, workspaceCompactLayout ? 6 : 8)
        .padding(.vertical, Layout.fieldVerticalPadding)
        .frame(maxWidth: .infinity)
        .glassEffect(.regular.interactive(), in: .capsule)
        .shadow(
            color: GlassControlChrome.shadowColor(for: colorScheme),
            radius: 2,
            y: 1
        )
        .glassControlBorder(Capsule())
    }

    private func collapseSearch() {
        withAnimation(GlassMorphAnimation.standard) {
            searchText = ""
            isExpanded = false
            isFocused = false
        }
    }
}

private enum Layout {
    static let contentSpacing: CGFloat = 8
    static let fieldSpacing: CGFloat = 6
    static let fieldVerticalPadding: CGFloat = 4
}

extension LibraryMorphSearchHeader where Leading == EmptyView {
    init(
        title: String,
        systemImage: String,
        searchText: Binding<String>,
        placeholder: String,
        horizontalPadding: CGFloat? = nil,
        iconOnlyTitle: Bool = false,
        titleIconPointSize: CGFloat? = nil,
        @ViewBuilder trailing: @escaping () -> Trailing
    ) {
        self.title = title
        self.systemImage = systemImage
        _searchText = searchText
        self.placeholder = placeholder
        self.horizontalPadding = horizontalPadding
        self.iconOnlyTitle = iconOnlyTitle
        self.titleIconPointSize = titleIconPointSize
        leading = { EmptyView() }
        self.trailing = trailing
    }
}


struct LibrarySearchEmptyState: View {
    let query: String

    @Environment(\.workspaceCompactLayout) private var workspaceCompactLayout

    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: "magnifyingglass")
                .font(.title3)
                .foregroundStyle(.tertiary)

            Text("No results for \"\(query)\"")
                .font(workspaceCompactLayout ? .caption : .subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, workspaceCompactLayout ? 16 : 24)
    }
}
