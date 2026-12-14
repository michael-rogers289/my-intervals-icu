//
//  SettingsViewModel.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/7/26.
//

import Combine
import FactoryKit
import SwiftUI

@Observable
@MainActor
final class SettingsViewModel {

    private let keychainRepository = Container.shared.keychainRepository.resolve()
    private let databaseClearing = Container.shared.databaseClearing.resolve()
    private let athleteRepository = Container.shared.athleteRepository.resolve()
    private let viewLogger = Container.shared.viewLogger.resolve()
    private let errorViewModel = Container.shared.errorViewModel.resolve()

    private var userDefaultsCancellable: AnyCancellable?

    private(set) var isLoading: Bool = false
    private(set) var lastTestWasSuccessful: Bool?

    @UserDefaultsItem(key: "uses_metric_activity_measurement", defaultValue: false)
    @ObservationIgnored
    var usesMetricActivityMeasurement: Bool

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
        lastTestWasSuccessful = nil
    }

    func logout() {
        guard !isLoading else { return }
        isLoading = true
        keychainRepository.athleteId = nil
        keychainRepository.apiKey = nil
        Container.shared.networkConstants.reset()
        onDisappear()
        Task {
            do {
                try await databaseClearing.clearDatabase()
            } catch {
                viewLogger.logError(message: "Error clearing database: \(error)")
            }
            isLoading = false
        }
    }

    func testAndSaveApiCredentials() {
        guard !isLoading else { return }
        isLoading = true
        keychainRepository.athleteId = athleteId
        keychainRepository.apiKey = apiKey

        Task {
            let apiStatus = await athleteRepository.checkApiAvailability()
            lastTestWasSuccessful = apiStatus == .available
            if lastTestWasSuccessful == false {
                keychainRepository.athleteId = nil
                keychainRepository.apiKey = nil
            }

            switch apiStatus {
            case .available:
                errorViewModel.clearAllErrors()
            case .apiUnavailable:
                errorViewModel.presentError(
                    "There was an issue contacting intervals.icu. " +
                    "Please check your internet connection and try again later."
                )
            case .notFound:
                errorViewModel.presentError(
                    "Please review your credentials and ensure both the athlete and API key are entered."
                )
            case .notAuthorized:
                errorViewModel.presentError(
                    "Your API key was not authorized. Please review your credentials and ensure both " +
                    "the athlete and API key are entered correctly."
                )
            }
            isLoading = false
        }
    }
}
