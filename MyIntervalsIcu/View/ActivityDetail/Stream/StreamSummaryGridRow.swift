//
//  StreamSummaryGridRow.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/2/26.
//

import SwiftUI

struct StreamSummaryGridRow<Label: View>: View {

    let dataColumnAlignment: HorizontalAlignment
    let viewData: StreamSummaryViewData
    @ViewBuilder let label: () -> Label

    var body: some View {
        GridRow(alignment: .center) {
            label()
                .gridColumnAlignment(.leading)
            Text(
                viewData.min.measurement,
                format: viewData.min.getFormat()
            )
            .gridColumnAlignment(dataColumnAlignment)

            Text(
                viewData.average.measurement,
                format: viewData.average.getFormat()
            )
            .gridColumnAlignment(dataColumnAlignment)

            Text(
                viewData.max.measurement,
                format: viewData.max.getFormat()
            )
            .gridColumnAlignment(dataColumnAlignment)
        }
        .font(.callout)
    }
}
