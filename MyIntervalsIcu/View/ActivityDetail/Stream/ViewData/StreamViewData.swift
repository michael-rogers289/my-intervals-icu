//
//  StreamViewData.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 10/4/26.
//

import SwiftUI

struct StreamViewData {

    struct Point: Equatable, Hashable {
        // swiftlint:disable:next identifier_name
        let x: Double
        // swiftlint:disable:next identifier_name
        let y: Double
    }

    @dynamicMemberLookup
    struct TimeSeries {

        enum ColorType {
            case solid(Color)
            case gradient([Gradient.Stop])
        }

        let dataType: ActivityDataType
        let colorType: ColorType
        let plottableData: [Point]
        let usesMetricUnits: Bool

        init(dataType: ActivityDataType, colorType: ColorType, plottableData: [Point], usesMetricUnits: Bool) {
            self.dataType = dataType
            self.colorType = colorType
            self.plottableData = plottableData
            self.usesMetricUnits = usesMetricUnits
        }

        init(dataType: ActivityDataType, plottableData: [Point], usesMetricUnits: Bool) {
            self.init(
                dataType: dataType,
                colorType: .solid(dataType.color),
                plottableData: plottableData,
                usesMetricUnits: usesMetricUnits
            )
        }

        subscript<T>(dynamicMember dynamicMember: KeyPath<ActivityDataType, T>) -> T {
            dataType[keyPath: dynamicMember]
        }

        func displayMeasurement(for value: Double) -> String {
            let measurement = dataType.measurement(at: value, usesMetricUnits: usesMetricUnits)
            return "\(measurement.measurement.formatted(measurement.getFormat(withFractionLength: 0)))"
        }
    }

    let timeSeries: [TimeSeries]

}
