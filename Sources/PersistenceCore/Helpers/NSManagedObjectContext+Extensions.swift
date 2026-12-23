//
//  NSManagedObjectContext + Extensions.swift
//  PersistenceCore
//
//  Created by Dmitry on 25.07.2020.
//  Copyright © 2020 Vladislav Lisianskii. All rights reserved.
//

import CoreData

public extension NSManagedObjectContext {
    func insertObject<T: NSManagedObject>() -> T where T: Managed {
        guard let object = NSEntityDescription.insertNewObject(
            forEntityName: T.entityName,
            into: self
        ) as? T else { fatalError("\(self) : Wrong object type") }
        return object
    }

    func createChildContext(kind: ContextKind) -> NSManagedObjectContext {
        let childContext = NSManagedObjectContext(concurrencyType: kind.currencyType)
        childContext.parent = self
        return childContext
    }

    enum ContextKind {
        case main
        case concurrent

        fileprivate var currencyType: NSManagedObjectContextConcurrencyType {
            return switch self {
            case .main: .mainQueueConcurrencyType
            case .concurrent: .privateQueueConcurrencyType
            }
        }
    }
}

public extension NSManagedObjectContext {
    typealias SaveCompletionHandler = @Sendable (Error?) -> Void

    /// Saves this context and every parent above it, calling back on the main queue.
    ///
    /// The handler is `@Sendable` because it is called from the task that performs the save, which
    /// is not the caller's isolation.
    func saveRecursively(completionHandler: SaveCompletionHandler? = nil) {
        Task {
            // One hand-off, not one per branch: a `sending` value may cross an isolation boundary
            // once, and calling the handler in both `do` and `catch` counts as two.
            let failure: Error?
            do {
                try await saveRecursively()
                failure = nil
            } catch {
                failure = error
            }

            await MainActor.run { completionHandler?(failure) }
        }
    }

    /// Saves this context and every parent above it.
    ///
    /// Each context is saved on its own queue through `perform`, and the recursion simply awaits the
    /// parent — an earlier version bridged a continuation into a detached `Task`, which left the
    /// caller awaiting forever whenever a parent's save threw.
    func saveRecursively() async throws {
        try await perform { [self] in
            guard hasChanges else { return }
            try save()
        }

        try await parent?.saveRecursively()
    }
}
