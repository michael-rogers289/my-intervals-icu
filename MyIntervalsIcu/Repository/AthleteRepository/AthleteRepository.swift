//
//  AthleteRepository.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/9/26.
//

import FactoryKit
import Foundation

final class AthleteRepository {

    enum ApiAvailability {
        case available
        case notAuthorized
        case notFound
        case apiUnavailable
    }

    private let networkManager: NetworkManager

    init(
        networkManager: NetworkManager,
    ) {
        self.networkManager = networkManager
    }

    func checkApiAvailability() async -> ApiAvailability {
        Container.shared.networkConstants.reset()
        do {
            _ = try await networkManager.getAthlete()
            return .available
        } catch let error {
            switch error.type {
            case .checkApiConfiguration:
                return .notFound
            default:
                guard let httpStatus = error.httpStatus else {
                    return .notFound
                }
                if httpStatus == .unauthorized {
                    return .notAuthorized
                } else {
                    return .apiUnavailable
                }
            }

        }
    }
}
