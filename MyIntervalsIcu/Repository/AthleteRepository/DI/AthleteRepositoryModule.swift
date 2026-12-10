//
//  AthleteRepositoryModule.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/10/26.
//

import FactoryKit

extension Container {

    var athleteRepository: Factory<AthleteRepository> {
        self {
            AthleteRepository(
                networkManager: Container.shared.networkManager.resolve()
            )
        }
    }

}
