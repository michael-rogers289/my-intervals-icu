//
//  DefaultStorage.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/13/26.
//

import Combine
import Foundation

protocol DefaultStorage {
    func object(forKey key: String) -> Any?
    func set(_ object: Any?, forKey key: String)
}

extension UserDefaults: DefaultStorage {

}
