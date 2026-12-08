//
//  FullStreamSummaryViewData.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/2/26.
//

import Foundation

struct FullStreamSummaryViewData {
    private(set) var streamTypes: [TimeSeriesStreamType]
    private(set) var summaryViewData: [TimeSeriesStreamType: StreamSummaryViewData]
    private(set) var filteredSummaryViewData: [TimeSeriesStreamType: StreamSummaryViewData]

    init(
        streamTypes: [TimeSeriesStreamType] = [],
        summaryViewData: [TimeSeriesStreamType: StreamSummaryViewData] = [:],
        filteredSummaryViewData: [TimeSeriesStreamType: StreamSummaryViewData] = [:]
    ) {
        self.streamTypes = streamTypes
        self.summaryViewData = summaryViewData
        self.filteredSummaryViewData = filteredSummaryViewData
    }

    mutating func update(streamTypes: [TimeSeriesStreamType]) {
        self.streamTypes = streamTypes
    }

    mutating func update(summaryViewData: [TimeSeriesStreamType: StreamSummaryViewData]) {
        self.summaryViewData = summaryViewData
    }

    mutating func update(filteredSummaryViewData: [TimeSeriesStreamType: StreamSummaryViewData]) {
        self.filteredSummaryViewData = filteredSummaryViewData
    }
}
