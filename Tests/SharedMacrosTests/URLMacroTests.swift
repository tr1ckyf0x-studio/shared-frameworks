//
//  URLMacroTests.swift
//  SharedMacrosTests
//

import SharedMacrosPlugin
import SwiftSyntaxMacrosTestSupport
import XCTest

/// XCTest rather than Swift Testing, against this package's usual convention: `assertMacroExpansion`
/// from `SwiftSyntaxMacrosTestSupport` reports through `XCTFail`, so a failure inside a `@Test`
/// would be attributed to no test at all.
final class URLMacroTests: XCTestCase {
    private let macros = ["URL": URLMacro.self]

    func testExpandsAValidAddress() {
        assertMacroExpansion(
            """
            let url = #URL("https://example.com/path")
            """,
            expandedSource: """
            let url = URL(string: "https://example.com/path")!
            """,
            macros: macros
        )
    }

    func testRejectsAnAddressWithoutAScheme() {
        assertMacroExpansion(
            """
            let url = #URL("example.com")
            """,
            expandedSource: """
            let url = #URL("example.com")
            """,
            diagnostics: [
                DiagnosticSpec(
                    message: "\"example.com\" is not a valid URL with a scheme",
                    line: 1,
                    column: 11
                )
            ],
            macros: macros
        )
    }

    func testRejectsInterpolation() {
        assertMacroExpansion(
            #"""
            let url = #URL("https://example.com/\(path)")
            """#,
            expandedSource: #"""
            let url = #URL("https://example.com/\(path)")
            """#,
            diagnostics: [
                DiagnosticSpec(
                    message: "#URL requires a plain string literal, so that the address can be checked here and now",
                    line: 1,
                    column: 11
                )
            ],
            macros: macros
        )
    }
}
