//
//  URLOpener.swift
//  SharedProtocolsAndModels
//
//  Created by Dmitry on 05.08.2021.
//  Copyright © 2021 Vladislav Lisianskii. All rights reserved.
//

#if canImport(UIKit)
import UIKit

public protocol OpensURL {
    /// Opens provided URL.
    ///
    /// Main-actor isolated because every implementation of it is: opening a URL ends at
    /// `UIApplication.open`. Without the annotation the requirement is nonisolated while
    /// `UIApplication`'s conformance is not, and a consumer compiled with
    /// `InferIsolatedConformances` cannot use that conformance from a nonisolated context.
    @MainActor
    func open(url: URL)
}

/// Opens a URL through `UIApplication`.
///
/// A type of its own rather than a conformance on `UIApplication`: that class is `@MainActor`, so
/// under `InferIsolatedConformances` its conformance is inferred isolated too, and an
/// `any OpensURL` built from an isolated conformance cannot be handed to nonisolated code — a
/// dependency container, for instance. This struct is not isolated, so its conformance is not
/// either, while the work still happens on the main actor.
@available(iOSApplicationExtension, unavailable)
public struct SystemURLOpener: OpensURL {
    public init() {}

    @MainActor
    public func open(url: URL) {
        UIApplication.shared.open(url)
    }
}
#endif
