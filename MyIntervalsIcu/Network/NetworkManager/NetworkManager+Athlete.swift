//
//  NetworkManager+Athlete.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/9/26.
//

import Foundation

extension NetworkManager {

    func getAthlete() async throws(NetworkError) -> AthleteDto {
        let request = try networkRequestBuilder.makeAthleteRequest(shouldAppendAthleteId: true)
        return try await self.fetchAndDecode(with: request)
    }

}
