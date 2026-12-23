//
//  Sequence+Concurrency.swift
//  SharedExtensions
//
//  Created by Vladislav Lisianskii on 22.05.2023.
//

import Foundation

extension Sequence {
    /// Awaits `transform` for each element, in order.
    public func asyncMap<T>(
        _ transform: (Element) async throws -> T
    ) async rethrows -> [T] {
        var values = [T]()

        for element in self {
            try await values.append(transform(element))
        }

        return values
    }

    /// Awaits `transform` for each element, in order.
    public func asyncCompactMap<T>(
        _ transform: (Element) async throws -> T?
    ) async rethrows -> [T] {
        var values = [T]()

        for element in self {
            guard let value = try await transform(element) else { continue }
            values.append(value)
        }

        return values
    }

    /// Awaits `transform` for each element, in order.
    public func asyncForEach(
        _ operation: (Element) async throws -> Void
    ) async rethrows {
        for element in self {
            try await operation(element)
        }
    }

    /// Runs the operation over every element at once, in a task group.
    public func concurrentForEach(
        _ operation: @escaping @Sendable (Element) async -> Void
    ) async where Element: Sendable {
        // A task group automatically waits for all of its
        // sub-tasks to complete, while also performing those
        // tasks in parallel:
        await withTaskGroup(of: Void.self) { group in
            for element in self {
                group.addTask {
                    await operation(element)
                }
            }
        }
    }

    /// Transforms every element at once, in a task group.
    public func concurrentMap<T: Sendable>(
        _ transform: @escaping @Sendable (Element) async throws -> T
    ) async rethrows -> [T] where Element: Sendable {
        let tasks = map { element in
            Task {
                try await transform(element)
            }
        }

        return try await tasks.asyncMap { task in
            try await task.value
        }
    }

    /// Transforms every element at once, in a task group.
    public func concurrentCompactMap<T: Sendable>(
        _ transform: @escaping @Sendable (Element) async throws -> T?
    ) async rethrows -> [T] where Element: Sendable {
        let tasks = map { element in
            Task {
                try await transform(element)
            }
        }

        return try await tasks.asyncCompactMap { task in
            try await task.value
        }
    }
}
