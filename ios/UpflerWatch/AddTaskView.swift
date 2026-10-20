import SwiftUI
import UpflerWatchKit

struct AddTaskView: View {
    @ObservedObject var model: TodayModel
    @Environment(\.dismiss) private var dismiss
    @State private var title = ""
    @State private var saving = false
    @State private var message: String?

    private var trimmed: String { title.trimmingCharacters(in: .whitespacesAndNewlines) }
    private var tooLong: Bool { trimmed.count > TodayModel.maxTitleLength }

    var body: some View {
        ScrollView {
            VStack(spacing: 8) {
                TextField("New task", text: $title)
                    .submitLabel(.done)
                    .disabled(saving)
                if tooLong {
                    Text("Max 200 characters")
                        .font(.footnote)
                        .foregroundStyle(.orange)
                } else if let message {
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
                .disabled(saving || trimmed.isEmpty || tooLong)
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
        case .invalid: message = "Enter a title"
        case .checkOnIPhone: message = "Check on iPhone"
        }
    }
}
