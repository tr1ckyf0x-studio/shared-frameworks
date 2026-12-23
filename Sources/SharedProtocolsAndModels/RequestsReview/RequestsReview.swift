//
//  RequestsReview.swift
//  SharedProtocolsAndModels
//
//  Created by Dmitry on 04.08.2021.
//  Copyright © 2021 Vladislav Lisianskii. All rights reserved.
//

import StoreKit

/// Asks the system to show the App Store review prompt.
///
/// - Warning: Both halves of this are behind the times, and it stays only until its last caller
///   goes. `SKStoreReviewController.requestReview()` has been superseded twice — by
///   `requestReview(in: UIWindowScene)` and then by SwiftUI's `RequestReviewAction` — and Apple
///   documents that none of them should be called in response to a tap, since the system shows the
///   prompt at most three times a year and may show nothing at all. A button that offers to rate the
///   app should open `https://apps.apple.com/app/id…?action=write-review` instead.
public protocol RequestsReview {
    /// Requests application review
    static func requestReview()
}

extension SKStoreReviewController: RequestsReview { }
