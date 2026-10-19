import SwiftUI
import UpflerWatchKit

struct RootView: View {
    @ObservedObject var model: TodayModel

    var body: some View {
        if model.isSignedIn {
            TabView {
                HabitsView(model: model)
                TasksView(model: model)
                GoalsView(model: model)
                FocusView(model: model)
            }
            .tabViewStyle(.verticalPage)
        } else {
            SignedOutView()
        }
    }
}
