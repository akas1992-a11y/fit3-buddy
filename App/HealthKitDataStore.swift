import Foundation
import Combine
import CoreLocation
import HealthKit

struct HealthRoute: Identifiable {
    let id: UUID
    let workoutType: String
    let workoutStartDate: Date
    let sourceName: String
    let coordinates: [CLLocationCoordinate2D]
}

struct HealthReading: Identifiable {
    let id: UUID
    let kind: String
    let value: Double
    let startDate: Date
    let endDate: Date
    let sourceName: String
    let sourceBundleIdentifier: String
    let detail: String?
    let correlationID: UUID?

    init(kind: String, value: Double, startDate: Date, endDate: Date, sourceName: String,
         sourceBundleIdentifier: String, detail: String? = nil, correlationID: UUID? = nil) {
        self.id = UUID()
        self.kind = kind
        self.value = value
        self.startDate = startDate
        self.endDate = endDate
        self.sourceName = sourceName
        self.sourceBundleIdentifier = sourceBundleIdentifier
        self.detail = detail
        self.correlationID = correlationID
    }
}

@MainActor
final class HealthDataStore: ObservableObject {
    @Published private(set) var readings: [HealthReading] = []
    @Published private(set) var routes: [HealthRoute] = []
    @Published private(set) var isAvailable = HKHealthStore.isHealthDataAvailable()
    @Published private(set) var isLoading = false
    @Published private(set) var lastSync: Date?
    @Published private(set) var status = "Apple Health is not connected."
    @Published private(set) var hasRequestedHealthAccess = UserDefaults.standard.bool(forKey: "healthkit.access.requested")

    private let store = HKHealthStore()

    func connectAndSync() {
        guard isAvailable else {
            status = "Apple Health is unavailable on this device."
            return
        }
        guard let readTypes = requestedTypes() else {
            status = "Some Apple Health data types are unavailable on this iPhone."
            return
        }
        isLoading = true
        status = "Waiting for Apple Health permission…"
        store.requestAuthorization(toShare: [], read: readTypes) { [weak self] _, error in
            Task { @MainActor in
                guard let self else { return }
                if let error {
                    self.isLoading = false
                    self.status = "Apple Health permission could not be requested: \(error.localizedDescription)"
                    return
                }
                self.hasRequestedHealthAccess = true
                UserDefaults.standard.set(true, forKey: "healthkit.access.requested")
                self.loadSamples()
            }
        }
    }

    func refreshIfRequested() {
        if hasRequestedHealthAccess { refresh() }
    }

    func refresh() {
        guard isAvailable else {
            status = "Apple Health is unavailable on this device."
            return
        }
        loadSamples()
    }

    func records(_ kind: String, since date: Date? = nil) -> [HealthReading] {
        let candidates = readings.filter { $0.kind == kind && (date == nil || $0.startDate >= date!) }
        guard !candidates.isEmpty else { return [] }
        let fit3 = candidates.filter {
            $0.sourceName.localizedCaseInsensitiveContains("fit3")
                || $0.sourceBundleIdentifier.localizedCaseInsensitiveContains("fit3")
        }
        let selected: [HealthReading]
        if !fit3.isEmpty {
            selected = fit3
        } else {
            let bySource = Dictionary(grouping: candidates, by: \.sourceBundleIdentifier)
            if bySource.count <= 1 {
                selected = candidates
            } else if let primarySource = bySource.max(by: { $0.value.count < $1.value.count })?.key {
                selected = candidates.filter { $0.sourceBundleIdentifier == primarySource }
            } else {
                selected = candidates
            }
        }
        return selected.sorted { $0.startDate < $1.startDate }
    }

    private func requestedTypes() -> Set<HKObjectType>? {
        let quantityIDs: [HKQuantityTypeIdentifier] = [
            .heartRate, .restingHeartRate, .oxygenSaturation, .stepCount,
            .distanceWalkingRunning, .activeEnergyBurned, .basalEnergyBurned,
            .appleExerciseTime, .flightsClimbed
        ]
        var types = Set<HKObjectType>()
        for identifier in quantityIDs {
            guard let type = HKObjectType.quantityType(forIdentifier: identifier) else { return nil }
            types.insert(type)
        }
        guard let sleep = HKObjectType.categoryType(forIdentifier: .sleepAnalysis) else { return nil }
        types.insert(sleep)
        types.insert(HKObjectType.workoutType())
        types.insert(HKSeriesType.workoutRoute())
        return types
    }

    private func loadSamples() {
        guard let readTypes = requestedTypes() else {
            isLoading = false
            status = "Apple Health data types are unavailable."
            return
        }
        isLoading = true
        status = "Syncing Apple Health records…"
        let start = Calendar.current.date(byAdding: .year, value: -1, to: Date()) ?? .distantPast
        let predicate = HKQuery.predicateForSamples(withStart: start, end: Date(), options: .strictStartDate)
        let lock = NSLock()
        var collected: [HealthReading] = []
        let group = DispatchGroup()

        for objectType in readTypes {
            guard let sampleType = objectType as? HKSampleType else { continue }
            group.enter()
            let query = HKSampleQuery(sampleType: sampleType, predicate: predicate, limit: 20_000,
                                      sortDescriptors: [NSSortDescriptor(key: HKSampleSortIdentifierStartDate, ascending: false)]) { _, samples, _ in
                let decoded = (samples ?? []).flatMap { Self.decode($0) }
                lock.lock()
                collected.append(contentsOf: decoded)
                lock.unlock()
                group.leave()
            }
            store.execute(query)
        }

        group.notify(queue: .main) { [weak self] in
            guard let self else { return }
            let sortedReadings = collected.sorted { $0.startDate < $1.startDate }
            self.loadRoutes(since: start) { [weak self] routes in
                Task { @MainActor in
                    guard let self else { return }
                    self.readings = sortedReadings
                    self.routes = routes
                    self.lastSync = Date()
                    self.isLoading = false
                    let sources = Set(self.readings.map(\.sourceName)).sorted()
                    if self.readings.isEmpty {
                        self.status = "No readable Apple Health records were found. Check Fit3 Bridge syncing and Health access."
                    } else {
                        self.status = "Found \(self.readings.count) records from: \(sources.joined(separator: ", "))."
                    }
                }
            }
        }
    }

    private func loadRoutes(since start: Date, completion: @escaping ([HealthRoute]) -> Void) {
        let predicate = HKQuery.predicateForSamples(withStart: start, end: Date(), options: .strictStartDate)
        let query = HKSampleQuery(sampleType: HKObjectType.workoutType(), predicate: predicate, limit: 500,
                                  sortDescriptors: [NSSortDescriptor(key: HKSampleSortIdentifierStartDate, ascending: false)]) { [weak self] _, samples, error in
            guard let self, error == nil else {
                DispatchQueue.main.async { completion([]) }
                return
            }
            let workouts = (samples ?? []).compactMap { $0 as? HKWorkout }
            guard !workouts.isEmpty else {
                DispatchQueue.main.async { completion([]) }
                return
            }
            let group = DispatchGroup()
            let lock = NSLock()
            var collected: [HealthRoute] = []
            guard let routeType = HKSeriesType.workoutRoute() as HKSampleType? else {
                DispatchQueue.main.async { completion([]) }
                return
            }
            for workout in workouts {
                group.enter()
                let routeSamplesQuery = HKAnchoredObjectQuery(type: routeType,
                                                              predicate: HKQuery.predicateForObjects(from: workout),
                                                              anchor: nil,
                                                              limit: HKObjectQueryNoLimit) { [weak self] _, objects, _, _, queryError in
                    guard let self, queryError == nil else {
                        group.leave()
                        return
                    }
                    let routeSamples = (objects ?? []).compactMap { $0 as? HKWorkoutRoute }
                    guard !routeSamples.isEmpty else {
                        group.leave()
                        return
                    }
                    let routeGroup = DispatchGroup()
                    for route in routeSamples {
                        routeGroup.enter()
                        let locationLock = NSLock()
                        var coordinates: [CLLocationCoordinate2D] = []
                        let routeQuery = HKWorkoutRouteQuery(route: route) { _, locations, done, routeError in
                            if let routeError {
                                _ = routeError
                                routeGroup.leave()
                                return
                            }
                            if let locations {
                                locationLock.lock()
                                coordinates.append(contentsOf: locations.map(\.coordinate).filter(CLLocationCoordinate2DIsValid))
                                locationLock.unlock()
                            }
                            guard done else { return }
                            locationLock.lock()
                            let points = coordinates
                            locationLock.unlock()
                            if points.count >= 2 {
                                let value = HealthRoute(id: route.uuid,
                                                        workoutType: workout.workoutActivityType.name,
                                                        workoutStartDate: workout.startDate,
                                                        sourceName: route.sourceRevision.source.name,
                                                        coordinates: points)
                                lock.lock()
                                collected.append(value)
                                lock.unlock()
                            }
                            routeGroup.leave()
                        }
                        self.store.execute(routeQuery)
                    }
                    routeGroup.notify(queue: .main) { group.leave() }
                }
                self.store.execute(routeSamplesQuery)
            }
            group.notify(queue: .main) {
                lock.lock()
                let result = collected.sorted { $0.workoutStartDate < $1.workoutStartDate }
                lock.unlock()
                completion(result)
            }
        }
        store.execute(query)
    }

    private nonisolated static func decode(_ sample: HKSample) -> [HealthReading] {
        let sourceName = sample.sourceRevision.source.name
        let bundle = sample.sourceRevision.source.bundleIdentifier
        if let quantity = sample as? HKQuantitySample {
            let id = quantity.quantityType.identifier
            let kind: String
            let unit: HKUnit
            switch id {
            case HKQuantityTypeIdentifier.heartRate.rawValue:
                kind = "heartRate"; unit = HKUnit.count().unitDivided(by: .minute())
            case HKQuantityTypeIdentifier.restingHeartRate.rawValue:
                kind = "restingHeartRate"; unit = HKUnit.count().unitDivided(by: .minute())
            case HKQuantityTypeIdentifier.oxygenSaturation.rawValue:
                kind = "oxygenSaturation"; unit = .percent()
            case HKQuantityTypeIdentifier.stepCount.rawValue:
                kind = "stepCount"; unit = .count()
            case HKQuantityTypeIdentifier.distanceWalkingRunning.rawValue:
                kind = "distanceWalkingRunning"; unit = .meterUnit(with: .kilo)
            case HKQuantityTypeIdentifier.activeEnergyBurned.rawValue:
                kind = "activeEnergyBurned"; unit = .kilocalorie()
            case HKQuantityTypeIdentifier.basalEnergyBurned.rawValue:
                kind = "basalEnergyBurned"; unit = .kilocalorie()
            case HKQuantityTypeIdentifier.appleExerciseTime.rawValue:
                kind = "appleExerciseTime"; unit = .minute()
            case HKQuantityTypeIdentifier.flightsClimbed.rawValue:
                kind = "flightsClimbed"; unit = .count()
            default: return []
            }
            var value = quantity.quantity.doubleValue(for: unit)
            if kind == "oxygenSaturation" { value *= 100 }
            return [HealthReading(kind: kind, value: value, startDate: sample.startDate, endDate: sample.endDate,
                                  sourceName: sourceName, sourceBundleIdentifier: bundle)]
        }
        if let category = sample as? HKCategorySample, category.categoryType.identifier == HKCategoryTypeIdentifier.sleepAnalysis.rawValue {
            let kind: String
            switch category.value {
            case HKCategoryValueSleepAnalysis.awake.rawValue: kind = "sleepAwake"
            case HKCategoryValueSleepAnalysis.asleepREM.rawValue: kind = "sleepREM"
            case HKCategoryValueSleepAnalysis.asleepCore.rawValue: kind = "sleepCore"
            case HKCategoryValueSleepAnalysis.asleepDeep.rawValue: kind = "sleepDeep"
            case HKCategoryValueSleepAnalysis.asleepUnspecified.rawValue: kind = "sleepUnspecified"
            case HKCategoryValueSleepAnalysis.inBed.rawValue: kind = "sleepInBed"
            default: return []
            }
            return [HealthReading(kind: kind, value: sample.endDate.timeIntervalSince(sample.startDate),
                                  startDate: sample.startDate, endDate: sample.endDate,
                                  sourceName: sourceName, sourceBundleIdentifier: bundle)]
        }
        if let workout = sample as? HKWorkout {
            var decoded = [HealthReading(kind: "workout", value: workout.duration, startDate: workout.startDate, endDate: workout.endDate,
                                         sourceName: sourceName, sourceBundleIdentifier: bundle,
                                         detail: workout.workoutActivityType.name, correlationID: workout.uuid)]
            if let distance = workout.totalDistance {
                decoded.append(HealthReading(kind: "workoutDistance",
                                             value: distance.doubleValue(for: .meterUnit(with: .kilo)),
                                             startDate: workout.startDate, endDate: workout.endDate,
                                             sourceName: sourceName, sourceBundleIdentifier: bundle,
                                             detail: workout.workoutActivityType.name, correlationID: workout.uuid))
            }
            return decoded
        }
        return []
    }
}

private extension HKWorkoutActivityType {
    var name: String {
        switch self {
        case .walking: return "Walking"
        case .running: return "Running"
        case .cycling: return "Cycling"
        case .swimming: return "Swimming"
        default: return "Workout"
        }
    }
}
