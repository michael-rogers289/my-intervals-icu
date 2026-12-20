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

    init?(summary: StreamSummary, timeSeriesType: TimeSeriesStreamType, usesMetricUnits: Bool) {

        let average = if timeSeriesType.removesZerosComputingAverage {
            timeSeriesType.measurement(at: summary.averageExcludingZeros, usesMetricUnits: usesMetricUnits)
        } else {
            timeSeriesType.measurement(at: summary.averageIncludingZeros, usesMetricUnits: usesMetricUnits)
        }
        let min = timeSeriesType.measurement(at: summary.min, usesMetricUnits: usesMetricUnits)
        let max = timeSeriesType.measurement(at: summary.max, usesMetricUnits: usesMetricUnits)
        self.average = average
        self.min = min
        self.max = max
    }
}
