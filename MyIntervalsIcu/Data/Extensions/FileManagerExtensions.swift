//
//  FilemanagerExtensions.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/12/26.
//

import Foundation

extension FileManager {

    func getDatabaseUrl() throws -> URL {
        let defaultFileManager = FileManager.default

        let userDirectory = try FileManager.default.url(
            for: .documentDirectory,
            in: .userDomainMask,
            appropriateFor: nil,
            create: true,
        )
        // recommended to add file to directory for encryption / backup purposes
        let databaseDirectory = userDirectory.appending(path: "database")

        if !defaultFileManager.fileExists(atPath: databaseDirectory.path()) {
            try FileManager.default.createDirectory(at: databaseDirectory, withIntermediateDirectories: true)
        }

        return databaseDirectory
    }

    func allocatedSizeOfDirectory(at directoryURL: URL) throws -> Int {
        let keys: Set<URLResourceKey> = [
            .isRegularFileKey,
            .totalFileAllocatedSizeKey,
            .fileAllocatedSizeKey
        ]

        guard let enumerator = enumerator(
            at: directoryURL,
            includingPropertiesForKeys: Array(keys),
            options: [],
            errorHandler: nil
        ) else {
            return 0
        }

        return try enumerator.reduce(into: 0) { partialResult, fileURL in
            guard let values = try (fileURL as? URL)?.resourceValues(forKeys: keys),
                  values.isRegularFile == true else {
                return
            }
            partialResult += values.totalFileAllocatedSize ?? values.fileAllocatedSize ?? 0
        }
    }

}
