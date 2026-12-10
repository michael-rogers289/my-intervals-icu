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
    private let athleteRepository = Container.shared.athleteRepository.resolve()

    private(set) var isLoading: Bool = false

    var athleteId: String = ""
    var apiKey: String = ""

    var hasUpdated: Bool {
        (!athleteId.isEmpty && athleteId != keychainRepository.athleteId) ||
        (!apiKey.isEmpty && apiKey != keychainRepository.apiKey)
    }

    var isLoggedIn: Bool {
        !keychainRepository.athleteId.isNilOrEmpty && !keychainRepository.apiKey.isNilOrEmpty
    }

    func onAppear() {
        athleteId = keychainRepository.athleteId ?? ""
        apiKey = keychainRepository.apiKey ?? ""
    }

    func onDisappear() {
        athleteId = ""
        apiKey = ""
    }

    func logout() {
        keychainRepository.athleteId = nil
        keychainRepository.apiKey = nil
        onDisappear()
    }

    func testAndSaveApiCredentials() {
        guard !isLoading else { return }
        isLoading = true
        Task {
            let apiStatus = await athleteRepository.checkApiAvailability()
            switch apiStatus {
            case .apiUnavailable:
                return
            case .available:
                return
            case .notFound:
                return
            case .notAuthorized:
                return
            }
            isLoading = false
        }

    }
}
