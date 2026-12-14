//
//  UserDefaultsItem.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/13/26.
//

import FactoryKit
import Foundation

@propertyWrapper
struct UserDefaultsItem<T: Codable> {

    let key: String
    let defaultValue: T
    private let defaults: DefaultStorage = Container.shared.defaultStorage.resolve()

    init(
        key: String,
        defaultValue: T,
    ) {
        self.key = key
        self.defaultValue = defaultValue
    }

    var wrappedValue: T {
        get {
            defaults.object(forKey: key) as? T ?? defaultValue
        }
        set {
            defaults.set(newValue, forKey: key)
        }
    }
}
