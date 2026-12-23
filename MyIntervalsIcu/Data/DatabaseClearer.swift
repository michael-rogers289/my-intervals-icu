//
//  DatabaseClearer.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/12/26.
//

import Foundation
import GRDB

protocol DatabaseClearing {
    var databaseSize: Int { get }
    func clearDatabase() async throws
}

final class DatabaseClearer: DatabaseClearing {

    private let databaseAccessor: DatabaseAccessible

    init(databaseAccessor: DatabaseAccessible) {
        self.databaseAccessor = databaseAccessor
    }

    var databaseSize: Int {
        let manager = FileManager.default
        do {
            return try Int(manager.allocatedSizeOfDirectory(at: manager.getDatabaseUrl()))
        } catch {
            // TODO: LOG ME
            return 0
        }

    }

    func clearDatabase() async throws {
        try await databaseAccessor.erase()
        try databaseAccessor.createTables()
        try await databaseAccessor.vacuum()
    }

}
