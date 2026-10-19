import SwiftUI
import UpflerWatchKit

struct GoalsView: View {
    @ObservedObject var model: TodayModel

    var body: some View {
        Text("Goals")
            .font(.headline)
    }
}
