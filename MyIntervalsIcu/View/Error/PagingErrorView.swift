//
//  PagingErrorView.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/9/26.
//

import FactoryKit
import SwiftUI

struct PagingErrorView: View {

    @State private var errorViewModel =  Container.shared.errorViewModel.resolve()

    @State private var currentPage: GlobalErrorViewModel.ErrorQueueItem.ID?

    var body: some View {
        ScrollView(.horizontal) {
            HStack(spacing: .zero) {
                ForEach(errorViewModel.errorQueue) { errorItem in
                    ErrorView(errorItem: errorItem) {
                        errorViewModel.dismissError(errorItem)
                    }
                    .transition(.scale.combined(with: .opacity))
                    .containerRelativeFrame(.horizontal)

                    Spacer()
                }
            }
            .scrollTargetLayout()
        }
        .scrollTargetBehavior(.paging)
        .scrollIndicators(.hidden)
        .onScrollTargetVisibilityChange(idType: GlobalErrorViewModel.ErrorQueueItem.ID.self) { item in
            currentPage = item.first
        }
        .overlay(alignment: Alignment(horizontal: .center, vertical: .bottom)) {
            PagingIndicatorView(
                pageTags: errorViewModel.errorQueue,
                currentPage: $currentPage
            )
        }
        .animation(.easeInOut, value: errorViewModel.errorQueue.count)
    }
}

#Preview {
    PagingErrorView()
}
