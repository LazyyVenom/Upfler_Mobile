import SwiftUI
import UpflerWatchKit

struct HabitsView: View {
    @ObservedObject var model: TodayModel

    private var doneCount: Int { model.habits.filter(\.isDone).count }

    var body: some View {
        NavigationStack {
            List {
                if model.habits.isEmpty {
                    Text("No habits yet")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(model.habits) { habit in
                        Button {
                            Task { await model.toggleHabit(habit.id) }
                        } label: {
                            HabitRow(habit: habit)
                        }
                    }
                }
            }
            .navigationTitle("\(doneCount)/\(model.habits.count) done")
        }
    }
}

struct HabitRow: View {
    let habit: Habit

    private var progress: String? {
        guard habit.targetValue > 1 else { return nil }
        let unit = habit.unitAbbreviation.map { " \($0)" } ?? ""
        return "\(Self.format(habit.value))/\(Self.format(habit.targetValue))\(unit)"
    }

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(habit.name)
                    .lineLimit(2)
                if let progress {
                    Text(progress)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }
            Spacer()
            Image(systemName: habit.isDone ? "checkmark.circle.fill" : "circle")
                .foregroundStyle(habit.isDone ? Color.accentColor : Color.secondary)
        }
    }

    private static func format(_ v: Double) -> String {
        v == v.rounded() ? String(Int(v)) : String(format: "%.1f", v)
    }
}
