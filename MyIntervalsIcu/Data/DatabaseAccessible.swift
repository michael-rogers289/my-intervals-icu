//
//  DatabaseAccessible.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/12/26.
//

import GRDB

protocol DatabaseAccessible: DatabaseReader, DatabaseWriter {

}

extension DatabaseQueue: DatabaseAccessible {

}

extension DatabasePool: DatabaseAccessible {

}
