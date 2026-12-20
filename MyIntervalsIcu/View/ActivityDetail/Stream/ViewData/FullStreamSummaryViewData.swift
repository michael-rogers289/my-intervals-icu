//
//  FullStreamSummaryViewData.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/2/26.
//

import Foundation

struct FullStreamSummaryViewData {
    private(set) var dataType: [ActivityDataType]
    private(set) var summaryViewData: [ActivityDataType: StreamSummaryViewData]
    private(set) var filteredSummaryViewData: [ActivityDataType: StreamSummaryViewData]

    init(
        dataTypes: [ActivityDataType] = [],
        summaryViewData: [ActivityDataType: StreamSummaryViewData] = [:],
        filteredSummaryViewData: [ActivityDataType: StreamSummaryViewData] = [:]
    ) {
        self.dataType = dataTypes
        self.summaryViewData = summaryViewData
        self.filteredSummaryViewData = filteredSummaryViewData
    }

    mutating func update(streamTypes: [ActivityDataType]) {
        self.dataType = streamTypes
    }

    mutating func update(summaryViewData: [ActivityDataType: StreamSummaryViewData]) {
        self.summaryViewData = summaryViewData
    }

    mutating func update(filteredSummaryViewData: [ActivityDataType: StreamSummaryViewData]) {
        self.filteredSummaryViewData = filteredSummaryViewData
    }
}
