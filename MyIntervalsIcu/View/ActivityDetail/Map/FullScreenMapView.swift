//
//  FullScreenMapView.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 11/25/26.
//

import FactoryKit
import SwiftUI

struct FullScreenMapView: View {

    @State private var mapViewModel = Container.shared.mapViewModel.resolve()

    var body: some View {
        if let viewData = mapViewModel.viewData {
            ActivityMapView(viewData: viewData)
        } else {
            ProgressView()
        }
    }
}
