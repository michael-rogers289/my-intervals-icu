//
//  ActivityListViewModel.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 9/23/26.
//

import Combine
import FactoryKit
import Foundation
import SwiftUI

@MainActor
@Observable
final class ActivityListViewModel {

    // MARK: Private Variables

    @ObservationIgnored
    private let activityRepository = Container.shared.activityRepository.resolve()

    @ObservationIgnored
    private let calendarRepository = Container.shared.calendarRepository.resolve()

    @ObservationIgnored
    private let viewLogger = Container.shared.viewLogger.resolve()

    @ObservationIgnored
    @Published
    private var currentMonth: DateInterval
    private var loadingNextActivityPage = false
    private let activityMapper = ActivityMapper()
    private var refreshTask: Task<Void, Never>?
    private var summaryChartTask: Task<Void, Never>?
    private var cancellables: Set<AnyCancellable> = []

    // MARK: Public Variables

    private(set) var activities: [ActivityListViewData] = []

    // MARK: Init

    init() {
        do {
            currentMonth = try calendarRepository.getRollingThirtyDaysFromNow()
        } catch {
            viewLogger.logError(message: "CalendarRepository unable to create date for current week \(error)")
            fatalError("Unable to create date for current week \(error)")
        }
    }

    // MARK: Public Methods

    func onViewAppeared() {
        Container.shared.detailActivityIdSelector.register { nil }
        refresh()
        cancellables.removeAll()
        $currentMonth.flatMap { [weak self] currentMonth -> AnyPublisher<[Activity], Error> in
            guard let self else {
                return Just([]).setFailureType(to: Error.self).eraseToAnyPublisher()
            }
            return activityRepository.getActivities(for: currentMonth)
        }.sink { [weak self] in
            self?.viewLogger.logError(message: "Error observing activities: \($0)")
        } onReceieveValue: { [weak self] activities in
            self?.getSummaryChartBars(for: activities)
        }
        .store(in: &cancellables)
    }

    func refreshActivitiesList() async {
        do {
            currentMonth = try calendarRepository.getRollingThirtyDaysFromNow()
            try await activityRepository.fetchActivitiesForDateRange(range: currentMonth)
        } catch let error as CalendarError {
            viewLogger.logError(
                message: "CalendarRepository unable to create date for current week \(error) while refreshing"
            )
        } catch {
            viewLogger.logError(message: "Error fetching activities: \(error)")
        }
    }

    func getNextPageOfActivities() {
        guard !loadingNextActivityPage else {
            viewLogger.logDebug(message: "Debounce next page of activities for \(currentMonth.start)")
            return
        }
        loadingNextActivityPage = true

        do {
            let currentMonth = DateInterval(
                start: try calendarRepository.getRollingThirtyDays(from: currentMonth.start).start,
                end: currentMonth.end
            )
            self.currentMonth = currentMonth
            Task { [weak self] in
                do {
                    try await self?.activityRepository.fetchActivitiesForDateRange(range: currentMonth)
                } catch {
                    self?.viewLogger.logError(message: "Error fetching activities next page: \(error)")
                }
                self?.loadingNextActivityPage = false
            }
        } catch {
            viewLogger.logError(message: "CalendarRepository unable to create date for current week \(error)")
            fatalError("Unable to create date for current week \(error)")
        }
    }

    // MARK: Private Methods

    private func refresh() {
        refreshTask = Task { [weak self] in
            defer {
                self?.refreshTask = nil
            }
            await self?.refreshActivitiesList()
        }
    }

    private func getSummaryChartBars(for activities: [Activity]) {
        summaryChartTask = Task { [weak self] in
            var charts: [String: [SummaryChartBar]] = [:]
            do {
                charts = try await self?.activityRepository.getGroupedSummaryChartBars(for: activities) ?? [:]
            } catch {
                self?.viewLogger.logError(message: "Error while getting charts: \(error)")
            }

            guard let self else { return }

            self.activities = Dictionary(grouping: activities) { activity in
                self.calendarRepository.startOfDay(on: activity.startDate)
            }
            .map { startDate, activities in
                ActivityListViewData(
                    activities: activities
                        .sorted { $0.startDate > $1.startDate }
                        .map { activity in
                            let bars = (charts[activity.id] ?? []).sorted { $0.xChartPosition < $1.xChartPosition }
                            let totalWidth: CGFloat = if let maxXPositionBar = bars.last {
                                CGFloat(maxXPositionBar.width + maxXPositionBar.xChartPosition)
                            } else {
                                1.0 // 1 to just avoid NAN with divide by zero
                            }

                            return ActivityListViewData.ActivityListSummary(
                                id: activity.id,
                                summaryInfoViewData: activityMapper.map(activity: activity),
                                summaryChartBars: bars.map {
                                    ActivityListViewData.SummaryBar(
                                        id: $0.id,
                                        widthPercentage: CGFloat($0.width) / totalWidth,
                                        heightPercentage: CGFloat($0.zone) / CGFloat($0.totalNumZones),
                                        zone: $0.zone
                                    )
                                }
                            )
                        },
                    activityDate: startDate
                )
            }
            .sorted { $0.activityDate > $1.activityDate }
        }

    }
}
