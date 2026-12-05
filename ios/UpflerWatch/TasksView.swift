import SwiftUI
import UpflerWatchKit

struct TasksView: View {
    @ObservedObject var model: TodayModel
    @State private var adding = false

    private var openCount: Int { model.tasks.filter { !$0.completed }.count }

    var body: some View {
        List {
            Section {
                if model.isOffline || model.pendingSync > 0 {
                    StatusBadge(model: model)
                        .frame(maxWidth: .infinity)
                        .listRowBackground(Color.clear)
                }
                Button {
                    adding = true
                } label: {
                    Label("Add task", systemImage: "plus")
                }
                .buttonStyle(QuietButtonStyle())
                .listRowBackground(Color.clear)
                .listRowInsets(EdgeInsets(top: 2, leading: 0, bottom: 6, trailing: 0))
                if model.tasks.isEmpty {
                    VStack(spacing: 4) {
                        PixelPetView(pet: model.pet, reaction: .happy)
                            .frame(width: 48, height: 48)
                        Text("Inbox zero")
                            .font(.system(.headline, design: .rounded))
                        Text("Nothing left to do today.")
                            .font(.footnote)
                            .foregroundStyle(Color.upflerMuted)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .listRowBackground(Color.clear)
                } else {
                    ForEach(model.tasks) { task in
                        Button {
                            Task { await model.toggleTask(task.id) }
                        } label: {
                            TaskRow(task: task)
                        }
                    }
                }
            } header: {
                PageHeader(title: "Tasks", trailing: model.tasks.isEmpty ? nil : "\(openCount) open")
            }
        }
        .scrollBounceBehavior(.basedOnSize)
        .navigationTitle("Tasks")
        .sheet(isPresented: $adding) {
            AddTaskView(model: model)
        }
    }
}

struct TaskRow: View {
    let task: TaskItem

    var body: some View {
        HStack(spacing: 10) {
            CheckBadge(done: task.completed, size: 24)
            VStack(alignment: .leading, spacing: 2) {
                Text(task.title)
                    .font(.system(.body, design: .rounded).weight(.semibold))
                    .strikethrough(task.completed, color: Color.upflerMuted)
                    .foregroundStyle(task.completed ? Color.upflerMuted : Color.upflerInk)
                    .lineLimit(3)
                    .animation(.easeOut(duration: 0.25), value: task.completed)
                dueLabel
            }
            Spacer(minLength: 0)
        }
        .padding(.vertical, 4)
        .opacity(task.completed ? 0.7 : 1)
        .contentShape(Rectangle())
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(task.title)
        .accessibilityValue(task.completed ? "Completed" : "Not completed")
        .accessibilityAddTraits(.isToggle)
    }

    @ViewBuilder
    private var dueLabel: some View {
        switch task.due() {
        case .none:
            EmptyView()
        case .overdue:
            Label("Overdue", systemImage: "exclamationmark.circle.fill")
                .font(.caption2.weight(.semibold))
                .foregroundStyle(Color.upflerDanger)
        case .today(let date):
            Label(date.formatted(date: .omitted, time: .shortened), systemImage: "clock")
                .font(.caption2)
                .foregroundStyle(Color.upflerMuted)
        case .later(let date):
            Label(date.formatted(.dateTime.month(.abbreviated).day()), systemImage: "calendar")
                .font(.caption2)
                .foregroundStyle(Color.upflerMuted)
        }
    }
}
