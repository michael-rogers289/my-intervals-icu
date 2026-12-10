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
        if !errorViewModel.errorQueue.isEmpty {
            ScrollView(.horizontal) {
                HStack(spacing: .zero) {
                    ForEach(errorViewModel.errorQueue) { errorItem in
                        ErrorView(errorItem: errorItem) {
                            errorViewModel.dismissError(errorItem)
                        }
                    }
                }
            }
            .scrollTargetBehavior(.paging)
        }
    }
}

#Preview {
    PagingErrorView()
}
