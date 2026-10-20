import SwiftUI
import UpflerWatchKit

struct GoalsView: View {
    @ObservedObject var model: TodayModel

    var body: some View {
        List {
            if model.goals.isEmpty {
                if !model.loaded {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                        .listRowBackground(Color.clear)
                } else if model.loadFailed {
                    LoadFailedRow { await model.refresh() }
                } else {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("No long-term goals set")
                        Text("Add one on your iPhone")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }
            } else {
                ForEach(model.goals) { goal in
                    GoalCard(goal: goal)
                }
            }
        }
        .navigationTitle("Goals")
    }
}

struct GoalCard: View {
    let goal: Goal

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(goal.title)
                .font(.body.weight(.semibold))
            if let reminder = goal.reminderText {
                Text(reminder)
                    .font(.footnote.italic())
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
