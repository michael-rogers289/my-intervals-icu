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

    struct ErrorQueueItem: Identifiable {
        enum DetailType {
            case error(LocalizedError)
            case errorDescription(String)
        }

        let id: Int
        let title: String
        let detailType: DetailType

        var description: String {
            switch detailType {
            case .error(let error):
                error.localizedDescription
            case .errorDescription(let description):
                description
            }
        }
    }

    private(set) var errorQueue: [ErrorQueueItem] = []

    func presentError(_ error: LocalizedError, title: String? = nil) {
        presentError(.error(error), title: title)
    }

    func presentError(_ description: String, title: String? = nil) {
        presentError(.errorDescription(description), title: title)
    }

    func presentError(_ error: ErrorQueueItem.DetailType, title: String? = nil) {
        let title = title ?? "Error"
        errorQueue.append(
            ErrorQueueItem(
                id: errorQueue.last?.id.advanced(by: 1) ?? 1,
                title: title,
                detailType: error
            )
        )
    }

    func clearAllErrors() {
        errorQueue.removeAll()
    }

    func dismissError(_ errorItem: ErrorQueueItem) {
        errorQueue.removeAll { item in
            errorItem.id == item.id
        }
    }
}
