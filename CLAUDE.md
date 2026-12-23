# CLAUDE.md — shared-frameworks

## Repo Identity
Swift Package. Reusable libraries for Fox Studio projects. No app target — libraries only.

## Module Inventory

| Target | Product | Purpose |
|--------|---------|---------|
| `Coordinator` | `Coordinator` | SwiftUI coordinator protocols (nav stack + sheets) |
| `PersistenceCore` | `PersistenceCore` | Core Data stack abstraction |
| `SharedExtensions` | `SharedExtensions` | Swift/Apple type extensions |
| `SharedProtocolsAndModels` | `SharedProtocolsAndModels` | Cross-project protocols |
| `SharedMacros` | `SharedMacros` | Macro declarations — `#URL` so far |
| `SharedMacrosPlugin` | — | The `.macro` target the compiler loads; not a product |
| `SharedExtensionsTests` | — | Test target for SharedExtensions |
| `SharedMacrosTests` | — | Test target for the macro plugin |

## Platform Constraints
- iOS 16+ / macOS 13+ (set in Package.swift `platforms:`)
- Swift tools version: 6.3; every target builds in the Swift 6 language mode, with no escape hatch
- One external dependency, swiftlang's `swift-syntax`, reached only by `SharedMacrosPlugin`. Nothing
  else may be added: a target that does not depend on `SharedMacros` never builds it, which is what
  keeps the cost off the other consumers.

## Architecture Rules
- Protocol-oriented. Add protocols before concrete types.
- No concrete implementations that carry app-specific business logic.
- `@MainActor` required on any protocol that touches SwiftUI state.
- AnyObject constraint required on `@MainActor` protocols (class-bound).
- No `import UIKit` in macOS-compatible targets. Use `#if canImport(UIKit)` guards.

## Adding a New Module (Checklist)
1. Create `Sources/<ModuleName>/` directory with at least one `.swift` file.
2. Add `.library(name: "<ModuleName>", targets: ["<ModuleName>"])` to `products:` in `Package.swift`.
3. Add `.target(name: "<ModuleName>")` to `targets:` in `Package.swift`.
4. Create `Sources/<ModuleName>/CLAUDE.md` describing the module API.
5. Add an entry to `CHANGELOG.md` under a new version.
6. Document the module in `README.md`.

## Test Patterns
- Framework: **Swift Testing** (`import Testing`), NOT XCTest.
- Test files live in `Tests/<TargetName>/` — the folder is named after the *target*, so
  `SharedExtensionsTests`, not `SharedExtensions`. SwiftPM refuses to resolve the manifest otherwise.
- Test structs use `@Suite` / `@Test` macros.
- Run: `swift test` from package root.
- **The one exception is `SharedMacrosTests`, which uses XCTest.** `assertMacroExpansion` from
  `SwiftSyntaxMacrosTestSupport` reports through `XCTFail`, and a failure inside a `@Test` would be
  attributed to no test at all.

## Building for iOS
`swift build --sdk "$(xcrun --sdk iphoneos --show-sdk-path)" -Xswiftc -target -Xswiftc arm64-apple-ios16.0`
no longer works: SwiftPM tries to build the macro plugin for iOS too, and the plugin is a host tool.
Build the package through a consumer's Xcode project instead, which builds plugins for the host.

A consumer's own flags reach this package's targets. Awake sets
`SWIFT_APPROACHABLE_CONCURRENCY = YES` at project level, so these sources are compiled with
`-enable-upcoming-feature InferIsolatedConformances` whatever this manifest says — which is how the
`OpensURL` isolation error surfaced in the app while `swift build` here stayed green.

## Versioning
- Semantic versioning. Format in CHANGELOG: `## [X.Y.Z] - DD-MM-YYYY`.
- Breaking changes → major bump. New modules/features → minor bump. Fixes → patch.

## Key File Paths
- `Package.swift` — single source of truth for targets/products/platforms
- `Sources/Coordinator/` — SwiftUI navigation coordinator protocols
- `Sources/PersistenceCore/` — Core Data service + Managed protocol
- `Sources/SharedExtensions/` — Array, String, Date, CGSize, Sequence extensions
- `Sources/SharedProtocolsAndModels/` — Validable, MapsValue, ProvidesSharedInstance, etc.
- `Tests/SharedExtensions/` — String extension tests
