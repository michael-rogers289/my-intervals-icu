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
    private let errorViewModel = Container.shared.errorViewModel.resolve()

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
        keychainRepository.athleteId = athleteId
        keychainRepository.apiKey = apiKey

        func clearApiCredentials() {
            keychainRepository.athleteId = nil
            keychainRepository.apiKey = nil
        }

        Task {
            let apiStatus = await athleteRepository.checkApiAvailability()
            switch apiStatus {
            case .apiUnavailable:
                clearApiCredentials()
            case .available:
                break
            case .notFound:
                clearApiCredentials()
                errorViewModel.presentError(NetworkError(type: .checkApiConfiguration))
            case .notAuthorized:
                clearApiCredentials()
                errorViewModel.presentError(NetworkError(type: .checkApiConfiguration))
            }
            isLoading = false
        }
    }
}
