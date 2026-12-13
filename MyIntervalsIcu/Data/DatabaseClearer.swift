//
//  DatabaseClearer.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/12/26.
//

import GRDB

protocol DatabaseClearing {
    func clearDatabase() async throws
}

final class DatabaseClearer: DatabaseClearing {

    private let databaseAccessor: DatabaseAccessible

    init(databaseAccessor: DatabaseAccessible) {
        self.databaseAccessor = databaseAccessor
    }

    func clearDatabase() async throws {
        try await databaseAccessor.erase()
        try databaseAccessor.createTables()
        try await databaseAccessor.vacuum()
    }

}
