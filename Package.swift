// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import CompilerPluginSupport
import PackageDescription

let package = Package(
    name: "shared-frameworks",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [
        .library(name: "Coordinator", targets: ["Coordinator"]),
        .library(name: "PersistenceCore", targets: ["PersistenceCore"]),
        .library(name: "SharedExtensions", targets: ["SharedExtensions"]),
        .library(name: "SharedProtocolsAndModels", targets: ["SharedProtocolsAndModels"]),
        .library(name: "SharedMacros", targets: ["SharedMacros"]),
    ],
    dependencies: [
        // swiftlang's own, and only reached by the macro plugin: a target that does not depend on
        // `SharedMacros` never builds it.
        .package(url: "https://github.com/swiftlang/swift-syntax.git", "600.0.0" ..< "605.0.0"),
    ],
    targets: [

        // MARK: - Coordinator

        .target(
            name: "Coordinator",
            exclude: ["CLAUDE.md"]
        ),

        // MARK: - PersistenceCore

        .target(
            name: "PersistenceCore",
            exclude: ["CLAUDE.md"]
        ),

        // MARK: - SharedExtensions

        .target(
            name: "SharedExtensions",
            exclude: ["CLAUDE.md"]
        ),
        .testTarget(
            name: "SharedExtensionsTests",
            dependencies: ["SharedExtensions"]
        ),

        // MARK: - SharedProtocolsAndModels

        .target(
            name: "SharedProtocolsAndModels",
            exclude: ["CLAUDE.md"]
        ),

        // MARK: - SharedMacros

        .target(
            name: "SharedMacros",
            dependencies: ["SharedMacrosPlugin"],
            exclude: ["CLAUDE.md"]
        ),

        .macro(
            name: "SharedMacrosPlugin",
            dependencies: [
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
            ]
        ),

        // MARK: - Tests

        .testTarget(
            name: "SharedMacrosTests",
            dependencies: [
                "SharedMacrosPlugin",
                .product(name: "SwiftSyntaxMacrosTestSupport", package: "swift-syntax"),
            ]
        ),
    ]
)
