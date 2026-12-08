//
//  KeychainRepository.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/7/26.
//

import Valet

final class KeychainRepository {

    private enum Constant {
        static let identifier = Identifier(nonEmpty: "com.intervals.icu")!
    }

    @KeychainItem(key: "athleteId", identifier: Constant.identifier)
    var athleteId: String?

    @KeychainItem(key: "apiKey", identifier: Constant.identifier)
    var apiKey: String?

}
