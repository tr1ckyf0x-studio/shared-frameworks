## [3.0.0] - 23-12-2026

- **Breaking:** `UIApplication` no longer conforms to `OpensURL`; use the new `SystemURLOpener` struct, which the package ships for exactly this. The conformance on `UIApplication` could not be saved: `InferIsolatedConformances` infers a conformance's isolation from the *type*, and `UIApplication` is `@MainActor`, so that conformance was isolated whatever the protocol said — and an `any OpensURL` built from an isolated conformance cannot be handed to nonisolated code, a dependency container for instance.
- **Breaking:** `OpensURL.open(url:)` is now `@MainActor`. Every implementation of it ends at `UIApplication.open` anyway.
- **Breaking:** `NSManagedObjectContext.SaveCompletionHandler` is `@Sendable`. The handler is called from the task that performs the save, which is not the caller's isolation.
- **Fixed:** `saveRecursively()` no longer hangs when a parent context's save throws. It bridged a continuation into a detached `Task` that resumed only on success, so the caller awaited forever; the recursion now simply awaits the parent.
- Added `SharedMacros` with `#URL("…")`, which parses the literal at compile time and rejects a malformed address, one without a scheme, or anything that is not a plain string literal.
- `PersistenceCore` builds in the Swift 6 language mode; its `.swiftLanguageMode(.v5)` escape hatch is gone.
- Documented `RequestsReview` as superseded: `SKStoreReviewController.requestReview()` has been replaced twice over, and Apple says not to call any of them in response to a tap.
- Moved `Tests/SharedExtensions` to `Tests/SharedExtensionsTests`, which is where SwiftPM looks for the target's sources.
- Translated the last Russian doc comments to English.

## [2.0.0] - 16-07-2026

- **Breaking:** raised `swift-tools-version` to 6.3; `SharedExtensions` and `SharedProtocolsAndModels` now build in Swift 6 language mode (strict concurrency). Requires Swift 6.3+.
- **Breaking:** `Sequence.concurrentForEach` / `concurrentMap` / `concurrentCompactMap` now require `Element: Sendable`, a `@Sendable` transform, and a `Sendable` result — call sites over non-`Sendable` types no longer compile.
- Added `TreeRepresentable`, `Weighted`, and a generic reference-type `TreeNode<Value>` (wires `parent` back-references in `init`) to `SharedProtocolsAndModels`.
- Added `ClosedRange.subrange(fractions:)` and `Sequence.sum(_:)` to `SharedExtensions`.
- Pinned `PersistenceCore` to Swift 5 language mode (its Core Data concurrency isn't migrated; unused by FoxDesignKit / greedy-cleaner).

## [1.2.0] - 18-04-2026

- Added `Coordinator` protocol `CoordinatesNavigationSplitView` for
  driving `NavigationSplitView` sidebar selection from a coordinator.

## [1.1.1] - 19-02-2026

- Added public to Coordinator protocols

## [1.1.0] - 19-02-2026

- Added `Coordinator` module: `CoordinatesNavigationStack` and `CoordinatesSheet` protocols
- Added CLAUDE.md for all modules
- Rewrote README.md in English

## [1.0.0] - 10-06-2025

- Updated lib. Breaking changes

## [0.2.0] - 06-03-2024

- Changed dependencies requirement

## [0.1.0] - 03-02-2024

- Initial release
