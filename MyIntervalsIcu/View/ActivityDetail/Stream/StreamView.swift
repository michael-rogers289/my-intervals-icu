//
//  StreamView.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 10/4/26.
//

import Charts
import FactoryKit
import SwiftUI

struct StreamView: View {

    @State private var viewModel = Container.shared.streamViewModel.resolve()
    @State private var overlayRect: CGRect?
    let selectedTimeRangeViewData: TimeRangeViewData?

    var body: some View {
        VStack {
            StreamLegendView(viewData: $viewModel.selectableStreamTypes)
                .padding(.top, .spacingLarge)

            VStack(alignment: .center, spacing: .spacingLarge) {
                ForEach(viewModel.viewData, id: \.streamType) { timeSeries in
                    GroupBox {
                        StreamChartView(
                            viewData: timeSeries,
                            isAreaChart: timeSeries.isAreaChart,
                        )
                        .aspectRatio(1.0 / 0.2, contentMode: .fill)
                        if let summary = viewModel.summaryViewData[timeSeries.streamType] {
                            StreamSummaryView(
                                firstViewData: summary,
                                secondViewData: viewModel.filteredSummaryViewData[timeSeries.streamType],
                                selectedTimeRangeViewData: selectedTimeRangeViewData
                            )
                                .padding(.top, .spacingLarge)
                        }
                    } label: {
                        Text(timeSeries.title)
                            .padding(.bottom, .spacingLarge)
                    }
                    .scrollPosition(id: .constant(timeSeries.streamType), anchor: .center)
                }
            }
            .padding(.top, .spacingLarge)
        }
    }

}
