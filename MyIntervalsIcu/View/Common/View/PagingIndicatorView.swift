//
//  PagingIndicatorView.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/12/26.
//

import SwiftUI

struct PagingIndicatorView<Tag: Identifiable>: View {

    var pageTags: [Tag]
    @Binding var currentPage: Tag.ID?

    var body: some View {
        if pageTags.count < 2 {
            EmptyView()
        } else {
            HStack(alignment: .center, spacing: .spacingSmall) {
                ForEach(pageTags) { index in
                    Circle()
                        .frame(width: 10, height: 10)
                        .foregroundColor(index.id == currentPage ? .primary : .secondary)
                        .onTapGesture {
                            currentPage = index.id
                        }
                }
            }
        }

    }
}

#Preview {
    @Previewable @State var currentPage: GlobalErrorViewModel.ErrorQueueItem.ID?

    PagingIndicatorView(
        pageTags: [
            GlobalErrorViewModel.ErrorQueueItem(
                id: 0,
                title: "Error",
                detailType: .errorDescription("Something went wrong")),
            GlobalErrorViewModel.ErrorQueueItem(
                id: 0,
                title: "Error",
                detailType: .errorDescription("Something went wrong")),
            GlobalErrorViewModel.ErrorQueueItem(
                id: 0,
                title: "Error",
                detailType: .errorDescription("Something went wrong"))
        ],
        currentPage: $currentPage,
    )
}
