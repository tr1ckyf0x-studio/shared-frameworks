//
//  URLMacro.swift
//  SharedMacrosPlugin
//

import Foundation
import SwiftSyntax
import SwiftSyntaxMacros

/// Expands `#URL("…")` into a force-unwrapped `URL(string:)`, having parsed the literal first.
///
/// The force unwrap is safe precisely because this macro refuses to expand otherwise: by the time it
/// writes one, `URL(string:)` has already been handed the same characters and returned a value.
public struct URLMacro: ExpressionMacro {
    public static func expansion(
        of node: some FreestandingMacroExpansionSyntax,
        in context: some MacroExpansionContext
    ) throws -> ExprSyntax {
        guard let argument = node.arguments.first?.expression,
              let literal = argument.as(StringLiteralExprSyntax.self),
              literal.segments.count == 1,
              case .stringSegment(let segment) = literal.segments.first
        else {
            throw URLMacroError.notALiteral
        }

        let text = segment.content.text

        guard let url = Foundation.URL(string: text), url.scheme != nil else {
            throw URLMacroError.malformed(text)
        }

        return "URL(string: \(literal))!"
    }
}

/// What `#URL` refuses to expand, as the message the compiler shows.
enum URLMacroError: Error, CustomStringConvertible {
    case notALiteral
    case malformed(String)

    var description: String {
        switch self {
        case .notALiteral:
            "#URL requires a plain string literal, so that the address can be checked here and now"

        case .malformed(let text):
            "\"\(text)\" is not a valid URL with a scheme"
        }
    }
}
