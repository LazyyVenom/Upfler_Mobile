import SwiftUI
import UpflerWatchKit

struct AddTaskView: View {
    @ObservedObject var model: TodayModel
    @Environment(\.dismiss) private var dismiss
    @State private var title = ""
    @State private var saving = false
    @State private var added = false
    @State private var message: String?

    private var trimmed: String { title.trimmingCharacters(in: .whitespacesAndNewlines) }
    private var tooLong: Bool { trimmed.count > TodayModel.maxTitleLength }

    var body: some View {
        NavigationStack {
            Group {
                if added {
                    VStack(spacing: 8) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 52))
                            .foregroundStyle(Color.upflerInk)
                            .symbolEffect(.bounce, value: added)
                        Text("Added for today")
                            .font(.system(.headline, design: .rounded))
                    }
                    .transition(.scale.combined(with: .opacity))
                } else {
                    form
                }
            }
            .navigationTitle("New task")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", systemImage: "xmark") { dismiss() }
                        .disabled(saving)
                }
            }
        }
    }

    private var form: some View {
        ScrollView {
            VStack(spacing: 8) {
                TextField("Dictate or scribble", text: $title)
                    .accessibilityLabel("Task title")
                    .submitLabel(.done)
                    .textInputAutocapitalization(.sentences)
                    .disabled(saving)
                    .onSubmit { Task { await save() } }
                if tooLong {
                    note("Keep it under 200 characters", systemImage: "text.badge.xmark", color: .upflerWarning)
                } else if let message {
                    note(message, systemImage: "exclamationmark.triangle.fill", color: .upflerDanger)
                } else {
                    Text("Due by the end of today")
                        .font(.caption2)
                        .foregroundStyle(Color.upflerMuted)
                }
                Button {
                    Task { await save() }
                } label: {
                    if saving {
                        ProgressView()
                            .tint(Color.upflerInk)
                    } else {
                        Label("Add task", systemImage: "plus")
                    }
                }
                .buttonStyle(QuietButtonStyle(prominent: true))
                .disabled(saving || trimmed.isEmpty || tooLong)
                .opacity(trimmed.isEmpty || tooLong ? 0.5 : 1)
            }
            .padding(.horizontal, 2)
        }
    }

    private func note(_ text: String, systemImage: String, color: Color) -> some View {
        Label(text, systemImage: systemImage)
            .font(.caption2)
            .foregroundStyle(color)
            .multilineTextAlignment(.center)
    }

    private func save() async {
        guard !saving, !trimmed.isEmpty, !tooLong else { return }
        saving = true
        message = nil
        let result = await model.addTask(title: title)
        saving = false
        switch result {
        case .added:
            withAnimation(.spring(response: 0.35, dampingFraction: 0.6)) { added = true }
            try? await Task.sleep(nanoseconds: 900_000_000)
            dismiss()
        case .offline:
            Haptics.play(.failure)
            message = "You're offline. Try again when connected."
        case .invalid:
            message = "Give the task a title"
        case .checkOnIPhone:
            Haptics.play(.failure)
            message = "It may have saved. Check UpFler on your iPhone."
        }
    }
}
