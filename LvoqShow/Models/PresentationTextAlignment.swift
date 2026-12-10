//
//  PresentationTextAlignment.swift
//  LvoqShow
//

import Foundation
import SwiftUI

enum PresentationTextHorizontalAlignment: String, Codable, CaseIterable, Identifiable, Sendable {
    case leading
    case center
    case trailing

    var id: String { rawValue }

    var label: String {
        switch self {
        case .leading: L10n.TextStyle.alignLeft
        case .center: L10n.TextStyle.alignCenter
        case .trailing: L10n.TextStyle.alignRight
        }
    }

    var swiftUI: HorizontalAlignment {
        switch self {
        case .leading: .leading
        case .center: .center
        case .trailing: .trailing
        }
    }

    var textAlignment: TextAlignment {
        switch self {
        case .leading: .leading
        case .center: .center
        case .trailing: .trailing
        }
    }
}

enum PresentationTextVerticalAlignment: String, Codable, CaseIterable, Identifiable, Sendable {
    case top
    case center
    case bottom

    var id: String { rawValue }

    var label: String {
        switch self {
        case .top: L10n.TextStyle.alignTop
        case .center: L10n.TextStyle.alignMiddle
        case .bottom: L10n.TextStyle.alignBottom
        }
    }

    var swiftUI: VerticalAlignment {
        switch self {
        case .top: .top
        case .center: .center
        case .bottom: .bottom
        }
    }
}

extension Alignment {
    static func presentation(
        horizontal: PresentationTextHorizontalAlignment,
        vertical: PresentationTextVerticalAlignment
    ) -> Alignment {
        Alignment(horizontal: horizontal.swiftUI, vertical: vertical.swiftUI)
    }
}

#if canImport(AppKit)
import AppKit

extension PresentationTextHorizontalAlignment {
    static func from(nsAlignment: NSTextAlignment) -> PresentationTextHorizontalAlignment {
        switch nsAlignment {
        case .left, .natural: .leading
        case .center: .center
        case .right, .justified: .trailing
        @unknown default: .center
        }
    }
}
#endif