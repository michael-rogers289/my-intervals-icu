//
//  TimeRangeDoubleSliderView.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/7/26.
//

import FactoryKit
import SwiftUI

struct TimeRangeDoubleSliderView: View {

    @State private var selectionViewModel = Container.shared.selectionViewModel.resolve()
    @State private var detailViewModel = Container.shared.detailViewModel.resolve()

    var body: some View {
        VStack(alignment: .center, spacing: .spacingMedium) {
            Text("Selected Time Range: \(startIntervalText) - \(endIntervalText)")
                .font(.callout.bold())
                .foregroundColor(.secondary)

            DoubleSliderView(
                onDoubleTap: { selectionViewModel.resetSelectionRange() },
                lowerSelectionRangeAsPercent: $selectionViewModel.firstSelectionRangeAsPercent,
                upperSelectionRangeAsPercent: $selectionViewModel.secondSelectionRangeAsPercent,
                lowerLabel: { startIntervalText },
                upperLabel: { endIntervalText }
            )
        }
    }

    private var startIntervalText: Text {
        if let start = detailViewModel.timeRangeViewData?.start {
            Text(start, format: .timeDuration)
        } else {
            Text("0")
        }
    }

    private var endIntervalText: Text {
        if let end = detailViewModel.timeRangeViewData?.end {
            Text(end, format: .timeDuration)
        } else if let overview = detailViewModel.overviewViewData {
            Text(overview.startDate..<overview.endDate, format: .timeDuration)
        } else {
            Text("0")
        }
    }
}
