// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "shared-frameworks",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [
        .library(name: "Coordinator", targets: ["Coordinator"]),
        .library(name: "PersistenceCore", targets: ["PersistenceCore"]),
        .library(name: "SharedExtensions", targets: ["SharedExtensions"]),
        .library(name: "SharedProtocolsAndModels", targets: ["SharedProtocolsAndModels"]),
    ],
    targets: [

        // MARK: - Coordinator

        .target(
            name: "Coordinator",
            exclude: ["CLAUDE.md"]
        ),

        // MARK: - PersistenceCore

        // NOTE: Pinned to Swift 5 language mode. This Core Data glue is consumed by neither
        // FoxDesignKit nor greedy-cleaner; migrating its NSManagedObjectContext concurrency
        // to Swift 6 strict checking is a separate effort. The package targets swift-tools 6.3.
        .target(
            name: "PersistenceCore",
            exclude: ["CLAUDE.md"],
            swiftSettings: [.swiftLanguageMode(.v5)]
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
    ]
)
