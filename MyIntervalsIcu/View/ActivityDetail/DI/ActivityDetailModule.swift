//
//  ActivityDetailModule.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 10/6/26.
//

import FactoryKit

extension Container {

    var detailActivityIdSelector: Factory<Activity.ActivityId?> {
        self { nil }
    }

    @MainActor
    var selectionViewModel: Factory<SelectionViewModel> {
        self {
            StreamSelectionViewModel()
        }.shared
    }

    @MainActor
    var mapViewModel: Factory<StreamMapViewModel> {
        self {
            StreamMapViewModel()
        }.shared
    }

    @MainActor
    var streamViewModel: Factory<StreamViewModel> {
        self {
            StreamViewModel()
        }.shared
    }

    @MainActor
    var detailViewModel: Factory<ActivityDetailViewModel> {
        self {
            ActivityDetailViewModel()
        }.shared
    }

}
