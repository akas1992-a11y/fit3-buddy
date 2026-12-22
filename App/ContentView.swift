import SwiftUI

struct ContentView: View {
    @EnvironmentObject var band: BandManager
    @State private var showingScanner = false
    @State private var callsEnabled = CallMonitor.shared.enabled
    @State private var missedCalls = CallMonitor.shared.notifyMissed
    @State private var keepAlive = KeepAlive.shared.enabled

    private let columns = [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    welcome
                    healthDashboardCards
                    addWatchFacesCard
                    connectionCard
                    quickActions
                    callsCard
                    helpCard
                }
                .padding(.horizontal, 18)
                .padding(.top, 12)
                .padding(.bottom, 32)
            }
            .background(Color(uiColor: .systemGroupedBackground))
            .navigationTitle("Fit3 Buddy")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $showingScanner) { ScannerView() }
        }
        .tint(Color(red: 0.10, green: 0.42, blue: 0.34))
    }

    private var welcome: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text("Your band, made simple")
                .font(.largeTitle.bold())
                .accessibilityAddTraits(.isHeader)
            Text("Connect once, then check in here.")
                .font(.title3)
                .foregroundStyle(.secondary)
        }
        .padding(.top, 6)
    }

    private var addWatchFacesCard: some View {
        NavigationLink {
            WatchFacesView()
        } label: {
            HStack(spacing: 14) {
                Image(systemName: "sparkles.rectangle.stack")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(Color(red: 0.10, green: 0.42, blue: 0.34))
                    .frame(width: 48, height: 48)
                    .background(Color(red: 0.10, green: 0.42, blue: 0.34).opacity(0.10), in: RoundedRectangle(cornerRadius: 15))
                VStack(alignment: .leading, spacing: 4) {
                    Text("Add watch faces")
                        .font(.headline)
                        .foregroundStyle(.primary)
                    Text("Browse free face designs")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.tertiary)
            }
            .padding(16)
            .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityHint("Opens free Galaxy Fit3 face previews and face controls.")
    }

    private var connectionCard: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(alignment: .top, spacing: 14) {
                Image(systemName: band.isReady ? "checkmark.circle.fill" : "applewatch.side.right")
                    .font(.system(size: 40, weight: .medium))
                    .foregroundStyle(band.isReady ? Color.green : Color(red: 0.10, green: 0.42, blue: 0.34))
                    .frame(width: 54, height: 54)
                    .background(band.isReady ? Color.green.opacity(0.12) : Color(red: 0.10, green: 0.42, blue: 0.34).opacity(0.10), in: Circle())
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 5) {
                    Text(band.isReady ? (band.bandName ?? "Fit3 connected") : "Your Galaxy Fit3")
                        .font(.title2.bold())
                        .accessibilityAddTraits(.isHeader)
                    Text(band.isReady ? "Connected and ready" : band.phase.rawValue)
                        .font(.body.weight(.medium))
                        .foregroundStyle(band.isReady ? Color.green : Color.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                    if let battery = band.battery {
                        Label("Battery \(battery.percent)%\(battery.charging ? " · charging" : "")",
                              systemImage: battery.charging ? "battery.100percent.bolt" : batterySymbol(battery.percent))
                            .font(.body)
                            .foregroundStyle(.secondary)
                            .padding(.top, 2)
                    }
                }
                Spacer(minLength: 0)
            }

            if !band.lastResult.isEmpty {
                Text(band.lastResult)
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Button {
                showingScanner = true
            } label: {
                Label(band.hasSavedBand ? "Manage my band" : "Connect my Fit3",
                      systemImage: band.hasSavedBand ? "slider.horizontal.3" : "antenna.radiowaves.left.and.right")
                    .font(.title3.bold())
                    .frame(maxWidth: .infinity, minHeight: 56)
            }
            .buttonStyle(.borderedProminent)
            .accessibilityHint("Opens the nearby band list and connection setup.")
        }
        .padding(20)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 24, style: .continuous).stroke(Color.primary.opacity(0.05), lineWidth: 1))
    }

    private var quickActions: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Quick actions")
                .font(.title2.bold())
                .accessibilityAddTraits(.isHeader)
            LazyVGrid(columns: columns, spacing: 12) {
                DashboardActionTile(title: "Send a test alert", detail: "Check the band connection",
                                    icon: "bell.badge.fill", disabled: !band.isReady) {
                    band.sendTestNotification()
                }
                DashboardLinkTile(title: "Installed faces", detail: "Choose one on your band",
                                   icon: "watchface.applewatch.case", disabled: !band.isReady) {
                    WatchFacesView()
                }
                DashboardActionTile(title: "Sync time", detail: "Set the band clock",
                                    icon: "clock.arrow.circlepath", disabled: !band.isReady) {
                    band.syncTime()
                }
                DashboardActionTile(title: "Check battery", detail: "Refresh battery level",
                                    icon: "battery.100percent", disabled: !band.isReady) {
                    band.requestBattery()
                }
                DashboardActionTile(title: "Test call alert", detail: "Ring the band for 10 seconds",
                                    icon: "phone.arrow.up.right.fill", disabled: !band.isReady) {
                    band.sendTestCall()
                }
                DashboardActionTile(title: "Reconnect", detail: "Try the saved band again",
                                    icon: "arrow.clockwise", disabled: !band.hasSavedBand) {
                    band.reconnect()
                }
            }
        }
    }

    private var healthDashboardCards: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Health dashboards")
                .font(.title2.bold())
                .accessibilityAddTraits(.isHeader)
            Text("Shows verified Fit3 readings and Apple Health records. Each available reading shows its source; missing metrics stay unavailable.")
                .font(.callout)
                .foregroundStyle(.secondary)
            ForEach(HealthDashboard.allCases) { dashboard in
                NavigationLink {
                    HealthDashboardDetailView(dashboard: dashboard)
                } label: {
                    HStack(spacing: 14) {
                        Image(systemName: dashboard.symbol)
                            .font(.title3.weight(.semibold))
                            .foregroundStyle(Color(red: 0.10, green: 0.42, blue: 0.34))
                            .frame(width: 42, height: 42)
                            .background(Color(red: 0.10, green: 0.42, blue: 0.34).opacity(0.10), in: RoundedRectangle(cornerRadius: 13))
                        VStack(alignment: .leading, spacing: 3) {
                            Text(dashboard.title).font(.headline).foregroundStyle(.primary)
                            Text(dashboard.subtitle).font(.subheadline).foregroundStyle(.secondary)
                        }
                        Spacer()
                        Image(systemName: "chevron.right").font(.caption.weight(.bold)).foregroundStyle(.tertiary)
                    }
                    .padding(14)
                    .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var callsCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Phone call alerts")
                .font(.title2.bold())
                .accessibilityAddTraits(.isHeader)
                .padding(.bottom, 4)
            Toggle(isOn: $callsEnabled) {
                Label("Incoming calls", systemImage: "phone.fill")
                    .font(.body.weight(.semibold))
            }
            .font(.body)
            .onChange(of: callsEnabled) { _, value in CallMonitor.shared.enabled = value }
            .padding(.vertical, 5)

            Toggle(isOn: $missedCalls) {
                Label("Missed calls", systemImage: "phone.badge.xmark")
                    .font(.body.weight(.semibold))
            }
            .onChange(of: missedCalls) { _, value in CallMonitor.shared.notifyMissed = value }
            .disabled(!callsEnabled)
            .padding(.vertical, 5)

            Toggle(isOn: $keepAlive) {
                Label("Keep alerts active", systemImage: "moon.zzz.fill")
                    .font(.body.weight(.semibold))
            }
            .onChange(of: keepAlive) { _, value in KeepAlive.shared.enabled = value }
            .padding(.vertical, 5)

            Text("For more reliable call alerts, keep this setting on. It may use a little extra battery.")
                .font(.callout)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 3)
        }
        .padding(20)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 24, style: .continuous))
    }

    private var helpCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Need a hand?")
                .font(.title2.bold())
                .accessibilityAddTraits(.isHeader)
            NavigationLink {
                ShortcutsHelpView()
            } label: {
                Label("Set up message alerts", systemImage: "message.badge.filled.fill")
                    .font(.body.weight(.semibold))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .contentShape(Rectangle())
            }
            .padding(.vertical, 7)
            NavigationLink {
                LogView()
            } label: {
                Label("Connection details", systemImage: "list.bullet.rectangle")
                    .font(.body.weight(.semibold))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .contentShape(Rectangle())
            }
            .padding(.vertical, 7)
            if band.hasSavedBand {
                Button(role: .destructive) {
                    band.forgetBand()
                } label: {
                    Label("Remove saved band", systemImage: "trash")
                        .font(.body.weight(.semibold))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .contentShape(Rectangle())
                }
                .padding(.top, 4)
            }
        }
        .padding(20)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 24, style: .continuous))
    }

    private func batterySymbol(_ percent: Int) -> String {
        switch percent {
        case ..<13: return "battery.0percent"
        case ..<38: return "battery.25percent"
        case ..<63: return "battery.50percent"
        case ..<88: return "battery.75percent"
        default: return "battery.100percent"
        }
    }
}

private struct DashboardActionTile: View {
    let title: String
    let detail: String
    let icon: String
    var disabled = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            tile
        }
        .buttonStyle(.plain)
        .disabled(disabled)
    }

    private var tile: some View {
        VStack(alignment: .leading, spacing: 9) {
            Image(systemName: icon)
                .font(.title2.weight(.semibold))
                .foregroundStyle(disabled ? Color.secondary : Color(red: 0.10, green: 0.42, blue: 0.34))
                .accessibilityHidden(true)
            Text(title)
                .font(.body.weight(.bold))
                .foregroundStyle(.primary)
                .fixedSize(horizontal: false, vertical: true)
            Text(detail)
                .font(.callout)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, minHeight: 118, alignment: .leading)
        .padding(14)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(Color.primary.opacity(0.05), lineWidth: 1))
        .contentShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .accessibilityElement(children: .combine)
    }
}

private struct DashboardLinkTile<Destination: View>: View {
    let title: String
    let detail: String
    let icon: String
    var disabled = false
    @ViewBuilder let destination: () -> Destination

    var body: some View {
        NavigationLink(destination: destination()) {
            VStack(alignment: .leading, spacing: 9) {
                Image(systemName: icon)
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(disabled ? Color.secondary : Color(red: 0.10, green: 0.42, blue: 0.34))
                    .accessibilityHidden(true)
                Text(title)
                    .font(.body.weight(.bold))
                    .foregroundStyle(.primary)
                    .fixedSize(horizontal: false, vertical: true)
                Text(detail)
                    .font(.callout)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, minHeight: 118, alignment: .leading)
            .padding(14)
            .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(Color.primary.opacity(0.05), lineWidth: 1))
            .contentShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            .accessibilityElement(children: .combine)
        }
        .buttonStyle(.plain)
        .disabled(disabled)
    }
}

struct ScannerView: View {
    @EnvironmentObject var band: BandManager
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                Section {
                    if band.discovered.isEmpty {
                        HStack(spacing: 12) {
                            ProgressView()
                            Text("Looking for your band…")
                                .font(.body.weight(.medium))
                        }
                        .padding(.vertical, 12)
                    }
                    ForEach(band.discovered) { device in
                        Button {
                            band.choose(device)
                            dismiss()
                        } label: {
                            HStack(spacing: 14) {
                                Image(systemName: "applewatch.side.right")
                                    .font(.title2)
                                    .foregroundStyle(Color(red: 0.10, green: 0.42, blue: 0.34))
                                    .accessibilityHidden(true)
                                VStack(alignment: .leading, spacing: 5) {
                                    Text(device.name).font(.title3.weight(.semibold))
                                    Text(device.alreadyConnected ? "Already connected to iPhone" : "Nearby · signal \(device.rssi) dBm")
                                        .font(.callout).foregroundStyle(.secondary)
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundStyle(.tertiary)
                                    .accessibilityHidden(true)
                            }
                            .padding(.vertical, 10)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                    }
                } header: {
                    Text("Choose your Fit3")
                } footer: {
                    Text("Keep the band close and awake. If it asks to pair, accept on your iPhone. If setup previously stopped partway through, reset the band first, then try again.")
                        .font(.callout)
                }
                Section {
                    Toggle("Show other Bluetooth devices", isOn: $band.showAllDevices)
                        .font(.body.weight(.medium))
                        .onChange(of: band.showAllDevices) { _, _ in band.startScan() }
                } footer: {
                    Text("Turn this on if your band does not appear in the list.")
                        .font(.callout)
                }
            }
            .font(.body)
            .navigationTitle("Connect my Fit3")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } }
                ToolbarItem(placement: .primaryAction) { Button("Search again") { band.startScan() } }
            }
            .onAppear { band.startScan() }
            .onDisappear { band.stopScan() }
        }
        .tint(Color(red: 0.10, green: 0.42, blue: 0.34))
    }
}

struct WatchFacesView: View {
    @EnvironmentObject var band: BandManager

    var body: some View {
        List {
            Section {
                if band.facesLoading && band.faces.isEmpty {
                    HStack { ProgressView(); Text("Loading…").foregroundStyle(.secondary) }
                }
                ForEach(band.faces) { face in
                    Button {
                        band.selectWatchFace(face)
                    } label: {
                        HStack {
                            Image(systemName: face.current ? "checkmark.circle.fill" : "circle")
                                .foregroundStyle(face.current ? .green : .secondary)
                            Text(face.label).font(.body.weight(.medium))
                            Spacer()
                            Text("style \(face.sampler)").font(.callout).foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 8)
                    }
                    .disabled(!face.selectable)
                }
            } footer: {
                Text("Only faces already on the band can be selected. Installing new faces is not available from iPhone.")
                    .font(.callout)
            }
            Section("Free face gallery") {
                Link(destination: URL(string: "https://haha5039.github.io/fit/")!) {
                    Label("Browse Fit3 face previews", systemImage: "sparkles")
                        .font(.body.weight(.semibold))
                        .padding(.vertical, 6)
                }
                Link(destination: URL(string: "https://github.com/haha5039/fit")!) {
                    Label("View gallery on GitHub", systemImage: "chevron.left.forwardslash.chevron.right")
                        .font(.body.weight(.semibold))
                        .padding(.vertical, 6)
                }
                Text("These are previews. Fit3 Buddy on iPhone can switch between faces already on your band, but it cannot install new face files.")
                    .font(.callout)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if !band.lastResult.isEmpty {
                Text(band.lastResult).font(.callout).foregroundStyle(.secondary)
            }
        }
        .font(.body)
        .navigationTitle("Watch faces")
        .refreshable { band.loadWatchFaces() }
        .onAppear { band.loadWatchFaces() }
    }
}

struct LogView: View {
    @EnvironmentObject var log: Logbook

    var body: some View {
        List(log.lines.reversed()) { line in
            VStack(alignment: .leading, spacing: 4) {
                Text(log.format(line)).font(.callout).foregroundStyle(.secondary)
                Text(line.text).font(.callout.monospaced()).textSelection(.enabled)
            }
            .padding(.vertical, 4)
        }
        .listStyle(.plain)
        .navigationTitle("Connection details")
        .toolbar {
            ToolbarItemGroup(placement: .primaryAction) {
                ShareLink(item: log.fileURL) { Image(systemName: "square.and.arrow.up") }
                Button("Clear") { log.clear() }
            }
        }
    }
}

struct ShortcutsHelpView: View {
    var body: some View {
        List {
            Section("Text messages") {
                step(1, "Open Shortcuts → Automation → + → Message.")
                step(2, "Leave Sender and Message Contains empty to include every message. Choose Run Immediately, then turn off Notify When Run.")
                step(3, "Add the action called Send to Galaxy Fit3.")
                step(4, "Set Title to Sender, Message to Shortcut Input → Content, and App to Messages. Tap Done.")
            }
            Section("Email alerts") {
                Text("Email forwarding setup is coming later. The current app can send text messages to your band with a Shortcuts automation.")
                    .font(.body)
            }
            Section("If an alert does not appear") {
                Text("Open Fit3 Buddy and check that the band says Connected. You can share Connection details with someone helping you.")
                    .font(.body)
            }
        }
        .font(.body)
        .navigationTitle("Message alerts")
    }

    private func step(_ n: Int, _ text: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text("\(n)")
                .font(.title3.bold())
                .frame(width: 28, height: 34)
                .background(Color.accentColor.opacity(0.12), in: Circle())
            Text(text).font(.body)
        }
        .padding(.vertical, 6)
    }
}
