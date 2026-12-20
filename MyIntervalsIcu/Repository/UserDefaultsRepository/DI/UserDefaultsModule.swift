//
//  UserDefaultsModule.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/14/26.
//

import FactoryKit
import Foundation

extension Container {

    var defaultStorage: Factory<DefaultStorage> {
        self {
            UserDefaults.standard
        }.singleton
    }

    var defaultStorageRepository: Factory<DefaultStorageRepository> {
        self {
            DefaultStorageRepository(defaults: Container.shared.defaultStorage.resolve())
        }
    }

}
