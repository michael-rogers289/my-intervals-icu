//
//  StreamMapView.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 10/20/26.
//

import FactoryKit
import SwiftUI

struct StreamMapView: View {

    @State private var viewModel = Container.shared.mapViewModel.resolve()
    @State private var selectionViewmModel = Container.shared.selectionViewModel.resolve()
    @State private var detailViewModel = Container.shared.detailViewModel.resolve()

    @Environment(NavigationViewModel.self) private var navigationViewModel

    let mapNameSpace: Namespace.ID

    var body: some View {
        Group {
            if let mapViewData = viewModel.viewData {
                ActivityMapView(viewData: mapViewData)
                    .overlay(alignment: .bottomTrailing) {
                        Button {
                            navigationViewModel.push(detailViewElement: .mapDetail)
                        } label: {
                            Image(systemName: "arrow.up.left.and.arrow.down.right")
                        }
                        .tint(.white)
                        .buttonStyle(GlassButtonStyle())
                        .accessibilityLabel("Expand Map")
                        .padding(.spacingMedium)
                    }
                    .matchedTransitionSource(id: "activity_map", in: mapNameSpace)
            } else {
                ProgressView {
                    Text("Loading map...")
                }
            }
        }
        .clipShape(RoundedRectangle(cornerSize: CGSize(width: 3.0, height: 3.0)))
    }
}
