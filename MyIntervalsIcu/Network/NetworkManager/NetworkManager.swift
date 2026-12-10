//
//  NetworkManager.swift
//  MyIntervalsIcu
//
//  Created by Michael Rogers on 11/8/25.
//

import Foundation

actor NetworkManager {

    // MARK: Public Variables

    let calendarRepository: CalendarRepository
    let networkRequestBuilder = NetworkRequestBuilder()

    // MARK: Private Variables

    private let networkSession: NetworkSession
    private let networkLogger: NetworkLogging

    // MARK: Init

    init(
        networkLogger: NetworkLogging,
        networkSession: NetworkSession,
        calendarRepository: CalendarRepository,
    ) {
        self.networkLogger = networkLogger
        self.networkSession = networkSession
        self.calendarRepository = calendarRepository
    }

    // MARK: Public Methods

    func fetchAndDecode<T: Decodable & Sendable>(
        with request: URLRequest
    ) async throws(NetworkError) -> T {
        do {
            let (data, response) = try await networkSession.data(for: request)
            guard
                let response = response as? HTTPURLResponse,
                let httpStatus = HTTPStatus(rawValue: response.statusCode) else {
                throw networkLogger.logError(
                    NetworkError(type: .unableToFetchData(forPath: response.url?.path ?? response.description)),
                    data: data,
                    for: request,
                    and: response
                )
            }

            guard httpStatus.isSuccess else {
                throw networkLogger.logError(
                    NetworkError(
                        type: .unableToFetchData(forPath: response.url?.path ?? response.description),
                        httpStatus: httpStatus
                    ),
                    data: data,
                    for: request,
                    and: response
                )
            }

            networkLogger.logResponse(response, andData: data, of: request)

            return try await decode(type: T.self, from: data)
        } catch let decodingError as DecodingError {
            throw networkLogger.logError(
                NetworkError(type: .unableToDecodeResponse(decodeError: decodingError)),
                data: nil,
                for: request,
                and: nil
            )
        } catch let cancelationError as CancellationError {
            throw networkLogger.logError(
                NetworkError(type: .cancelled(error: cancelationError)),
                data: nil,
                for: request,
                and: nil
            )
        } catch {
            throw networkLogger.logError(
                NetworkError(type: .unableToFetchData(forPath: request.url?.path ?? request.description)),
                data: nil,
                for: request,
                and: nil
            )
        }
    }

    @concurrent
    private func decode<T: Decodable>(type: T.Type, from data: Data) async throws -> T {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try decoder.decode(T.self, from: data)
    }
}
