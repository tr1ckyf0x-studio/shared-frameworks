//
//  TreeRepresentable.swift
//  SharedProtocolsAndModels
//
//  Created by Vladislav Lisianskii on 23. 8. 2025..
//  Copyright © 2025 Fox Studio. All rights reserved.
//

/// A reference type that forms a tree: it exposes its `children` and (optionally) its
/// `parent`. Provides a default bounded depth walk.
public protocol TreeRepresentable: AnyObject {
    var children: [Self] { get }
    var parent: Self? { get }
}

public extension TreeRepresentable {
    /// Depth of the subtree rooted at `self`, capped by `limit` (a leaf is depth 1).
    func maxDepth(limit: Int) -> Int {
        guard limit > 0 else { return 0 }
        if children.isEmpty { return 1 }
        let childDepths = children.map { $0.maxDepth(limit: limit - 1) }
        return 1 + (childDepths.max() ?? 0)
    }
}
