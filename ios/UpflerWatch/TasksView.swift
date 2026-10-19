import SwiftUI
import UpflerWatchKit

struct TasksView: View {
    @ObservedObject var model: TodayModel

    var body: some View {
        Text("Tasks")
            .font(.headline)
    }
}
