import SwiftUI

struct SignedOutView: View {
    var body: some View {
        VStack(spacing: 8) {
            Text("Upfler")
                .font(.headline)
                .foregroundStyle(Color.accentColor)
            Image(systemName: "iphone")
                .font(.title2)
                .foregroundStyle(Color.accentColor)
            Text("Open Upfler on your iPhone to sign in")
                .multilineTextAlignment(.center)
        }
        .padding()
    }
}
