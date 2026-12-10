//
//  ErrorView.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/9/26.
//

import SwiftUI

struct ErrorView: View {

    let errorItem: GlobalErrorViewModel.ErrorQueueItem
    let onDismiss: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: .spacingMedium) {
            HStack(alignment: .center, spacing: .spacingSmall) {
                Text(errorItem.title)
                    .font(.title3)
                    .bold()

                Spacer()

                Button(role: .close) {
                    onDismiss()
                } label: {
                    Image(systemName: "x.circle.fill")
                        .font(.title)
                }
                .tint(.primary)
            }

            Text(errorItem.description)
                .font(.body)
        }
        .padding(.spacingLarge)
        .background {
            Rectangle().fill(.red.opacity(0.3))
        }
    }
}

#Preview {
    ErrorView(
        errorItem: GlobalErrorViewModel.ErrorQueueItem(
            id: 1,
            title: "Error Doing Something",
            detailType: .errorDescription("Something went wrong. Please try again.")
        ),
        onDismiss: { }
    )
}
