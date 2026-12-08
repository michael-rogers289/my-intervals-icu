//
//  KeychainItem.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/8/26.
//

import Valet

@propertyWrapper
struct KeychainItem {

    let key: String
    let identifier: Identifier
    private let valet: Valet

    init(key: String, identifier: Identifier) {
        self.key = key
        self.identifier = identifier
        self.valet = Valet.valet(with: identifier, accessibility: .whenUnlocked)
    }

    var wrappedValue: String? {
        get {
            try? valet.string(forKey: key)
        }
        set {
            if let newValue {
                try? valet.setString(newValue, forKey: key)
            } else {
                try? valet.removeObject(forKey: key)
            }
        }
    }

}
