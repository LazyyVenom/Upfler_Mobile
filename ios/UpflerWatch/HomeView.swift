import SwiftUI
import UpflerWatchKit

struct HomeView: View {
    @ObservedObject var model: TodayModel
    @Environment(\.isLuminanceReduced) private var dimmed
    @State private var lingering: Set<UUID> = []

    private var progress: DayProgress { model.progress }

    private var quickLog: [Habit] {
        model.habits.filter { !$0.isDone || lingering.contains($0.id) }
    }

    private var petName: String { model.pet?.displayName ?? "Your pet" }

    var body: some View {
        ScrollView {
            VStack(spacing: 8) {
                StatusBadge(model: model)
                hero
                summary
                if !quickLog.isEmpty {
                    PageHeader(title: "Quick log", trailing: nil)
                        .padding(.top, 6)
                    ForEach(quickLog) { habit in
                        QuickLogRow(habit: habit) { log(habit) }
                            .transition(.asymmetric(
                                insertion: .opacity,
                                removal: .scale(scale: 0.8).combined(with: .opacity)))
                    }
                } else if progress.isAllDone {
                    Text("Every habit is logged. See you tomorrow.")
                        .font(.footnote)
                        .foregroundStyle(Color.upflerMuted)
                        .multilineTextAlignment(.center)
                        .padding(.top, 4)
                }
            }
            .padding(.horizontal, 4)
            .padding(.bottom, model.undo == nil ? 0 : 44)
            .animation(.snappy, value: quickLog.map(\.id))
        }
        .scrollBounceBehavior(.basedOnSize)
        .overlay(alignment: .bottom) {
            UndoBanner(model: model)
                .animation(.snappy, value: model.undo?.id)
        }
        .navigationTitle("Today")
        .containerBackground(PageTint.gradient(.upflerInk), for: .tabView)
    }

    private var hero: some View {
        VStack(spacing: 8) {
            PixelPetView(pet: model.pet, reaction: model.reaction, animate: !dimmed)
                .frame(width: 104, height: 104)
                .phaseAnimator([1.0, 1.08, 1.0], trigger: progress.isAllDone) { view, scale in
                    view.scaleEffect(progress.isAllDone ? scale : 1)
                } animation: { _ in .spring(response: 0.3, dampingFraction: 0.5) }
            if !progress.isEmpty {
                HStack(spacing: 6) {
                    ProgressLine(progress: progress.fraction, height: 4)
                        .animation(.spring(response: 0.7, dampingFraction: 0.8), value: progress.fraction)
                        .opacity(dimmed ? 0.6 : 1)
                    Text("\(progress.done)/\(progress.total)")
                        .font(.system(.caption2, design: .rounded).weight(.semibold))
                        .monospacedDigit()
                        .foregroundStyle(Color.upflerMuted)
                        .contentTransition(.numericText(value: Double(progress.done)))
                }
                .frame(width: 128)
            }
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Today's habits")
        .accessibilityValue(
            progress.isEmpty ? "Nothing due" : "\(progress.done) of \(progress.total) done")
    }

    private var summary: some View {
        VStack(spacing: 2) {
            HStack(spacing: 8) {
                Text(progress.headline)
                    .font(.system(.title3, design: .rounded).weight(.bold))
                    .foregroundStyle(Color.upflerInk)
                    .contentTransition(.numericText())
                StreakPill(streak: progress.streak)
            }
            Text(model.reaction.caption(for: petName, progress: progress))
                .font(.caption2)
                .foregroundStyle(Color.upflerMuted)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .animation(.snappy, value: progress)
    }

    private func log(_ habit: Habit) {
        let id = habit.id
        if !habit.isDone {
            lingering.insert(id)
            Task {
                try? await Task.sleep(nanoseconds: 1_100_000_000)
                withAnimation(.snappy) { _ = lingering.remove(id) }
            }
        }
        Task { await model.toggleHabit(id) }
    }
}

struct QuickLogRow: View {
    let habit: Habit
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                CheckBadge(done: habit.isDone)
                VStack(alignment: .leading, spacing: 1) {
                    Text(habit.name)
                        .font(.system(.body, design: .rounded).weight(.semibold))
                        .lineLimit(2)
                        .foregroundStyle(habit.isDone ? Color.upflerMuted : Color.upflerInk)
                        .strikethrough(habit.isDone, color: Color.upflerMuted)
                    if habit.isQuantity {
                        Text(habit.isDone ? habit.progressText : "Tap to finish · \(habit.progressText)")
                            .font(.caption2)
                            .foregroundStyle(Color.upflerMuted)
                            .lineLimit(1)
                        ProgressLine(progress: habit.fraction, height: 3)
                            .padding(.top, 3)
                            .animation(.easeOut(duration: 0.3), value: habit.fraction)
                    }
                }
                Spacer(minLength: 0)
            }
            .padding(.vertical, 10)
            .padding(.horizontal, 10)
            .frame(maxWidth: .infinity, minHeight: 50, alignment: .leading)
            .background(RoundedRectangle(cornerRadius: 14).fill(Color.upflerSurface))
            .contentShape(RoundedRectangle(cornerRadius: 14))
        }
        .buttonStyle(PressScaleStyle())
        .disabled(habit.isDone)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(habit.name)
        .accessibilityValue(habit.isDone ? "Done" : (habit.isQuantity ? habit.progressText : "Not done"))
        .accessibilityHint(habit.isDone ? "" : "Marks it done")
        .accessibilityAddTraits(.isButton)
    }
}

struct PressScaleStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.96 : 1)
            .animation(.snappy(duration: 0.15), value: configuration.isPressed)
    }
}
