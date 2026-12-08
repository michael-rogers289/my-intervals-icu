//
//  FullStreamSummaryView.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/2/26.
//

import FactoryKit
import SwiftUI

struct FullStreamSummaryView: View {

    @State private var streamViewModel = Container.shared.streamViewModel.resolve()

    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    @Namespace private var headerGlassNamespace

    var body: some View {
        VStack(alignment: .leading, spacing: .spacingMedium) {
            TimeRangeDoubleSliderView()
                .padding(.horizontal, .spacingMedium)
                .fixedSize(horizontal: false, vertical: true)
            StreamLegendView(viewData: $streamViewModel.selectableStreamTypes)
                .padding(.horizontal, .spacingMedium)
            gridThatFits
        }
        .navigationTitle("Full Summary")
    }

    private var gridThatFits: some View {
        ViewThatFits {
            FullStreamSummaryGrid()
                .frame(maxHeight: .infinity, alignment: .topLeading)

            ScrollView {
                FullStreamSummaryGrid()
                    .frame(maxWidth: .infinity, alignment: .topLeading)
                    .backgroundExtensionEffect()
            }

        }
        .padding(.spacingMedium)
    }

}
