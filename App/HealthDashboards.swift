import SwiftUI
import Charts
import MapKit

enum HealthDashboard: String, CaseIterable, Identifiable {
    case heart, oxygenStress, sleep, fitness, movement, overall
    var id: String { rawValue }

    var title: String {
        switch self {
        case .heart: return "Heart Health"
        case .oxygenStress: return "Blood Oxygen & Stress"
        case .sleep: return "Sleep Analysis"
        case .fitness: return "Fitness & Activity"
        case .movement: return "Movement & Sensors"
        case .overall: return "Overall Health"
        }
    }

    var subtitle: String {
        switch self {
        case .heart: return "Heart-rate readings from your Fit3"
        case .oxygenStress: return "Oxygen and stress measurements"
        case .sleep: return "Sleep timing and stages"
        case .fitness: return "Steps, activity and workouts"
        case .movement: return "Movement and phone sensors"
        case .overall: return "A summary of available readings"
        }
    }

    var symbol: String {
        switch self {
        case .heart: return "heart.fill"
        case .oxygenStress: return "lungs.fill"
        case .sleep: return "moon.zzz.fill"
        case .fitness: return "figure.walk"
        case .movement: return "figure.mixed.cardio"
        case .overall: return "chart.bar.xaxis"
        }
    }

    var metrics: [HealthMetric] {
        switch self {
        case .heart:
            return [
                .init(id: "hr.current", name: "Current heart rate", unit: "BPM"),
                .init(id: "hr.resting", name: "Resting heart rate", unit: "BPM"),
                .init(id: "hr.minimum", name: "Minimum heart rate", unit: "BPM"),
                .init(id: "hr.maximum", name: "Maximum heart rate", unit: "BPM"),
                .init(id: "hr.average", name: "Average heart rate", unit: "BPM"),
                .init(id: "hr.history", name: "Continuous heart-rate history", unit: "readings"),
                .init(id: "hr.highAlerts", name: "High heart-rate alerts", unit: "events"),
                .init(id: "hr.lowAlerts", name: "Low heart-rate alerts", unit: "events"),
                .init(id: "hr.workout", name: "Heart rate during workouts", unit: "BPM"),
                .init(id: "hr.trends", name: "Daily, weekly and monthly trends", unit: "")
            ]
        case .oxygenStress:
            return [
                .init(id: "spo2.current", name: "Latest blood oxygen", unit: "%"),
                .init(id: "spo2.minimum", name: "Minimum SpO₂", unit: "%"),
                .init(id: "spo2.maximum", name: "Maximum SpO₂", unit: "%"),
                .init(id: "spo2.average", name: "Average SpO₂", unit: "%"),
                .init(id: "spo2.overnight", name: "Overnight SpO₂ readings", unit: "%"),
                .init(id: "spo2.trends", name: "SpO₂ historical trends", unit: ""),
                .init(id: "stress.current", name: "Stress level", unit: ""),
                .init(id: "stress.daily", name: "Daily stress history", unit: ""),
                .init(id: "stress.weekly", name: "Weekly stress comparison", unit: ""),
                .init(id: "stress.breathing", name: "Breathing exercise history", unit: "")
            ]
        case .sleep:
            return [
                .init(id: "sleep.duration", name: "Total sleep duration", unit: "hours"),
                .init(id: "sleep.asleep", name: "Time asleep", unit: "hours"),
                .init(id: "sleep.awake", name: "Awake duration", unit: "minutes"),
                .init(id: "sleep.rem", name: "REM sleep", unit: "minutes"),
                .init(id: "sleep.light", name: "Light sleep", unit: "minutes"),
                .init(id: "sleep.deep", name: "Deep sleep", unit: "minutes"),
                .init(id: "sleep.start", name: "Sleep start time", unit: ""),
                .init(id: "sleep.wake", name: "Wake-up time", unit: ""),
                .init(id: "sleep.score", name: "Sleep score", unit: ""),
                .init(id: "sleep.consistency", name: "Sleep consistency", unit: ""),
                .init(id: "sleep.hr", name: "Overnight heart rate", unit: "BPM"),
                .init(id: "sleep.spo2", name: "Overnight SpO₂", unit: "%"),
                .init(id: "sleep.snoring", name: "Snoring information", unit: ""),
                .init(id: "sleep.history", name: "Sleep history", unit: "")
            ]
        case .fitness:
            return [
                .init(id: "activity.steps", name: "Total steps", unit: "steps"),
                .init(id: "activity.distance", name: "Walking distance", unit: "km"),
                .init(id: "activity.calories", name: "Calories burned", unit: "kcal"),
                .init(id: "activity.activeCalories", name: "Active calories", unit: "kcal"),
                .init(id: "activity.totalCalories", name: "Total calories", unit: "kcal"),
                .init(id: "activity.minutes", name: "Active minutes", unit: "min"),
                .init(id: "activity.floors", name: "Floors climbed", unit: "floors"),
                .init(id: "activity.progress", name: "Daily activity progress", unit: ""),
                .init(id: "workout.walk", name: "Walking workouts", unit: ""),
                .init(id: "workout.run", name: "Running workouts", unit: ""),
                .init(id: "workout.cycle", name: "Cycling workouts", unit: ""),
                .init(id: "workout.swim", name: "Swimming workouts", unit: ""),
                .init(id: "workout.other", name: "Other workout sessions", unit: ""),
                .init(id: "workout.duration", name: "Workout duration", unit: "min"),
                .init(id: "workout.distance", name: "Workout distance", unit: "km"),
                .init(id: "workout.pace", name: "Workout pace", unit: "min/km"),
                .init(id: "workout.speed", name: "Workout speed", unit: "km/h"),
                .init(id: "workout.hr", name: "Workout heart rate", unit: "BPM")
            ]
        case .movement:
            return [
                .init(id: "sensor.accel", name: "Accelerometer data", unit: ""),
                .init(id: "sensor.gyro", name: "Gyroscope data", unit: ""),
                .init(id: "sensor.barometer", name: "Barometer readings", unit: ""),
                .init(id: "sensor.elevation", name: "Floor / elevation", unit: ""),
                .init(id: "sensor.falls", name: "Fall detection events", unit: ""),
                .init(id: "sensor.autoWorkout", name: "Automatic workout detection", unit: ""),
                .init(id: "sensor.sedentary", name: "Sedentary reminders", unit: ""),
                .init(id: "sensor.history", name: "Movement history", unit: ""),
                .init(id: "sensor.recognition", name: "Activity recognition events", unit: ""),
                .init(id: "sensor.gps", name: "Phone GPS workout routes", unit: "")
            ]
        case .overall:
            return [
                .init(id: "overall.summary", name: "Daily health summary", unit: ""),
                .init(id: "hr.average", name: "Heart-rate summary", unit: "BPM"),
                .init(id: "spo2.current", name: "SpO₂ summary", unit: "%"),
                .init(id: "stress.current", name: "Stress summary", unit: ""),
                .init(id: "sleep.score", name: "Sleep score", unit: ""),
                .init(id: "sleep.duration", name: "Sleep duration", unit: "hours"),
                .init(id: "activity.steps", name: "Daily steps", unit: "steps"),
                .init(id: "activity.calories", name: "Calories burned", unit: "kcal"),
                .init(id: "activity.minutes", name: "Active minutes", unit: "min"),
                .init(id: "workout.other", name: "Workout summary", unit: ""),
                .init(id: "overall.weekly", name: "Weekly health trends", unit: ""),
                .init(id: "overall.monthly", name: "Monthly health trends", unit: ""),
                .init(id: "overall.records", name: "Personal records", unit: ""),
                .init(id: "overall.consistency", name: "Activity consistency", unit: ""),
                .init(id: "overall.suggestions", name: "Wellness suggestions", unit: "")
            ]
        }
    }
}

struct HealthMetric: Identifiable {
    let id: String
    let name: String
    let unit: String
}

private enum HealthRange: String, CaseIterable, Identifiable {
    case day = "Day"
    case week = "Week"
    case month = "Month"
    case year = "Year"
    var id: String { rawValue }
    var days: Int {
        switch self { case .day: return 1; case .week: return 7; case .month: return 30; case .year: return 365 }
    }
}

struct HealthDashboardDetailView: View {
    let dashboard: HealthDashboard
    @EnvironmentObject private var band: BandManager
    @EnvironmentObject private var healthData: HealthDataStore
    @State private var range: HealthRange = .day
    @State private var selectedMetric: HealthMetric?

    private var readings: [BandHeartRateSample] {
        let cutoff = Calendar.current.date(byAdding: .day, value: -range.days, to: Date()) ?? .distantPast
        return band.heartRateHistory.filter { $0.date >= cutoff }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(dashboard.subtitle)
                    .font(.body)
                    .foregroundStyle(.secondary)
                VStack(alignment: .leading, spacing: 10) {
                    Text(healthData.status)
                        .font(.callout)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                    Button {
                        if healthData.lastSync == nil { healthData.connectAndSync() }
                        else { healthData.refresh() }
                    } label: {
                        Label(healthData.isLoading ? "Syncing…" : (healthData.lastSync == nil ? "Connect Apple Health" : "Refresh Apple Health"),
                              systemImage: healthData.isLoading ? "arrow.triangle.2.circlepath" : "heart.text.square")
                            .font(.body.weight(.semibold))
                    }
                    .disabled(healthData.isLoading || !healthData.isAvailable)
                }
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 16))
                Picker("Date range", selection: $range) {
                    ForEach(HealthRange.allCases) { Text($0.rawValue).tag($0) }
                }
                .pickerStyle(.segmented)

                if dashboard == .heart && readings.isEmpty {
                    Label("Data unavailable", systemImage: "waveform.path.ecg")
                        .font(.headline)
                        .padding(14)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 16))
                    Text("Fit3 Buddy has not received a heart-rate measurement from the band in this date range. It does not fill gaps with estimated values.")
                        .font(.callout)
                        .foregroundStyle(.secondary)
                }

                LazyVStack(spacing: 10) {
                    ForEach(dashboard.metrics) { metric in
                        Button { selectedMetric = metric } label: {
                            metricCard(metric)
                        }
                        .buttonStyle(.plain)
                        .accessibilityHint("Opens the metric details and available history.")
                    }
                }
            }
            .padding(16)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle(dashboard.title)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(item: $selectedMetric) { metric in
            NavigationStack {
                HealthMetricDetailView(metric: metric, samples: readings, healthReadings: healthRecords(for: metric),
                                       routes: matchingRoutes, latest: band.liveHeartRateBPM,
                                       lastUpdated: band.heartRateLastUpdated, healthLastSync: healthData.lastSync)
                    .navigationTitle(metric.name)
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar { ToolbarItem(placement: .topBarTrailing) { Button("Done") { selectedMetric = nil } } }
            }
        }
    }

    @ViewBuilder
    private func metricCard(_ metric: HealthMetric) -> some View {
        let presentation = presentation(for: metric)
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .firstTextBaseline) {
                Text(metric.name).font(.headline).foregroundStyle(.primary)
                Spacer()
                Image(systemName: "chevron.right").font(.caption.weight(.bold)).foregroundStyle(.tertiary)
            }
            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Text(presentation.value).font(.title2.bold()).foregroundStyle(presentation.available ? Color.primary : Color.secondary)
                if !metric.unit.isEmpty && presentation.available && !presentation.value.contains(metric.unit) { Text(metric.unit).font(.subheadline).foregroundStyle(.secondary) }
            }
            Text("Source: \(presentation.source)")
                .font(.caption)
                .foregroundStyle(.secondary)
            Text("Measurement time: \(presentation.timestamp)")
                .font(.caption)
                .foregroundStyle(.secondary)
            Text("Last sync: \((healthData.lastSync ?? band.heartRateLastUpdated)?.formatted(date: .abbreviated, time: .shortened) ?? "Not synced")")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private var matchingRoutes: [HealthRoute] {
        let cutoff = Calendar.current.date(byAdding: .day, value: -range.days, to: Date()) ?? .distantPast
        return healthData.routes.filter { $0.workoutStartDate >= cutoff }
    }

    private var sleepStageRecords: [HealthReading] {
        healthData.readings.filter {
            ["sleepREM", "sleepCore", "sleepDeep", "sleepAwake", "sleepUnspecified"].contains($0.kind)
        }
    }

    private func sleepSessions(since cutoff: Date) -> [[HealthReading]] {
        let stages = sleepStageRecords.filter { $0.startDate >= cutoff }
        let grouped = Dictionary(grouping: stages) { reading -> String in
            let hour = Calendar.current.component(.hour, from: reading.startDate)
            let sessionDay = hour < 12
                ? (Calendar.current.date(byAdding: .day, value: -1, to: reading.startDate) ?? reading.startDate)
                : reading.startDate
            let day = Calendar.current.startOfDay(for: sessionDay).timeIntervalSince1970
            return "\(reading.sourceBundleIdentifier)|\(day)"
        }
        return grouped.values.map { $0.sorted { $0.startDate < $1.startDate } }
    }

    private func sleepCorrelatedRecords(kind: String, since cutoff: Date) -> [HealthReading] {
        let targets = healthData.readings.filter { $0.kind == kind && $0.startDate >= cutoff }
        let sessions = sleepSessions(since: cutoff)
        return targets.filter { target in
            sessions.contains { session in
                guard let first = session.first, first.sourceBundleIdentifier == target.sourceBundleIdentifier,
                      let start = session.map(\.startDate).min(), let end = session.map(\.endDate).max() else { return false }
                return target.startDate >= start && target.endDate <= end
            }
        }.sorted { $0.startDate < $1.startDate }
    }

    private func workoutCorrelatedHeartRates(since cutoff: Date) -> [HealthReading] {
        let workouts = healthData.readings.filter { $0.kind == "workout" && $0.startDate >= cutoff }
        let rates = healthData.readings.filter { $0.kind == "heartRate" && $0.startDate >= cutoff }
        return rates.filter { rate in
            workouts.contains { workout in
                rate.sourceBundleIdentifier == workout.sourceBundleIdentifier
                    && rate.startDate >= workout.startDate && rate.endDate <= workout.endDate
            }
        }.sorted { $0.startDate < $1.startDate }
    }

    private func workoutDerivedRecords(metricID: String, since cutoff: Date) -> [HealthReading] {
        let workouts = healthData.readings.filter { $0.kind == "workout" && $0.startDate >= cutoff }
        let distances = healthData.readings.filter { $0.kind == "workoutDistance" && $0.startDate >= cutoff }
        return workouts.compactMap { workout in
            guard let id = workout.correlationID,
                  let distance = distances.first(where: { $0.correlationID == id && $0.sourceBundleIdentifier == workout.sourceBundleIdentifier }),
                  workout.value > 0, distance.value > 0 else { return nil }
            let value = metricID == "workout.pace"
                ? workout.value / 60 / distance.value
                : distance.value / (workout.value / 3600)
            return HealthReading(kind: metricID, value: value, startDate: workout.startDate, endDate: workout.endDate,
                                 sourceName: workout.sourceName, sourceBundleIdentifier: workout.sourceBundleIdentifier,
                                 detail: workout.detail, correlationID: id)
        }.sorted { $0.startDate < $1.startDate }
    }

    private func healthRecords(for metric: HealthMetric) -> [HealthReading] {
        let cutoff = metric.id == "activity.progress"
            ? Calendar.current.startOfDay(for: Date())
            : (Calendar.current.date(byAdding: .day, value: -range.days, to: Date()) ?? .distantPast)
        if metric.id == "workout.pace" || metric.id == "workout.speed" {
            return workoutDerivedRecords(metricID: metric.id, since: cutoff)
        }
        if metric.id == "workout.distance" {
            return healthData.records("workoutDistance", since: cutoff)
        }
        if metric.id == "sleep.spo2" || metric.id == "spo2.overnight" {
            return sleepCorrelatedRecords(kind: "oxygenSaturation", since: cutoff)
        }
        if metric.id == "sleep.hr" {
            return sleepCorrelatedRecords(kind: "heartRate", since: cutoff)
        }
        if metric.id == "hr.workout" || metric.id == "workout.hr" {
            return workoutCorrelatedHeartRates(since: cutoff)
        }
        let kind: String?
        switch metric.id {
        case "hr.resting": kind = "restingHeartRate"
        case "hr.current", "hr.minimum", "hr.maximum", "hr.average", "hr.history", "hr.trends": kind = "heartRate"
        case "spo2.current", "spo2.minimum", "spo2.maximum", "spo2.average", "spo2.trends": kind = "oxygenSaturation"
        case "sleep.duration", "sleep.asleep", "sleep.start", "sleep.wake", "sleep.history", "sleep.consistency": kind = "sleepREM"
        case "sleep.awake": kind = "sleepAwake"
        case "sleep.rem": kind = "sleepREM"
        case "sleep.light": kind = "sleepCore"
        case "sleep.deep": kind = "sleepDeep"
        case "activity.steps", "activity.progress", "overall.summary", "overall.weekly", "overall.monthly", "overall.records", "overall.consistency", "overall.suggestions": kind = "stepCount"
        case "activity.distance": kind = "distanceWalkingRunning"
        case "activity.calories", "activity.totalCalories": kind = "basalEnergyBurned"
        case "activity.activeCalories": kind = "activeEnergyBurned"
        case "activity.minutes": kind = "appleExerciseTime"
        case "activity.floors", "sensor.elevation": kind = "flightsClimbed"
        case "workout.walk", "workout.run", "workout.cycle", "workout.swim", "workout.other", "workout.duration": kind = "workout"
        default: kind = nil
        }
        guard let kind else { return [] }
        if metric.id.hasPrefix("sleep.") {
            return sleepStageRecords.filter { $0.startDate >= cutoff }.sorted { $0.startDate < $1.startDate }
        }
        return healthData.records(kind, since: cutoff)
    }

    private func presentation(for metric: HealthMetric) -> MetricPresentation {
        if metric.id == "sensor.gps" {
            guard let latest = matchingRoutes.last else {
                return .init(value: "Data unavailable", source: "No Apple Health workout routes found",
                             timestamp: healthData.lastSync?.formatted(date: .abbreviated, time: .shortened) ?? "Not synced", available: false)
            }
            let sources = Set(matchingRoutes.map(\.sourceName)).sorted()
            return .init(value: "\(matchingRoutes.count) recorded routes",
                         source: sources.joined(separator: ", "),
                         timestamp: latest.workoutStartDate.formatted(date: .abbreviated, time: .shortened), available: true)
        }
        if metric.id.hasPrefix("overall.") { return overallPresentation(for: metric) }
        let bandSamples = readings
        if metric.id == "hr.current", let latest = band.liveHeartRateBPM,
           let date = band.heartRateLastUpdated, Date().timeIntervalSince(date) <= 120 {
            return .init(value: "\(latest)", source: "Galaxy Fit3 • Bluetooth heart-rate measurement",
                         timestamp: date.formatted(date: .abbreviated, time: .shortened), available: true)
        }
        let records = healthRecords(for: metric)
        if metric.id == "hr.current" || metric.id == "hr.resting" {
            if let latest = records.last {
                return readingPresentation(latest, value: "\(Int(latest.value.rounded()))", unit: "BPM")
            }
        }
        if ["hr.minimum", "hr.maximum", "hr.average", "hr.history", "hr.trends"].contains(metric.id) {
            let values = bandSamples.map(\.bpm).map(Double.init) + healthRecords(for: .init(id: "hr.history", name: "", unit: "")).map(\.value)
            if !values.isEmpty {
                let value: String
                switch metric.id {
                case "hr.minimum": value = "\(Int(values.min()!.rounded()))"
                case "hr.maximum": value = "\(Int(values.max()!.rounded()))"
                case "hr.average": value = "\(Int((values.reduce(0, +) / Double(values.count)).rounded()))"
                default: value = "\(values.count) readings"
                }
                let latestDate = healthData.readings.filter { $0.kind == "heartRate" }.last?.startDate ?? band.heartRateLastUpdated
                return .init(value: value, source: bandSamples.isEmpty ? sourceLabel(healthData.readings.filter { $0.kind == "heartRate" }) : "Galaxy Fit3 Bluetooth / Apple Health records",
                             timestamp: latestDate?.formatted(date: .abbreviated, time: .shortened) ?? "Unavailable", available: true)
            }
        }
        if metric.id.hasPrefix("spo2."), !records.isEmpty {
            let values = records.map(\.value)
            let value: String
            switch metric.id {
            case "spo2.minimum": value = "\(Int(values.min()!.rounded()))"
            case "spo2.maximum": value = "\(Int(values.max()!.rounded()))"
            case "spo2.average": value = "\(Int((values.reduce(0, +) / Double(values.count)).rounded()))"
            default: value = "\(Int(records.last!.value.rounded()))"
            }
            return readingPresentation(records.last!, value: value, unit: "%")
        }
        if metric.id.hasPrefix("sleep.") {
            let sleep = sleepStageRecords.filter { $0.startDate >= (Calendar.current.date(byAdding: .day, value: -range.days, to: Date()) ?? .distantPast) }
            let sessions = sleepSessions(since: Calendar.current.date(byAdding: .day, value: -range.days, to: Date()) ?? .distantPast)
            if !sleep.isEmpty {
                let relevant: [HealthReading]
                switch metric.id {
                case "sleep.awake": relevant = sleep.filter { $0.kind == "sleepAwake" }
                case "sleep.rem": relevant = sleep.filter { $0.kind == "sleepREM" }
                case "sleep.light": relevant = sleep.filter { $0.kind == "sleepCore" }
                case "sleep.deep": relevant = sleep.filter { $0.kind == "sleepDeep" }
                case "sleep.consistency":
                    let starts = sessions.compactMap { session in session.min(by: { $0.startDate < $1.startDate })?.startDate }
                    guard starts.count >= 2 else {
                        return .init(value: "Data unavailable", source: "At least two recorded nights are needed", timestamp: "Unavailable", available: false)
                    }
                    let seconds = starts.map { (Calendar.current.component(.hour, from: $0) * 3600 + Calendar.current.component(.minute, from: $0) * 60 + Calendar.current.component(.second, from: $0) - 12 * 3600 + 24 * 3600) % (24 * 3600) }.sorted()
                    let median = seconds[seconds.count / 2]
                    let deviation = seconds.map { Double(abs($0 - median)) }.reduce(0, +) / Double(seconds.count) / 60
                    return .init(value: "Bedtime varied by about \(Int(deviation.rounded())) min across \(starts.count) nights",
                                 source: sourceLabel(sleep), timestamp: sleep.max(by: { $0.endDate < $1.endDate })?.endDate.formatted(date: .abbreviated, time: .shortened) ?? "Unavailable", available: true)
                case "sleep.start":
                    guard let latestSession = sessions.max(by: { ($0.map(\.endDate).max() ?? .distantPast) < ($1.map(\.endDate).max() ?? .distantPast) }),
                          let first = latestSession.min(by: { $0.startDate < $1.startDate }) else { return .init(value: "Data unavailable", source: "No verified sleep session", timestamp: "Unavailable", available: false) }
                    return readingPresentation(first, value: first.startDate.formatted(date: .abbreviated, time: .shortened), unit: "")
                case "sleep.wake":
                    guard let latestSession = sessions.max(by: { ($0.map(\.endDate).max() ?? .distantPast) < ($1.map(\.endDate).max() ?? .distantPast) }),
                          let last = latestSession.max(by: { $0.endDate < $1.endDate }) else { return .init(value: "Data unavailable", source: "No verified sleep session", timestamp: "Unavailable", available: false) }
                    return readingPresentation(last, value: last.endDate.formatted(date: .abbreviated, time: .shortened), unit: "")
                default: relevant = sleep.filter { $0.kind != "sleepAwake" }
                }
                let totalSeconds = relevant.reduce(0) { $0 + $1.value }
                let value: String
                if metric.id == "sleep.history" {
                    value = "\(sessions.count) nights"
                } else if metric.id == "sleep.duration" || metric.id == "sleep.asleep" {
                    value = String(format: "%.1f", totalSeconds / 3600)
                } else {
                    value = "\(Int((totalSeconds / 60).rounded()))"
                }
                return .init(value: value, source: sourceLabel(sleep), timestamp: (sleep.max(by: { $0.endDate < $1.endDate })?.endDate ?? Date()).formatted(date: .abbreviated, time: .shortened), available: true)
            }
        }
        if metric.id == "workout.pace" || metric.id == "workout.speed" {
            if let latest = records.last {
                let value = String(format: "%.1f", latest.value)
                return readingPresentation(latest, value: value, unit: "")
            }
        }
        if metric.id == "hr.workout" || metric.id == "workout.hr" {
            if !records.isEmpty {
                let average = records.reduce(0) { $0 + $1.value } / Double(records.count)
                return readingPresentation(records.last!, value: "\(Int(average.rounded()))", unit: "")
            }
        }
        if metric.id == "workout.distance", !records.isEmpty {
            let kilometers = records.reduce(0) { $0 + $1.value }
            return readingPresentation(records.last!, value: String(format: "%.2f", kilometers), unit: "")
        }
        if metric.id == "activity.totalCalories" || metric.id == "activity.calories" {
            let active = healthData.records("activeEnergyBurned", since: Calendar.current.date(byAdding: .day, value: -range.days, to: Date()) ?? .distantPast)
            let basal = healthData.records("basalEnergyBurned", since: Calendar.current.date(byAdding: .day, value: -range.days, to: Date()) ?? .distantPast)
            if !active.isEmpty || !basal.isEmpty {
                let all = active + basal
                let total = all.reduce(0) { $0 + $1.value }
                return .init(value: "\(Int(total.rounded()))", source: sourceLabel(all),
                             timestamp: all.map(\.endDate).max()?.formatted(date: .abbreviated, time: .shortened) ?? "Unavailable", available: true)
            }
        }
        if metric.id == "activity.steps" || metric.id == "activity.distance" || metric.id.hasPrefix("activity.") {
            if !records.isEmpty {
                let value: String
                switch metric.id {
                case "activity.steps": value = "\(Int(records.reduce(0) { $0 + $1.value }.rounded()))"
                case "activity.distance": value = String(format: "%.2f", records.reduce(0) { $0 + $1.value })
                case "activity.calories", "activity.activeCalories": value = "\(Int(records.reduce(0) { $0 + $1.value }.rounded()))"
                case "activity.totalCalories": value = "\(Int(records.reduce(0) { $0 + $1.value }.rounded()))"
                case "activity.minutes": value = "\(Int(records.reduce(0) { $0 + $1.value }.rounded()))"
                case "activity.floors": value = "\(Int(records.reduce(0) { $0 + $1.value }.rounded()))"
                case "activity.progress": value = "\(Int(records.reduce(0) { $0 + $1.value }.rounded())) steps recorded; no goal set"
                default: value = "\(Int(records.last!.value.rounded()))"
                }
                return .init(value: value, source: sourceLabel(records), timestamp: records.last!.endDate.formatted(date: .abbreviated, time: .shortened), available: true)
            }
        }
        if metric.id.hasPrefix("workout."), !records.isEmpty {
            let matching: [HealthReading]
            switch metric.id {
            case "workout.walk": matching = records.filter { $0.detail == "Walking" }
            case "workout.run": matching = records.filter { $0.detail == "Running" }
            case "workout.cycle": matching = records.filter { $0.detail == "Cycling" }
            case "workout.swim": matching = records.filter { $0.detail == "Swimming" }
            default: matching = records
            }
            if let latest = matching.last {
                let value: String
                if metric.id == "workout.duration" {
                    value = "\(Int((latest.value / 60).rounded()))"
                } else {
                    value = "\(matching.count) workouts"
                }
                return readingPresentation(latest, value: value, unit: "")
            }
        }
        if ["hr.minimum", "hr.maximum", "hr.average", "hr.history", "hr.trends"].contains(metric.id), !bandSamples.isEmpty {
            let values = bandSamples.map(\.bpm)
            let value = metric.id == "hr.minimum" ? "\(values.min()!)" : metric.id == "hr.maximum" ? "\(values.max()!)" : metric.id == "hr.average" ? "\(Int((Double(values.reduce(0, +)) / Double(values.count)).rounded()))" : "\(values.count) readings"
            return .init(value: value, source: "Galaxy Fit3 Bluetooth readings recorded by Fit3 Buddy", timestamp: band.heartRateLastUpdated?.formatted(date: .abbreviated, time: .shortened) ?? "Unavailable", available: true)
        }
        return .init(value: "Data unavailable", source: "No verified Apple Health or Fit3 reading found",
                     timestamp: healthData.lastSync?.formatted(date: .abbreviated, time: .shortened) ?? "Not synced", available: false)
    }

    private func overallPresentation(for metric: HealthMetric) -> MetricPresentation {
        let now = Date()
        let dayStart = Calendar.current.startOfDay(for: now)
        let stepRecords = healthData.records("stepCount", since: Calendar.current.date(byAdding: .year, value: -1, to: now) ?? .distantPast)
        let workoutRecords = healthData.records("workout", since: Calendar.current.date(byAdding: .year, value: -1, to: now) ?? .distantPast)
        let stepToday = stepRecords.filter { $0.startDate >= dayStart }.reduce(0) { $0 + $1.value }
        let sleepToday = sleepStageRecords.filter {
            $0.startDate >= (Calendar.current.date(byAdding: .hour, value: -24, to: now) ?? .distantPast)
                && $0.kind != "sleepAwake"
        }.reduce(0) { $0 + $1.value }
        let heart = healthData.records("heartRate", since: dayStart)
        let oxygen = healthData.records("oxygenSaturation", since: dayStart)
        let summaryRecords = stepRecords + workoutRecords + sleepStageRecords + heart + oxygen
        let source = sourceLabel(summaryRecords)
        let syncTime = healthData.lastSync?.formatted(date: .abbreviated, time: .shortened) ?? "Unavailable"

        switch metric.id {
        case "overall.summary":
            guard !stepRecords.isEmpty || !workoutRecords.isEmpty || !sleepStageRecords.isEmpty || !heart.isEmpty || !oxygen.isEmpty else {
                return .init(value: "Data unavailable", source: "No verified records found", timestamp: syncTime, available: false)
            }
            var items: [String] = []
            if !stepRecords.isEmpty { items.append("\(Int(stepToday.rounded())) steps today") }
            if !workoutRecords.isEmpty { items.append("\(workoutRecords.filter { $0.startDate >= dayStart }.count) workouts today") }
            if sleepToday > 0 { items.append("\(String(format: "%.1f", sleepToday / 3600)) h sleep") }
            if let latest = heart.last { items.append("\(Int(latest.value.rounded())) BPM") }
            if let latest = oxygen.last { items.append("\(Int(latest.value.rounded()))% SpO₂") }
            return .init(value: items.isEmpty ? "No readings today" : items.joined(separator: " · "), source: source, timestamp: syncTime, available: true)
        case "overall.weekly", "overall.monthly":
            let days = metric.id == "overall.weekly" ? 7 : 30
            let cutoff = Calendar.current.date(byAdding: .day, value: -days, to: now) ?? .distantPast
            let period = stepRecords.filter { $0.startDate >= cutoff }
            guard !period.isEmpty else { return .init(value: "Data unavailable", source: "No verified step records", timestamp: syncTime, available: false) }
            let total = period.reduce(0) { $0 + $1.value }
            let active = healthData.records("appleExerciseTime", since: cutoff).reduce(0) { $0 + $1.value }
            let workoutCount = workoutRecords.filter { $0.startDate >= cutoff }.count
            return .init(value: "\(Int(total.rounded())) steps · \(Int(active.rounded())) active min · \(workoutCount) workouts",
                         source: sourceLabel(period), timestamp: period.last?.endDate.formatted(date: .abbreviated, time: .shortened) ?? syncTime, available: true)
        case "overall.records":
            let byDay = Dictionary(grouping: stepRecords) { Calendar.current.startOfDay(for: $0.startDate) }
            let bestStepDay = byDay.mapValues { $0.reduce(0) { $0 + $1.value } }.max { $0.value < $1.value }
            let longestWorkout = workoutRecords.max { $0.value < $1.value }
            guard bestStepDay != nil || longestWorkout != nil else { return .init(value: "Data unavailable", source: "No verified activity records", timestamp: syncTime, available: false) }
            let steps = bestStepDay.map { "Best recorded day: \(Int($0.value.rounded())) steps" }
            let workout = longestWorkout.map { "Longest recorded workout: \(Int(($0.value / 60).rounded())) min" }
            return .init(value: [steps, workout].compactMap { $0 }.joined(separator: " · "),
                         source: sourceLabel(stepRecords + workoutRecords), timestamp: syncTime, available: true)
        case "overall.consistency":
            let cutoff = Calendar.current.date(byAdding: .day, value: -range.days, to: now) ?? .distantPast
            let period = stepRecords.filter { $0.startDate >= cutoff }
            guard !period.isEmpty else { return .init(value: "Data unavailable", source: "No verified step history", timestamp: syncTime, available: false) }
            let daysWithData = Set(period.map { Calendar.current.startOfDay(for: $0.startDate) }).count
            return .init(value: "\(daysWithData) of the last \(range.days) days have step records",
                         source: sourceLabel(period), timestamp: period.last?.endDate.formatted(date: .abbreviated, time: .shortened) ?? syncTime, available: true)
        case "overall.suggestions":
            let cutoff = Calendar.current.date(byAdding: .day, value: -7, to: now) ?? .distantPast
            let period = stepRecords.filter { $0.startDate >= cutoff }
            guard !period.isEmpty else { return .init(value: "Data unavailable", source: "No verified activity history", timestamp: syncTime, available: false) }
            let daysWithData = Set(period.map { Calendar.current.startOfDay(for: $0.startDate) }).count
            return .init(value: "Step records were found on \(daysWithData) of the last 7 days. Keep choosing a pace that feels comfortable.",
                         source: sourceLabel(period), timestamp: period.last?.endDate.formatted(date: .abbreviated, time: .shortened) ?? syncTime, available: true)
        default:
            return .init(value: "Data unavailable", source: "No verified records found", timestamp: syncTime, available: false)
        }
    }

    private func readingPresentation(_ reading: HealthReading, value: String, unit: String) -> MetricPresentation {
        .init(value: value, source: reading.sourceName,
              timestamp: reading.endDate.formatted(date: .abbreviated, time: .shortened), available: true)
    }

    private func sourceLabel(_ values: [HealthReading]) -> String {
        let sources = Set(values.map(\.sourceName)).sorted()
        return sources.count == 1 ? sources[0] : "Apple Health combined (\(sources.count) sources)"
    }
}

private struct MetricPresentation {
    let value: String
    let source: String
    let timestamp: String
    let available: Bool
}

private struct HealthMetricDetailView: View {
    let metric: HealthMetric
    let samples: [BandHeartRateSample]
    let healthReadings: [HealthReading]
    let routes: [HealthRoute]
    let latest: Int?
    let lastUpdated: Date?
    let healthLastSync: Date?

    private var isHeartMetric: Bool { metric.id.hasPrefix("hr.") }
    private var relevantSamples: [BandHeartRateSample] {
        isHeartMetric && metric.id != "hr.workout" ? samples : []
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                if metric.id == "sensor.gps" && !routes.isEmpty {
                    ForEach(routes) { route in
                        VStack(alignment: .leading, spacing: 8) {
                            Text("\(route.workoutType) · \(route.workoutStartDate.formatted(date: .abbreviated, time: .shortened))")
                                .font(.headline)
                            Text("Source: \(route.sourceName)")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            Map {
                                MapPolyline(coordinates: route.coordinates)
                                    .stroke(.blue, lineWidth: 4)
                            }
                            .mapStyle(.standard)
                            .frame(height: 230)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                        }
                    }
                } else if isHeartMetric && !relevantSamples.isEmpty {
                    Chart(relevantSamples) { sample in
                        LineMark(x: .value("Time", sample.date), y: .value("BPM", sample.bpm))
                            .interpolationMethod(.linear)
                            .foregroundStyle(Color.red)
                        PointMark(x: .value("Time", sample.date), y: .value("BPM", sample.bpm))
                            .foregroundStyle(Color.red.opacity(0.65))
                    }
                    .frame(height: 220)
                    .chartYAxisLabel("BPM")
                    .padding(14)
                    .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 16))
                    Text("Only readings received by Fit3 Buddy are plotted. Gaps are left empty.")
                        .font(.callout)
                        .foregroundStyle(.secondary)
                } else if !healthReadings.isEmpty {
                    Chart(healthReadings) { reading in
                        LineMark(x: .value("Time", reading.startDate), y: .value(metric.unit.isEmpty ? "Reading" : metric.unit, reading.value))
                            .interpolationMethod(.linear)
                            .foregroundStyle(Color.teal)
                        PointMark(x: .value("Time", reading.startDate), y: .value(metric.unit.isEmpty ? "Reading" : metric.unit, reading.value))
                            .foregroundStyle(Color.teal.opacity(0.65))
                    }
                    .frame(height: 220)
                    .padding(14)
                    .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 16))
                    Text("Each point is an Apple Health record. Source names and timestamps are shown below; records are not filled or interpolated.")
                        .font(.callout)
                        .foregroundStyle(.secondary)
                } else {
                    Label("Data unavailable", systemImage: "waveform.path.ecg")
                        .font(.headline)
                    Text("No verified reading for this metric is available from Fit3 Bluetooth or Apple Health.")
                        .foregroundStyle(.secondary)
                }
                Divider()
                infoRow("Metric", metric.name)
                infoRow("Unit", metric.unit.isEmpty ? "Not applicable" : metric.unit)
                infoRow("Source", metric.id == "sensor.gps" && !routes.isEmpty ? Set(routes.map(\.sourceName)).sorted().joined(separator: ", ") : (!healthReadings.isEmpty ? sourceLabel(healthReadings) : (isHeartMetric ? "Galaxy Fit3 Bluetooth readings received by Fit3 Buddy" : "No verified source available")))
                infoRow("Measurement time", (routes.last?.workoutStartDate ?? healthReadings.last?.endDate ?? lastUpdated)?.formatted(date: .complete, time: .standard) ?? "No reading received")
                infoRow("Last sync", healthLastSync?.formatted(date: .complete, time: .standard) ?? lastUpdated?.formatted(date: .complete, time: .standard) ?? "No sync yet")
                if isHeartMetric, let latest, let lastUpdated, Date().timeIntervalSince(lastUpdated) <= 120 {
                    infoRow("Latest available", "\(latest) BPM")
                }
            }
            .padding(20)
        }
        .background(Color(uiColor: .systemGroupedBackground))
    }

    private func sourceLabel(_ values: [HealthReading]) -> String {
        let sources = Set(values.map(\.sourceName)).sorted()
        return sources.count == 1 ? sources[0] : "Apple Health combined (\(sources.count) sources)"
    }

    private func infoRow(_ title: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).font(.caption).foregroundStyle(.secondary)
            Text(value).font(.body.weight(.medium))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
