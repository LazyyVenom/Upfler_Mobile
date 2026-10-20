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
        NavigationStack {
            ScrollView {
                VStack(spacing: 8) {
                    TextField("What needs to be done?", text: $title)
                        .accessibilityLabel("Task title")
                        .submitLabel(.done)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.sentences)
                        .disabled(saving)
                        .onSubmit { Task { await save() } }
                    if tooLong {
                        Text("Max 200 characters")
                            .font(.footnote)
                            .foregroundStyle(Color.upflerWarning)
                    } else if let message {
                        Text(message)
                            .font(.footnote)
                            .foregroundStyle(Color.upflerDanger)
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
                    .buttonStyle(.borderedProminent)
                    .tint(.accentColor)
                    .disabled(saving || trimmed.isEmpty || tooLong)
                }
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }

    private func save() async {
        guard !saving, !trimmed.isEmpty, !tooLong else { return }
        saving = true
        message = nil
        let result = await model.addTask(title: title)
        saving = false
        switch result {
        case .added: dismiss()
        case .offline: message = "No connection — try again"
        case .invalid: message = "Enter a title"
        case .checkOnIPhone: message = "Might have saved — check iPhone"
        }
    }
}
