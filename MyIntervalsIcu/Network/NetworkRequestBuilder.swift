//
//  NetworkRequestBuilder.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 9/23/26.
//

import FactoryKit
import Foundation

struct NetworkRequestBuilder {

    private var networkConstants: NetworkConstants? {
        Container.shared.networkConstants.resolve()
    }

    func makeAthleteRequest(
        appendingPath pathToAppend: String? = nil,
        addingQueryParameters queryParameters: [URLQueryItem]? = nil,
        shouldAppendAthleteId: Bool = true
    ) throws(NetworkError) -> URLRequest {
        guard let networkConstants else {
            throw NetworkError(type: .checkApiConfiguration)
        }

        let baseUrl = if shouldAppendAthleteId {
            networkConstants.athleteUrl.appending(path: networkConstants.athleteId)
        } else {
            networkConstants.athleteUrl
        }

        var url = if let pathToAppend {
            baseUrl.appendingPathComponent(pathToAppend)
        } else {
            baseUrl
        }

        if let queryParameters {
            url.append(queryItems: queryParameters)
        }

        var request = URLRequest(url: url)
        try setHeaders(on: &request)
        return request
    }

    func makeActivityRequest(
        activityId: String,
        appendingPath pathToAppend: String? = nil,
        addingQueryParameters queryParameters: URLQueryItem...,
    ) throws(NetworkError) -> URLRequest {
        guard let baseUrl = networkConstants?.activityUrl.appendingPathComponent(activityId) else {
            throw NetworkError(type: .checkApiConfiguration)
        }

        var url = if let pathToAppend {
            baseUrl.appendingPathComponent(pathToAppend)
        } else {
            baseUrl
        }

        if !queryParameters.isEmpty {
            url.append(queryItems: queryParameters)
        }

        var request = URLRequest(url: url)
        try setHeaders(on: &request)
        return request
    }

    private func setHeaders(on request: inout URLRequest) throws(NetworkError) {
        guard let networkConstants else {
            throw NetworkError(type: .checkApiConfiguration)
        }
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue(networkConstants.authHeaderValue, forHTTPHeaderField: "Authorization")
    }

}
