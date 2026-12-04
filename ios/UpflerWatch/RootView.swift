import SwiftUI
import UpflerWatchKit

struct RootView: View {
    @ObservedObject var model: TodayModel
    let focus: FocusModel

    var body: some View {
        Group {
            if !model.isSignedIn {
                SignedOutView()
            } else if !model.loaded && !model.hasData {
                SyncingView(pet: model.pet)
            } else if model.loadFailed {
                LoadFailedView(model: model)
            } else {
                NavigationStack {
                    TabView {
                        HomeView(model: model)
                        HabitsView(model: model)
                        TasksView(model: model)
                        FocusView(model: focus, pet: model.pet)
                        GoalsView(model: model)
                    }
                    .tabViewStyle(.verticalPage)
                }
            }
        }
        .animation(.easeInOut(duration: 0.25), value: model.isSignedIn)
        .animation(.easeInOut(duration: 0.25), value: model.loaded)
        .animation(.easeInOut(duration: 0.25), value: model.loadFailed)
    }
}

struct SyncingView: View {
    let pet: PetSummary?

    var body: some View {
        PetMessageView(
            pet: pet, reaction: .content, title: "Syncing",
            message: "Fetching today from Upfler…"
        ) {
            ProgressView()
                .tint(Color.upflerInk)
        }
    }
}

struct LoadFailedView: View {
    @ObservedObject var model: TodayModel
    @State private var retrying = false

    var body: some View {
        PetMessageView(
            pet: model.pet, reaction: .sleepy, title: "Couldn't load",
            message: "Check your connection, then try again."
        ) {
            Button {
                guard !retrying else { return }
                retrying = true
                Task {
                    await model.refresh()
                    retrying = false
                }
            } label: {
                if retrying {
                    ProgressView().tint(Color.upflerOnInk)
                } else {
                    Label("Try again", systemImage: "arrow.clockwise")
                }
            }
            .buttonStyle(InkButtonStyle())
            .disabled(retrying)
        }
    }
}
