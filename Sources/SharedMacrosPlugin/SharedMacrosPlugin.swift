//
//  SharedMacrosPlugin.swift
//  SharedMacrosPlugin
//

import SwiftCompilerPlugin
import SwiftSyntaxMacros

@main
struct SharedMacrosPlugin: CompilerPlugin {
    let providingMacros: [any Macro.Type] = [URLMacro.self]
}
