import SwiftUI
import UpflerWatchKit

struct AddTaskView: View {
    @ObservedObject var model: TodayModel
    @Environment(\.dismiss) private var dismiss
    @State private var title = ""
    @State private var saving = false
    @State private var message: String?

    var body: some View {
        ScrollView {
            VStack(spacing: 8) {
                TextField("New task", text: $title)
                    .submitLabel(.done)
                    .disabled(saving)
                if let message {
                    Text(message)
                        .font(.footnote)
                        .foregroundStyle(.orange)
                        .multilineTextAlignment(.center)
                }
                Button {
                    Task { await save() }
                } label: {
                    if saving {
                        ProgressView()
                    } else {
                        Text("Add")
                    }
                }
                .disabled(saving || title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
        }
    }

    private func save() async {
        saving = true
        message = nil
        let result = await model.addTask(title: title)
        saving = false
        switch result {
        case .added: dismiss()
        case .offline: message = "No connection — try again"
        case .checkOnIPhone: message = "Check on iPhone"
        }
    }
}
