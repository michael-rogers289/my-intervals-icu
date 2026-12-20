//
//  DefaultStorage.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/13/26.
//

import Combine
import Foundation

protocol DefaultStorage {
    func object(forKey key: String) -> Any?
    func set(_ object: Any?, forKey key: String)
    var usesMetricActivityMeasurement: Bool { get set }
    var usesMetricActivityMeasurementPublished: AnyPublisher<Bool, Never> { get }
}

extension UserDefaults: DefaultStorage {

    @objc var usesMetricActivityMeasurement: Bool {
        get {
            bool(forKey: "uses_metric_activity_measurement")
        }
        set {
            set(newValue, forKey: "uses_metric_activity_measurement")
        }
    }

    var usesMetricActivityMeasurementPublished: AnyPublisher<Bool, Never> {
        publisher(for: \.usesMetricActivityMeasurement).eraseToAnyPublisher()
    }
}
