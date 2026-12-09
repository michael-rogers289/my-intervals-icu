//
//  ErrorModule.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/9/26.
//

import FactoryKit

extension Container {

    @MainActor
    var errorViewModel: Factory<GlobalErrorViewModel> {
        self {
            GlobalErrorViewModel()
        }.shared
    }

}
