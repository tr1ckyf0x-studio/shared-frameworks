//
//  Sequence+Extensions.swift
//  shared-frameworks
//
//  Created by Vladislav Lisianskii on 7. 7. 2026..
//

extension Sequence {
    public func sum<T: AdditiveArithmetic>(_ keyPath: KeyPath<Element, T>) -> T {
        reduce(T.zero) { $0 + $1[keyPath: keyPath] }
    }
}
