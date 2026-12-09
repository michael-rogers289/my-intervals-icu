//
//  GlobalErrorViewModel.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/9/26.
//

import Foundation

@Observable
@MainActor
final class GlobalErrorViewModel {

    struct ErrorQueueItem {
        let title: String
        let error: LocalizedError
    }

    private(set) var errorQueue: [ErrorQueueItem] = []

    func presentError(_ error: LocalizedError, title: String? = nil) {
        let title = title ?? "Error"
        errorQueue.append(.init(title: title, error: error))
    }

    func clearAllErrors() {
        errorQueue.removeAll()
    }

    func dismissError(at index: Int) {
        errorQueue.remove(at: index)
    }
}
