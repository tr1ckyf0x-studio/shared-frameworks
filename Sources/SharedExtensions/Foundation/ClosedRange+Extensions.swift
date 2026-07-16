//
//  ClosedRange+Extensions.swift
//  SharedExtensions
//
//  Created by Vladislav Lisianskii on 6. 7. 2026..
//

public extension ClosedRange where Bound: FloatingPoint {
    /// The sub-range at the given `fractions` (0…1) of this range.
    ///
    ///     (0.0...10.0).subrange(fractions: 0.2...0.5)   // 2.0...5.0
    func subrange(fractions: ClosedRange<Bound>) -> ClosedRange<Bound> {
        let span = upperBound - lowerBound
        return (lowerBound + span * fractions.lowerBound)...(lowerBound + span * fractions.upperBound)
    }
}
