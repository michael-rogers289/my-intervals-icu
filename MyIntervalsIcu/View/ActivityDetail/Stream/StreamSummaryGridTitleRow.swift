//
//  StreamSummaryGridTitleRow.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/2/26.
//

import SwiftUI

struct StreamSummaryGridTitleRow: View {
    var body: some View {
        GridRow(alignment: .center) {
            Color.clear
                .gridColumnAlignment(.leading)
                .gridCellUnsizedAxes([.horizontal, .vertical])
            Text("Min")
            Text("Average")
            Text("Max")
        }
        .font(.headline)
    }
}

#Preview {
    StreamSummaryGridTitleRow()
}
