import SwiftUI
import UpflerWatchKit

struct HabitsView: View {
    @ObservedObject var model: TodayModel
    @State private var order: [UUID] = []

    private var doneIds: [UUID] { model.habits.filter(\.isDone).map(\.id) }

    private var rows: [Habit] {
        let byId = Dictionary(model.habits.map { ($0.id, $0) }, uniquingKeysWith: { a, _ in a })
        let known = order.compactMap { byId[$0] }
        let fresh = Habit.ordered(model.habits.filter { !order.contains($0.id) })
        return known + fresh
    }

    var body: some View {
        Group {
            if model.habits.isEmpty {
                PetMessageView(
                    pet: model.pet, reaction: .happy, title: "No habits yet",
                    message: "Add one on your iPhone.")
            } else {
                List {
                    Section {
                        if model.isOffline || model.pendingSync > 0 {
                            StatusBadge(model: model)
                                .frame(maxWidth: .infinity)
                                .listRowBackground(Color.clear)
                        }
                        ForEach(rows) { habit in
                            if habit.isQuantity {
                                NavigationLink {
                                    HabitDetailView(model: model, habitId: habit.id)
                                } label: {
                                    HabitRow(habit: habit)
                                }
                            } else {
                                Button {
                                    Task { await model.toggleHabit(habit.id) }
                                } label: {
                                    HabitRow(habit: habit)
                                }
                            }
                        }
                    } header: {
                        SectionCount(text: "\(model.progress.done)/\(model.progress.total)")
                            .accessibilityLabel(
                                "\(model.progress.done) of \(model.progress.total) done")
                    }
                }
                .scrollBounceBehavior(.basedOnSize)
            }
        }
        .navigationTitle("Habits")
        .onAppear { order = Habit.ordered(model.habits).map(\.id) }
        .task(id: doneIds) {
            try? await Task.sleep(nanoseconds: 900_000_000)
            guard !Task.isCancelled else { return }
            withAnimation(.snappy) { order = Habit.ordered(model.habits).map(\.id) }
        }
    }
}

struct HabitRow: View {
    let habit: Habit

    var body: some View {
        HStack(spacing: 10) {
            CheckBadge(done: habit.isDone)
            VStack(alignment: .leading, spacing: 2) {
                Text(habit.name)
                    .font(.system(.body, design: .rounded).weight(.semibold))
                    .foregroundStyle(habit.isDone ? Color.upflerMuted : Color.upflerInk)
                    .lineLimit(2)
                HStack(spacing: 6) {
                    if habit.isQuantity {
                        Text(habit.progressText)
                            .monospacedDigit()
                    }
                    if habit.streak > 0 {
                        Label("\(habit.streak)", systemImage: "flame.fill")
                            .labelStyle(FlameLabelStyle())
                    }
                }
                .font(.caption2)
                .foregroundStyle(Color.upflerMuted)
                if habit.isQuantity, !habit.isDone {
                    ProgressLine(progress: habit.fraction, height: 3)
                        .padding(.top, 2)
                        .animation(.easeOut(duration: 0.3), value: habit.fraction)
                }
            }
            Spacer(minLength: 0)
        }
        .padding(.vertical, 4)
        .contentShape(Rectangle())
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(habit.name)
        .accessibilityValue(accessibilityValue)
        .accessibilityAddTraits(habit.isQuantity ? [] : .isToggle)
    }

    private var accessibilityValue: String {
        var parts: [String] = []
        if habit.isDone {
            parts.append("Done")
        } else if habit.isQuantity {
            let unit = habit.unitAbbreviation.map { " \($0)" } ?? ""
            parts.append(
                "\(Habit.format(habit.value)) of \(Habit.format(habit.targetValue))\(unit)")
        } else {
            parts.append("Not done")
        }
        if habit.streak > 0 { parts.append("\(habit.streak) day streak") }
        return parts.joined(separator: ", ")
    }
}

struct FlameLabelStyle: LabelStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: 2) {
            configuration.icon.foregroundStyle(Color.upflerFlame)
            configuration.title
        }
    }
}

struct HabitDetailView: View {
    @ObservedObject var model: TodayModel
    let habitId: UUID
    @Environment(\.dismiss) private var dismiss
    @State private var value: Double = 0
    @State private var loaded = false
    @State private var saving = false
    @FocusState private var crownFocused: Bool

    private var habit: Habit? { model.habits.first { $0.id == habitId } }

    var body: some View {
        if let habit {
            content(habit)
                .onAppear {
                    if !loaded {
                        value = habit.value
                        loaded = true
                    }
                }
        } else {
            PetMessageView(
                pet: model.pet, reaction: .content, title: "Habit not found",
                message: "It may have been removed on your iPhone.")
        }
    }

    private func content(_ habit: Habit) -> some View {
        let range = habit.crownRange
        let step = habit.step
        let fraction = habit.targetValue > 0 ? min(1, value / habit.targetValue) : (value > 0 ? 1 : 0)
        let changed = value != habit.value
        return VStack(spacing: 6) {
            VStack(spacing: 4) {
                Spacer(minLength: 0)
                Text(Habit.format(value))
                    .font(.system(size: 52, weight: .bold, design: .rounded))
                    .monospacedDigit()
                    .contentTransition(.numericText(value: value))
                    .minimumScaleFactor(0.4)
                    .lineLimit(1)
                Text("of \(Habit.format(habit.targetValue))\(habit.unitAbbreviation.map { " \($0)" } ?? "")")
                    .font(.caption2)
                    .foregroundStyle(Color.upflerMuted)
                    .lineLimit(1)
                ProgressLine(progress: fraction, height: 4)
                    .animation(.snappy, value: fraction)
                    .padding(.horizontal, 20)
                    .padding(.top, 4)
                Spacer(minLength: 0)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .contentShape(Rectangle())
            .focusable(true)
            .focused($crownFocused)
            .focusEffectDisabled()
            .digitalCrownRotation(
                $value, from: range.lowerBound, through: range.upperBound, by: step,
                sensitivity: .medium, isContinuous: false, isHapticFeedbackEnabled: true)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(habit.name)
            .accessibilityValue("\(Habit.format(value)) of \(Habit.format(habit.targetValue))")
            .accessibilityAdjustableAction { direction in
                switch direction {
                case .increment: bump(step, range)
                case .decrement: bump(-step, range)
                @unknown default: break
                }
            }
            HStack(spacing: 6) {
                stepper("minus", label: "Decrease") { bump(-step, range) }
                    .disabled(value <= range.lowerBound)
                action(habit, changed: changed)
                stepper("plus", label: "Increase") { bump(step, range) }
                    .disabled(value >= range.upperBound)
            }
        }
        .padding(.horizontal, 4)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .onAppear { crownFocused = true }
        .navigationTitle(habit.name)
    }

    @ViewBuilder
    private func action(_ habit: Habit, changed: Bool) -> some View {
        if changed {
            Button {
                save(habit, value)
            } label: {
                Text(saving ? "Saving…" : "Save")
            }
            .buttonStyle(QuietButtonStyle(prominent: true))
            .disabled(saving)
            .accessibilityLabel("Save \(Habit.format(value))")
        } else if !habit.isDone {
            Button {
                value = habit.targetValue
                save(habit, habit.targetValue)
            } label: {
                Label("Done", systemImage: "checkmark")
            }
            .buttonStyle(QuietButtonStyle(prominent: true))
            .disabled(saving)
            .accessibilityLabel("Complete")
        } else {
            Label("Done", systemImage: "checkmark")
                .font(.system(.footnote, design: .rounded).weight(.semibold))
                .foregroundStyle(Color.upflerMuted)
                .frame(maxWidth: .infinity, minHeight: 40)
        }
    }

    private func stepper(_ symbol: String, label: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: symbol)
                .font(.system(size: 14, weight: .bold))
        }
        .buttonStyle(QuietButtonStyle())
        .frame(width: 44)
        .accessibilityLabel(label)
    }

    private func bump(_ delta: Double, _ range: ClosedRange<Double>) {
        let next = ((value + delta) / abs(delta)).rounded() * abs(delta)
        withAnimation(.snappy) { value = min(max(next, range.lowerBound), range.upperBound) }
        Haptics.play(.click)
    }

    private func save(_ habit: Habit, _ target: Double) {
        guard !saving else { return }
        saving = true
        Task {
            await model.setHabit(habit.id, value: target, recordUndo: false)
            saving = false
            dismiss()
        }
    }
}
