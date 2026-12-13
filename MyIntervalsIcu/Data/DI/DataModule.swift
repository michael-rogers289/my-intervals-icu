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
            DatabaseClearer(databaseAccessor: Container.shared.databaseAccessor.resolve())
        }
    }

    var activityDao: Factory<ActivityDao> {
        self {
            ActivityDao(
                databaseAccessor: Container.shared.databaseAccessor.resolve(),
                calendarRepository: Container.shared.calendarRepository.resolve()
            )
        }
    }

    var streamDao: Factory<StreamDao> {
        self {
            StreamDao(databaseAccessor: Container.shared.databaseAccessor.resolve())
        }
    }

    var activityCoordinateDao: Factory<ActivityCoordinateDao> {
        self {
            ActivityCoordinateDao(databaseAccessor: Container.shared.databaseAccessor.resolve())
        }
    }

    var databaseAccessor: Factory<DatabaseAccessible> {
        self {
#if DEBUG
        let inMemoryDatabase = ProcessInfo.processInfo.environment["XCTestConfigurationFilePath"] != nil
#else
        let inMemoryDatabase = false
#endif

        do {
            let databaseAccessor: DatabaseAccessible = if inMemoryDatabase {
                try DatabaseQueue(named: "com.myintervalsicu.database.sqlite")
            } else {
                try DatabasePool(
                    path: try FileManager.default.getDatabaseUrl()
                        .appendingPathComponent("myintervals.sqlite")
                        .path(),
                    configuration: Configuration()
                )
            }
            try databaseAccessor.createTables()
            return databaseAccessor
        } catch {
            fatalError("Unable to spin up database \(error)")
        }
        }.singleton
    }

}
