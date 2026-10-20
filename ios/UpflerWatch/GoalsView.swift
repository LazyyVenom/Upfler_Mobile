import SwiftUI
import UpflerWatchKit

struct GoalsView: View {
    @ObservedObject var model: TodayModel

    var body: some View {
        NavigationStack {
            List {
                if model.goals.isEmpty {
                    Text("No goals yet — add one on your iPhone")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(model.goals) { goal in
                        GoalCard(goal: goal)
                    }
                }
            }
            .navigationTitle("Goals")
        }
    }
}

struct GoalCard: View {
    let goal: Goal

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(goal.title)
                .font(.headline)
            if let reminder = goal.reminderText {
                Text(reminder)
                    .font(.body.italic())
                    .foregroundStyle(.secondary)
                    .lineLimit(4)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
