import SwiftUI
import UpflerWatchKit

struct SignedOutView: View {
    var body: some View {
        PetMessageView(
            pet: nil, reaction: .sleepy, title: "Welcome to Upfler",
            message: "Open Upfler on your iPhone and sign in. Your watch wakes up on its own."
        ) {
            Label("Waiting for iPhone", systemImage: "iphone")
                .font(.caption2.weight(.semibold))
                .foregroundStyle(Color.upflerMuted)
                .symbolEffect(.pulse)
        }
    }
}
