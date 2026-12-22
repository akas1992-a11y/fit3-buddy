import SwiftUI
import Charts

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
                HealthMetricDetailView(metric: metric, samples: readings, latest: band.liveHeartRateBPM,
                                       lastUpdated: band.heartRateLastUpdated)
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
                if !metric.unit.isEmpty && presentation.available { Text(metric.unit).font(.subheadline).foregroundStyle(.secondary) }
            }
            Text("Source: \(presentation.source)")
                .font(.caption)
                .foregroundStyle(.secondary)
            Text("Last sync: \(presentation.timestamp)")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private func presentation(for metric: HealthMetric) -> MetricPresentation {
        let samples = readings
        if metric.id == "hr.current", let latest = band.liveHeartRateBPM,
           let date = band.heartRateLastUpdated, Date().timeIntervalSince(date) <= 120 {
            return .init(value: "\(latest)", source: "Galaxy Fit3 • Bluetooth heart-rate measurement",
                         timestamp: date.formatted(date: .abbreviated, time: .shortened), available: true)
        }
        if ["hr.minimum", "hr.maximum", "hr.average", "hr.history", "hr.trends"].contains(metric.id), !samples.isEmpty {
            let values = samples.map(\.bpm)
            let value: String
            switch metric.id {
            case "hr.minimum": value = "\(values.min() ?? 0)"
            case "hr.maximum": value = "\(values.max() ?? 0)"
            case "hr.average": value = "\(Int((Double(values.reduce(0, +)) / Double(values.count)).rounded()))"
            case "hr.history": value = "\(samples.count) readings"
            default: value = "\(samples.count) readings"
            }
            return .init(value: value, source: "Calculated from Fit3 readings captured by Fit3 Buddy",
                         timestamp: band.heartRateLastUpdated?.formatted(date: .abbreviated, time: .shortened) ?? "Unavailable", available: true)
        }
        return .init(value: "Data unavailable", source: "No verified source available in this app",
                     timestamp: "Unavailable", available: false)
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
    let latest: Int?
    let lastUpdated: Date?

    private var isHeartMetric: Bool { metric.id.hasPrefix("hr.") }
    private var relevantSamples: [BandHeartRateSample] {
        isHeartMetric ? samples : []
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                if isHeartMetric && !relevantSamples.isEmpty {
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
                } else {
                    Label("Data unavailable", systemImage: "waveform.path.ecg")
                        .font(.headline)
                    Text("No verified readings for this metric are available from the current Fit3 Buddy integration.")
                        .foregroundStyle(.secondary)
                }
                Divider()
                infoRow("Metric", metric.name)
                infoRow("Unit", metric.unit.isEmpty ? "Not applicable" : metric.unit)
                infoRow("Source", isHeartMetric ? "Galaxy Fit3 Bluetooth readings received by Fit3 Buddy" : "No verified source available")
                infoRow("Latest sync", lastUpdated?.formatted(date: .complete, time: .standard) ?? "No reading received")
                if isHeartMetric, let latest, let lastUpdated, Date().timeIntervalSince(lastUpdated) <= 120 {
                    infoRow("Latest available", "\(latest) BPM")
                }
            }
            .padding(20)
        }
        .background(Color(uiColor: .systemGroupedBackground))
    }

    private func infoRow(_ title: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).font(.caption).foregroundStyle(.secondary)
            Text(value).font(.body.weight(.medium))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
