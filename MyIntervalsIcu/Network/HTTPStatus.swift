//
//  HTTPStatus.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/10/26.
//

enum HTTPStatus: Int {
        // swiftlint:disable:next identifier_name
        case ok = 200
        case created = 201
        case noContent = 204
        case badRequest = 400
        case unauthorized = 401
        case notFound = 404
        case internalServerError = 500

        var isSuccess: Bool {
            switch self {
            case .ok, .created, .noContent:
                return true
            default:
                return false
            }
        }
    }
