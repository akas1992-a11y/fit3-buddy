import SwiftUI

@main
struct Fit3BuddyApp: App {
    @StateObject private var healthData = HealthDataStore()
    @Environment(\.scenePhase) private var scenePhase

    init() {
        // Create the Bluetooth manager immediately so iOS state restoration works
        // even when the app is relaunched in the background.
        _ = BandManager.shared
        CallMonitor.shared.start()
        KeepAlive.shared.startIfEnabled()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(BandManager.shared)
                .environmentObject(Logbook.shared)
                .environmentObject(healthData)
                .onAppear { healthData.refreshIfRequested() }
                .onChange(of: scenePhase) { _, phase in
                    if phase == .active { healthData.refreshIfRequested() }
                }
        }
    }
}
