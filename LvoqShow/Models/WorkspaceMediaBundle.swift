//
//  WorkspaceMediaBundle.swift
//  LvoqShow
//

import Foundation

struct WorkspaceMediaBundle: Equatable, Sendable {
    let resolved: [MediaAsset]
    let unresolvedLabels: [String]
  var referencedLabels: [String] = []

    var isEmpty: Bool {
        resolved.isEmpty
    }

    var totalCount: Int {
        resolved.count
    }
}