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

    private let databaseQueue: DatabaseQueue

    init(databaseQueue: DatabaseQueue) {
        self.databaseQueue = databaseQueue
    }

    func clearDatabase() async throws {
        try await databaseQueue.erase()
        try databaseQueue.createTables()
        try await databaseQueue.vacuum()
    }

}
