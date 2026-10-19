import SwiftUI
import UpflerWatchKit

struct FocusView: View {
    @ObservedObject var model: TodayModel

    var body: some View {
        Text("Focus")
            .font(.headline)
    }
}
