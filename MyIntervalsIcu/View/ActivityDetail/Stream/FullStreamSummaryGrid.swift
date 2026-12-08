//
//  FullStreamSummaryGrid.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/5/26.
//

import FactoryKit
import SwiftUI

struct FullStreamSummaryGrid: View {

    @State private var detailViewModel = Container.shared.detailViewModel.resolve()
    @State private var streamViewModel = Container.shared.streamViewModel.resolve()

    var body: some View {
        Grid(verticalSpacing: .spacingSmall) {
            StreamSummaryGridTitleRow()
            Divider()

            let viewData = streamViewModel.fullStreamSummaryViewData

            ForEach(viewData.streamTypes, id: \.self) { key in
                if let summaryViewData = viewData.summaryViewData[key] {
                    StreamSummaryGridRow(dataColumnAlignment: .trailing, viewData: summaryViewData) {
                        Label(
                            key.title,
                            systemImage: "point.bottomleft.forward.to.point.topright.scurvepath.fill"
                        )
                    }
                }

                if let secondViewData = viewData.filteredSummaryViewData[key],
                   let selectedTimeRangeViewData = detailViewModel.timeRangeViewData {
                    StreamSummaryGridRow(dataColumnAlignment: .trailing, viewData: secondViewData) {
                        let start = Text(selectedTimeRangeViewData.start, format: .timeDuration)
                        let end = Text(selectedTimeRangeViewData.end, format: .timeDuration)
                        Label(
                            "\(start) - \(end)",
                            systemImage: "line.3.horizontal.decrease.circle.fill"
                        )
                    }
                }

                Divider()
            }
        }
        .tint(.primary)
        .textScale(.secondary)
        .padding(.spacingSmall)
    }
}
