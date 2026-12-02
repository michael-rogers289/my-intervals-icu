//
//  ActivityDetailView.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 9/23/26.
//

import FactoryKit
import SwiftUI

enum ActivityDetailNavigationElement {
    case activitySummary
    case mapDetail
}

struct ActivityDetailView: View {

    @State private var viewModel = ActivityDetailViewModel()
    @State private var scrollPosition = ScrollPosition(idType: TimeSeriesStreamType.self)

    @Namespace private var mapNameSpace

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: .spacingMedium) {
                if let overview = viewModel.overviewViewData {
                    ActivityDetailHeaderView(
                        viewData: overview
                    )
                    StreamMapView(detailViewModel: viewModel, mapNameSpace: mapNameSpace)
                    StreamView(selectedTimeRangeViewData: viewModel.timeRangeViewData)
                } else {
                    ProgressView {
                        Text("Loading...")
                    }
                }
            }
        }
        .padding(.spacingMedium)
        .onAppear { viewModel.startObservation() }
        .navigationDestination(for: ActivityDetailNavigationElement.self) { element in
            switch element {
            case .activitySummary:
                Text("Activity Summary")
            case .mapDetail:
                FullScreenMapView()
                    .navigationTransition(.zoom(sourceID: "activity_map", in: mapNameSpace))

            }
        }
    }

}
