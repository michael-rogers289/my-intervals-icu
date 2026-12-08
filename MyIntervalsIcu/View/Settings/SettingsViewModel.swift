//
//  SettingsViewModel.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/7/26.
//

import FactoryKit
import SwiftUI

@Observable
@MainActor
final class SettingsViewModel {

    private let keychainRepository = Container.shared.keychainRepository.resolve()

    @ObservationIgnored
    @Changed
    private var _athleteId: String?

    @ObservationIgnored
    @Changed
    private var _apiKey: String?

    var athleteId: String {
        get {
            _athleteId ?? ""
        }
        set {
            _athleteId = newValue
        }
    }

    var apiKey: String {
        get {
            _apiKey ?? ""
        }
        set {
            _apiKey = newValue
        }
    }

    init() {
        $_athleteId.updateInitialValue(with: keychainRepository.athleteId)
        $_apiKey.updateInitialValue(with: keychainRepository.apiKey)
    }

    var hasUpdated: Bool {
        $_athleteId.hasUpdated || $_apiKey.hasUpdated
    }

}

@propertyWrapper
class Changed<Value: Equatable> {

    private var initialValue: Value
    private var updatedValue: Value

    init(wrappedValue: Value) {
        initialValue = wrappedValue
        updatedValue = wrappedValue
    }

    var wrappedValue: Value {
        get {
            return updatedValue
        }
        set {
            updatedValue = newValue
        }
    }

    var projectedValue: Changed<Value> {
        self
    }

    var hasUpdated: Bool {
        initialValue != updatedValue
    }

    func updateInitialValue(with updatedInitialValue: Value) {
        self.initialValue = updatedInitialValue
        self.updatedValue = updatedInitialValue
    }

}
