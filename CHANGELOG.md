## [2.0.0] - Next release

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
