//
//  Macros.swift
//  SharedMacros
//

import Foundation

/// A `URL` from a literal, checked while the code compiles.
///
/// A malformed address is a compile error rather than a `nil` to unwrap or a trap at launch:
///
/// ```swift
/// let appStore = #URL("https://apps.apple.com/app/id1575138731")
/// ```
///
/// - Important: The argument must be a plain string literal. Interpolation cannot be checked at
///   compile time, and the macro rejects it.
@freestanding(expression)
public macro URL(_ string: String) -> URL = #externalMacro(
    module: "SharedMacrosPlugin",
    type: "URLMacro"
)
