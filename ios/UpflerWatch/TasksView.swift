import SwiftUI
import UpflerWatchKit

struct TasksView: View {
    @ObservedObject var model: TodayModel
    @State private var adding = false

    var body: some View {
        NavigationStack {
            List {
                if model.tasks.isEmpty {
                    Text("No open tasks")
                        .foregroundStyle(.secondary)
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
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        adding = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $adding) {
                AddTaskView(model: model)
            }
        }
    }
}

struct TaskRow: View {
    let task: TaskItem

    var body: some View {
        HStack {
            Text(task.title)
                .lineLimit(3)
                .strikethrough(task.completed)
                .foregroundStyle(task.completed ? Color.secondary : Color.primary)
            Spacer()
            Image(systemName: task.completed ? "checkmark.circle.fill" : "circle")
                .foregroundStyle(task.completed ? Color.accentColor : Color.secondary)
        }
    }
}
