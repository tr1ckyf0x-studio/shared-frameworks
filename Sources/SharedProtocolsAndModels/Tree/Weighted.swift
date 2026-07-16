//
//  Weighted.swift
//  SharedProtocolsAndModels
//
//  Created by Vladislav Lisianskii on 23. 8. 2025..
//  Copyright © 2025 Fox Studio. All rights reserved.
//

/// A value that carries a numeric weight, used to size tree nodes proportionally
/// (e.g. a file's byte size when laying out a disk-usage sunburst).
public protocol Weighted {
    var weight: Int { get }
}
