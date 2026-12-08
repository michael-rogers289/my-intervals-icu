//
//  NetworkConstants.swift
//  MyIntervalsIcu
//
//  Created by Michael Rogers on 11/9/25.
//

import Foundation

nonisolated
struct NetworkConstants: Sendable {

    private enum Constant {
        static let configurationKey = "Configuration"
        static let athleteId = "ATHLETE_ID"
        static let apiKey = "API_KEY"
    }

    let athleteId: String
    let apiKey: String
    let authHeaderValue: String
    let athleteUrl: URL
    let activityUrl: URL

    init?(keychainRepository: KeychainRepository) {

        let athleteId: String?
        let apiKey: String?

        #if DEBUG
        athleteId = keychainRepository.athleteId ??
                Bundle.main.getValue(forConfigurationKey: Constant.athleteId)
        keychainRepository.athleteId = athleteId

        apiKey = keychainRepository.apiKey ??
                Bundle.main.getValue(forConfigurationKey: Constant.apiKey)
        keychainRepository.apiKey = apiKey
        #else
        athleteId = keychainRepository.athleteId
        apiKey = keychainRepository.apiKey
        #endif
        guard let athleteId, let apiKey else {
            return nil
        }

        self.athleteId = athleteId
        self.apiKey = apiKey

        authHeaderValue = "Basic \(Data("API_KEY:\(apiKey)".utf8).base64EncodedString())"

        guard let baseUrl = URL(string: "https://intervals.icu/api/v1/athlete/") else {
            fatalError("invalid athlete url")
        }
        self.athleteUrl = baseUrl

        guard let activityUrl =  URL(string: "https://intervals.icu/api/v1/activity/") else {
            fatalError("invalid activity url")
        }
        self.activityUrl = activityUrl
    }

}

private extension Bundle {
    nonisolated
    func getValue(forConfigurationKey key: String) -> String? {
        (object(forInfoDictionaryKey: "Configuration") as? [String: Any])?[key] as? String
    }
}
