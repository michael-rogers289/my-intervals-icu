//
//  StreamSummaryViewData.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 10/9/26.
//

import Foundation

struct StreamSummaryViewData {
    let min: ActivityMeasurement
    let average: ActivityMeasurement
    let max: ActivityMeasurement

    init(
        min: ActivityMeasurement,
        average: ActivityMeasurement,
        max: ActivityMeasurement
    ) {
        self.average = average
        self.min = min
        self.max = max
    }

    init?(summary: StreamSummary, timeSeriesType: TimeSeriesStreamType) {

        let average = if timeSeriesType.removesZerosComputingAverage {
            timeSeriesType.measurementType(for: summary.averageExcludingZeros)
        } else {
            timeSeriesType.measurementType(for: summary.averageIncludingZeros)
        }
        let min = timeSeriesType.measurementType(for: summary.min)
        let max = timeSeriesType.measurementType(for: summary.max)
        self.average = average
        self.min = min
        self.max = max
    }
}
