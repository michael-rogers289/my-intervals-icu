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
                    ForEach(0..<errorViewModel.errorQueue.count, id: \.self) { errorIndex in
                        let errorItem = errorViewModel.errorQueue[errorIndex]
                        ErrorView(errorItem: errorItem) {
                            errorViewModel.dismissError(at: errorIndex)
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
