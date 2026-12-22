import SwiftUI
import UpflerWatchKit

struct SignedOutView: View {
    var body: some View {
        PetMessageView(
            pet: nil, reaction: .sleepy, title: "Welcome to UpFler",
            message: "Open UpFler on your iPhone and sign in."
        ) {
            Label("Waiting for iPhone", systemImage: "iphone")
                .font(.caption2.weight(.semibold))
                .foregroundStyle(Color.upflerMuted)
                .symbolEffect(.pulse)
        }
    }
}
