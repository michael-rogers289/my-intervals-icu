//
//  StreamDao.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 10/4/26.
//

import Foundation
import Combine
import GRDB
import SqlDsl

final class StreamDao: Sendable {

    private let databaseAccessor: DatabaseAccessible
    private static let streamVirtualTable = Table("VirtualStreamType")

    init(databaseAccessor: DatabaseAccessible) {
        self.databaseAccessor = databaseAccessor
    }

    func store(streamTypeLinks: [StreamTypeLink]) async {
        try? await databaseAccessor.write { database in
            try streamTypeLinks.insertAll(in: database)
        }
    }

    func store(streams: [Stream]) async throws {
        try await databaseAccessor.write { database in
            try streams.insertAll(in: database)
        }
    }

    func observeTimeStream(for activityId: Activity.ActivityId) -> AnyPublisher<[Stream], Error> {
        return ValueObservation.tracking { database in
            try Stream
                .filter { $0.activityId == activityId && $0.type == StreamType.time }
                .order(Stream.Columns.order.asc)
                .fetchAll(database)
        }
        .publisher(in: databaseAccessor)
        .eraseToAnyPublisher()
    }

    func observeSummaries(
        for activityId: Activity.ActivityId,
        filteringBy types: [StreamType],
        overTimeRange timeRange: Range<Int>? = nil
    ) -> AnyPublisher<[StreamSummary], Error> {
        ValueObservation.tracking { database in
            try Stream
                .select(
                    [
                        Stream.Columns.type,
                        average(Stream.Columns.value).forKey("averageIncludingZeros"),
                        SQL("AVG(NULLIF(value, 0))").forKey("averageExcludingZeros"),
                        min(Stream.Columns.value).forKey("min"),
                        max(Stream.Columns.value).forKey("max")
                    ]
                )
                .filter {
                    $0.activityId == activityId &&
                    types.contains($0.type) &&
                    (timeRange?.contains($0.order) ?? true)
                }
                .group(\.type)
                .asRequest(of: StreamSummary.self)
                .fetchAll(database)
        }
        .publisher(in: databaseAccessor)
        .eraseToAnyPublisher()
    }

    func observeStreams(
        for activityId: Activity.ActivityId,
        filteringBy types: [StreamType]
    ) -> AnyPublisher<ActivityStreamSummary, Error> {
        return ValueObservation.tracking { database in
            let streams = try Stream
                .filter { $0.activityId == activityId && types.contains($0.type) }
                .order { $0.order.asc }
                .asRequest(of: StreamPoint.self)
                .fetchAll(database)

            let ftpSummary = ActivityFtpSummary(
                activityFtp: try Activity
                    .filter { $0.id == activityId }
                    .select({ $0.ftp }, as: Double.self)
                    .fetchOne(database),
                activityFtpZones: try ActivityFtpZone
                    .filter { $0.activityId == activityId }
                    .order { $0.upperValue.asc }
                    .fetchAll(database)
            )

            return ActivityStreamSummary(
                activityFtpSummary: ftpSummary,
                streams: Dictionary(grouping: streams, by: \.type)
            )
        }
        .publisher(in: databaseAccessor)
        .eraseToAnyPublisher()
    }

    func getStreamTypes(for activityId: Activity.ActivityId) -> AnyPublisher<[StreamTypeLink], Error> {
        ValueObservation.tracking { database in
            try StreamTypeLink
                .filter { $0.activityId == activityId }
                .fetchAll(database)
        }
        .publisher(in: databaseAccessor)
        .eraseToAnyPublisher()
    }

}
