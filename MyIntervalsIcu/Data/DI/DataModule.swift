//
//  DataModule.swift
//  MyIntervalsIcu
//
//  Created by Michael Rogers on 11/13/25.
//

import FactoryKit
import Foundation
import GRDB

extension Container {

    var databaseClearing: Factory<DatabaseClearing> {
        self {
            DatabaseClearer(databaseQueue: Container.shared.databaseQueue.resolve())
        }
    }

    var activityDao: Factory<ActivityDao> {
        self {
            ActivityDao(
                databaseQueue: Container.shared.databaseQueue.resolve(),
                calendarRepository: Container.shared.calendarRepository.resolve()
            )
        }
    }

    var streamDao: Factory<StreamDao> {
        self {
            StreamDao(databaseQueue: Container.shared.databaseQueue.resolve())
        }
    }

    var activityCoordinateDao: Factory<ActivityCoordinateDao> {
        self {
            ActivityCoordinateDao(databaseQueue: Container.shared.databaseQueue.resolve())
        }
    }

    var databaseQueue: Factory<DatabaseQueue> {
        self {
#if DEBUG
        let inMemoryDatabase = ProcessInfo.processInfo.environment["XCTestConfigurationFilePath"] != nil
#else
        let inMemoryDatabase = false
#endif

        do {
            let databaseQueue: DatabaseQueue = if inMemoryDatabase {
                try DatabaseQueue(named: "com.myintervalsicu.database.sqlite")
            } else {
                try DatabaseQueue(
                    path: try FileManager.default.getDatabaseUrl()
                        .appendingPathComponent("myintervals.sqlite")
                        .path(),
                    configuration: Configuration()
                )
            }
            try databaseQueue.createTables()
            return databaseQueue
        } catch {
            fatalError("Unable to spin up database \(error)")
        }
        }.singleton
    }

}
