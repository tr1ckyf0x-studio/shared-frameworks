//
//  TreeNode.swift
//  SharedProtocolsAndModels
//
//  Created by Vladislav Lisianskii on 13. 5. 2025..
//  Copyright © 2025 Fox Studio. All rights reserved.
//

/// A generic, reference-type tree node. `Value` carries the payload; `children` are the
/// sub-nodes; `parent` is a weak back-reference to the containing node, wired automatically
/// by `init`.
public final class TreeNode<Value: Sendable>: @unchecked Sendable {
    public var value: Value
    public var children: [TreeNode<Value>]
    public weak var parent: TreeNode<Value>?

    public init(value: Value, children: [TreeNode<Value>] = []) {
        self.value = value
        self.children = children
        children.forEach { $0.parent = self }
    }

    public var isLeaf: Bool {
        children.isEmpty
    }
}

extension TreeNode: TreeRepresentable {}

extension TreeNode: Weighted where Value: Weighted {
    public var weight: Int { value.weight }
}

extension TreeNode: Identifiable where Value: Identifiable {
    /// Identity follows the payload's identity (stable across rebuilds), not the instance.
    public var id: Value.ID { value.id }
}
