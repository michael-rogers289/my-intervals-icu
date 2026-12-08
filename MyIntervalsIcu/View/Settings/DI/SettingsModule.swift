//
//  SettingsModule.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/8/26.
//

import FactoryKit

extension Container {

    var keychainRepository: Factory<KeychainRepository> {
        self {
            KeychainRepository()
        }.singleton
    }

}
