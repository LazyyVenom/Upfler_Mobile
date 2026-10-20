import SwiftUI
import UpflerWatchKit

struct HabitsView: View {
    @ObservedObject var model: TodayModel

    private var doneCount: Int { model.habits.filter(\.isDone).count }

    var body: some View {
        List {
            if model.habits.isEmpty {
                if !model.loaded {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                        .listRowBackground(Color.clear)
                } else if model.loadFailed {
                    LoadFailedRow { await model.refresh() }
                } else {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("No habits found")
                        Text("Add one on your iPhone")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }
            } else {
                Text("\(doneCount)/\(model.habits.count) today")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(Color.accentColor)
                    .listRowBackground(Color.clear)
                if model.pendingSync > 0 {
                    SyncHintRow()
                }
                ForEach(model.habits) { habit in
                    Button {
                        Task { await model.toggleHabit(habit.id) }
                    } label: {
                        HabitRow(habit: habit)
                    }
                }
            }
        }
        .navigationTitle("Habits")
    }
}

struct HabitRow: View {
    let habit: Habit

    private var showsProgress: Bool { habit.targetValue > 1 || habit.unitAbbreviation != nil }

    private var unit: String { habit.unitAbbreviation.map { " \($0)" } ?? "" }

    private var progressText: String {
        "\(Self.format(habit.value))/\(Self.format(habit.targetValue))\(unit)"
    }

    private var accessibilityValue: String {
        if habit.isDone { return "Done" }
        if showsProgress {
            return "\(Self.format(habit.value)) of \(Self.format(habit.targetValue))\(unit)"
        }
        return "Not done"
    }

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(habit.name)
                    .font(.body.weight(.semibold))
                    .foregroundStyle(habit.isDone ? Color.secondary : Color.primary)
                if habit.streak > 0 {
                    Label("\(habit.streak)", systemImage: "flame.fill")
                        .font(.caption2)
                        .foregroundStyle(Color.upflerWarning)
                }
                if showsProgress {
                    Text(progressText)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                    if habit.targetValue > 1 {
                        ProgressView(value: min(max(habit.value, 0), habit.targetValue), total: habit.targetValue)
                            .tint(Color.accentColor)
                    }
                }
            }
            Spacer()
            Image(systemName: habit.isDone ? "checkmark.circle.fill" : "circle")
                .foregroundStyle(habit.isDone ? Color.accentColor : Color.secondary)
        }
        .contentShape(Rectangle())
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(habit.name)
        .accessibilityValue(accessibilityValue)
        .accessibilityAddTraits(.isToggle)
    }

    private static func format(_ v: Double) -> String {
        v.formatted(.number.precision(.fractionLength(0...1)))
    }
}
