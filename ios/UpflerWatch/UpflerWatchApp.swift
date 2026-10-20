import SwiftUI

@main
struct UpflerWatchApp: App {
    @StateObject private var app = AppModel()
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            RootView(model: app.today, focus: app.focus)
                .task { await app.start() }
                .onChange(of: scenePhase) { _, phase in
                    if phase == .active {
                        Task {
                            await app.today.refresh()
                            await app.focus.resumeIfNeeded()
                        }
                    }
                }
        }
    }
}
