//
//  DefaultStorageRepository.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/14/26.
//

import Combine
import Foundation

final class DefaultStorageRepository {

    private var defaults: DefaultStorage
    let usesMetricActivityMeasurement: AnyPublisher<Bool, Never>

    init(defaults: DefaultStorage) {
        self.defaults = defaults
        self.usesMetricActivityMeasurement = defaults.usesMetricActivityMeasurementPublished
    }

    func setUsesMetric(_ usesMetric: Bool) {
        defaults.usesMetricActivityMeasurement = usesMetric
    }

}
