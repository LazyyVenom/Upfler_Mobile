import SwiftUI
import UpflerWatchKit

enum WatchPage: Hashable {
    case home, habits, tasks, focus
}

struct RootView: View {
    @ObservedObject var model: TodayModel
    let focus: FocusModel
    @State private var page: WatchPage = .home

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
                    TabView(selection: $page) {
                        HomeView(model: model)
                            .tag(WatchPage.home)
                        HabitsView(model: model)
                            .tag(WatchPage.habits)
                        TasksView(model: model)
                            .tag(WatchPage.tasks)
                        FocusView(
                            model: focus, pet: model.pet, habits: model.habits,
                            active: page == .focus)
                            .tag(WatchPage.focus)
                    }
                    .tabViewStyle(.page(indexDisplayMode: .automatic))
                }
            }
        }
        .onOpenURL { url in
            if WidgetLinks.isFocus(url) { page = .focus }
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
                    ProgressView().tint(Color.upflerInk)
                } else {
                    Label("Try again", systemImage: "arrow.clockwise")
                }
            }
            .buttonStyle(QuietButtonStyle(prominent: true))
            .disabled(retrying)
        }
    }
}
