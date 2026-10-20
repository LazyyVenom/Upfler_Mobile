import SwiftUI
import UpflerWatchKit

struct TasksView: View {
    @ObservedObject var model: TodayModel
    @State private var adding = false

    var body: some View {
        List {
            Button {
                adding = true
            } label: {
                Label("Add task", systemImage: "plus")
                    .foregroundStyle(Color.accentColor)
            }
            if model.pendingSync > 0 {
                SyncHintRow()
            }
            if model.tasks.isEmpty {
                if !model.loaded {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                        .listRowBackground(Color.clear)
                } else if model.loadFailed {
                    LoadFailedRow { await model.refresh() }
                } else {
                    Text("No pending tasks")
                        .foregroundStyle(.secondary)
                }
            } else {
                ForEach(model.tasks) { task in
                    Button {
                        Task { await model.toggleTask(task.id) }
                    } label: {
                        TaskRow(task: task)
                    }
                }
            }
        }
        .navigationTitle("Tasks")
        .sheet(isPresented: $adding) {
            AddTaskView(model: model)
        }
    }
}

struct TaskRow: View {
    let task: TaskItem

    var body: some View {
        HStack {
            Text(task.title)
                .font(.body.weight(.semibold))
                .strikethrough(task.completed)
                .foregroundStyle(task.completed ? Color.secondary : Color.primary)
            Spacer()
            Image(systemName: task.completed ? "checkmark.square.fill" : "square")
                .foregroundStyle(task.completed ? Color.accentColor : Color.secondary)
        }
        .contentShape(Rectangle())
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(task.title)
        .accessibilityValue(task.completed ? "Completed" : "Not completed")
        .accessibilityAddTraits(.isToggle)
    }
}
