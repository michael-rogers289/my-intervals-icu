//
//  ActivityDetailView.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 9/23/26.
//

import FactoryKit
import SwiftUI

enum ActivityDetailNavigationElement: Equatable, Hashable {
    case activitySummary
    case mapDetail
}

struct ActivityDetailView: View {

    @Environment(NavigationViewModel.self) private var navigationViewModel

    @State private var viewModel = Container.shared.detailViewModel.resolve()
    @State private var scrollPosition = ScrollPosition(idType: TimeSeriesStreamType.self)

    @Namespace private var mapNameSpace

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: .spacingMedium) {
                if let overview = viewModel.overviewViewData {
                    ActivityDetailHeaderView(viewData: overview)

                    StreamMapView(mapNameSpace: mapNameSpace)
                        .aspectRatio(3.0 / 1.0, contentMode: .fill)

                    TimeRangeDoubleSliderView()
                        .padding(.spacingMedium)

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
                FullStreamSummaryView()
            case .mapDetail:
                FullScreenMapView()
                    .navigationTransition(.zoom(sourceID: "activity_map", in: mapNameSpace))

            }
        }
    }

}
