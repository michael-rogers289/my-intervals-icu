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
        }
        .animation(.easeInOut, value: errorViewModel.errorQueue.count)
        .scrollTargetBehavior(.paging)
        .scrollIndicators(.hidden)
    }
}

#Preview {
    PagingErrorView()
}
