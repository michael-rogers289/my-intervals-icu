//
//  NetworkError.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/10/26.
//

import Foundation

struct NetworkError: LocalizedError {

    enum ErrorType: LocalizedError {
        case cancelled(error: CancellationError)
        case checkApiConfiguration
        case unableToFetchData(forPath: String)
        case unableToDecodeResponse(decodeError: DecodingError)
    }

    let type: ErrorType
    let httpStatus: HTTPStatus?
    init(type: ErrorType, httpStatus: HTTPStatus? = nil) {
        self.type = type
        self.httpStatus = httpStatus
    }
}
