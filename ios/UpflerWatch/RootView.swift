import SwiftUI
import UpflerWatchKit

struct LoadFailedRow: View {
    let retry: () async -> Void

    var body: some View {
        VStack(spacing: 6) {
            Text("Can't reach Upfler")
                .font(.body.weight(.semibold))
                .multilineTextAlignment(.center)
            Button("Retry") { Task { await retry() } }
                .buttonStyle(.borderedProminent)
                .tint(.accentColor)
        }
        .frame(maxWidth: .infinity)
        .listRowBackground(Color.clear)
    }
}

struct SyncHintRow: View {
    var body: some View {
        Label("Will sync when connected", systemImage: "arrow.triangle.2.circlepath")
            .font(.caption2)
            .foregroundStyle(.secondary)
            .listRowBackground(Color.clear)
    }
}

struct RootView: View {
    @ObservedObject var model: TodayModel
    let focus: FocusModel

    var body: some View {
        if model.isSignedIn {
            NavigationStack {
                TabView {
                    HabitsView(model: model)
                    TasksView(model: model)
                    GoalsView(model: model)
                    FocusView(model: focus)
                }
                .tabViewStyle(.verticalPage)
            }
        } else {
            SignedOutView()
        }
    }
}
