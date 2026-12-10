//
//  OptionalString.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/9/26.
//

import Foundation

extension Optional where Wrapped == String {

    var isNilOrEmpty: Bool {
        guard let self else {
            return true
        }

        return self.isEmpty
    }

}
