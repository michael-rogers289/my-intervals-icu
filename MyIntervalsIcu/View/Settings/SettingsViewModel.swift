//
//  SettingsViewModel.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/7/26.
//

import Combine
import FactoryKit
import Foundation
import SwiftUI

@Observable
@MainActor
final class SettingsViewModel {

    // MARK: Constants

    private enum Constant {
        static let zeroBytesMeasurement = Measurement(value: .zero, unit: UnitInformationStorage.bytes)
        static let settingsUrlString = "https://intervals.icu/settings"
    }

    // MARK: Private Variables

    private let keychainRepository = Container.shared.keychainRepository.resolve()
    private let databaseClearing = Container.shared.databaseClearing.resolve()
    private let athleteRepository = Container.shared.athleteRepository.resolve()
    private let viewLogger = Container.shared.viewLogger.resolve()
    private let errorViewModel = Container.shared.errorViewModel.resolve()

    private var userDefaultsCancellable: AnyCancellable?

    private(set) var isLoading: Bool = false
    private(set) var lastTestWasSuccessful: Bool?
    private(set) var databaseSize = Constant.zeroBytesMeasurement

    @UserDefaultsItem(key: "uses_metric_activity_measurement", defaultValue: false)
    @ObservationIgnored
    var usesMetricActivityMeasurement: Bool

    var athleteId: String = ""
    var apiKey: String = ""

    var settingsLink: AttributedString {
        do {
            return try AttributedString(
                markdown: "Your Athlete ID and API key are in" +
                " [Settings](\(Constant.settingsUrlString)) > Developer Settings"
            )
        } catch {
            viewLogger.logError(message: "error creating attributed settings link: \(error)")
        }
        return AttributedString(localized: "Your Athlete ID and API key are in Settings > Developer Settings")
    }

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
        databaseSize = Measurement(
            value: databaseClearing.databaseSize.toDouble(),
            unit: .bytes
        ).converted(to: .megabytes)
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

    func clearCache() {
        Task { [weak self] in
            do {
                try await self?.databaseClearing.clearDatabase()
                self?.databaseSize = Constant.zeroBytesMeasurement
            } catch {
                self?.viewLogger.logError(message: "Error clearing database: \(error)")
            }
        }

    }
}
