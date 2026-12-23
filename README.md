# Shared Frameworks

A Swift Package containing reusable libraries shared across Fox Studio projects.

## Modules

| Module | Description |
|--------|-------------|
| **Coordinator** | Protocol-based coordinator pattern for SwiftUI navigation stacks and sheet presentation |
| **PersistenceCore** | Core Data abstraction layer — persistent container setup, managed object utilities, recursive context saving |
| **SharedExtensions** | Extensions for standard Swift/Apple types: `Array`, `String`, `Date`, `CGSize`, and async `Sequence` operations |
| **SharedProtocolsAndModels** | Common protocols for validation, value mapping, singletons, MVVM configuration, and StoreKit/URL handling |
| **SharedMacros** | Macros that check a literal at compile time. `#URL("…")` so far |

## Requirements

- **Swift** 6.3+ (the package builds in the Swift 6 language mode)
- **iOS** 16+
- **macOS** 13+

The only external dependency is [swift-syntax](https://github.com/swiftlang/swift-syntax), and only
`SharedMacros` reaches it: a target that does not depend on that product never builds it.

## Installation

Add the package via Swift Package Manager in Xcode or `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/tr1ckyf0x-studio/shared-frameworks.git", from: "3.0.0")
],
targets: [
    .target(
        name: "YourTarget",
        dependencies: [
            .product(name: "Coordinator", package: "shared-frameworks"),
            .product(name: "PersistenceCore", package: "shared-frameworks"),
            .product(name: "SharedExtensions", package: "shared-frameworks"),
            .product(name: "SharedProtocolsAndModels", package: "shared-frameworks"),
            .product(name: "SharedMacros", package: "shared-frameworks"),
        ]
    )
]
```

Import only the modules you need — each library is independently linkable.

## Usage

### Coordinator

Implement `CoordinatesNavigationStack` to manage a SwiftUI `NavigationStack`:

```swift
import Coordinator
import SwiftUI

enum AppPage: Hashable { case detail(id: Int) }

@MainActor
final class AppCoordinator: ObservableObject, CoordinatesNavigationStack {
    @Published var path = NavigationPath()
    // push/pop/popToRoot are provided by default implementations
}
```

Implement `CoordinatesSheet` for modal presentation:

```swift
@MainActor
final class AppCoordinator: ObservableObject, CoordinatesSheet {
    enum AppSheet { case settings }
    @Published var sheet: AppSheet?
    // presentSheet/dismissSheet are provided by default implementations
}
```

Implement `CoordinatesNavigationSplitView` for a macOS `NavigationSplitView` sidebar:

```swift
@MainActor
final class AppCoordinator: ObservableObject, CoordinatesNavigationSplitView {
    enum SidebarItem: Hashable { case inbox, settings }
    @Published var selectedSidebarItem: SidebarItem?
    // selectSidebarItem(_:) is provided by a default implementation
}
```

The three protocols compose — a single coordinator can drive a sidebar, a navigation stack inside the content pane, and sheet presentation at the same time.

### PersistenceCore

```swift
import PersistenceCore

let service = CoreDataService(
    storeType: .sqlite(storeURL),
    persistentContainerName: "MyModel",
    managedObjectModelURL: Bundle.main.url(forResource: "MyModel", withExtension: "momd")!
)

// Saves this context and every parent above it.
try await context.saveRecursively()
```

### SharedExtensions

```swift
import SharedExtensions

// Safe array subscript
let element = array[safe: index]

// Async sequence mapping
let results = try await items.asyncMap { try await fetch($0) }

// Parallel mapping
let results = try await items.concurrentMap { process($0) }
```

### SharedProtocolsAndModels

```swift
import SharedProtocolsAndModels

// Validation
struct LoginForm: Validable {
    var isValid: Bool { !username.isEmpty && !password.isEmpty }
}

// Value mapping
struct UserMapper: MapsValue {
    typealias Input = UserDTO
    typealias Output = User
    func mapValue(from object: UserDTO?) -> User { ... }
}
```

### SharedMacros

```swift
import SharedMacros

enum Links {
    // A typo here is a compile error, not a crash at launch.
    static let appStore = #URL("https://apps.apple.com/app/id1575138731")
}
```

## License

Copyright © 2026 Fox Studio. All rights reserved.
