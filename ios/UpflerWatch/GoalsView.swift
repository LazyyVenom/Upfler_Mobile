import SwiftUI
import UpflerWatchKit

struct GoalsView: View {
    @ObservedObject var model: TodayModel

    var body: some View {
        Group {
            if model.goals.isEmpty {
                PetMessageView(
                    pet: model.pet, reaction: .content, title: "No goals yet",
                    message: "Set a long-term goal on your iPhone to keep it on your wrist.")
            } else {
                ScrollView {
                    VStack(spacing: 8) {
                        PageHeader(title: "Goals", trailing: "\(model.goals.count)")
                        ForEach(model.goals) { goal in
                            GoalCard(goal: goal)
                        }
                    }
                    .padding(.horizontal, 4)
                }
            }
        }
        .navigationTitle("Goals")
    }
}

struct GoalCard: View {
    let goal: Goal

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .top, spacing: 6) {
                Image(systemName: "scope")
                    .font(.footnote.weight(.bold))
                    .foregroundStyle(Color.upflerMuted)
                Text(goal.title)
                    .font(.system(.body, design: .rounded).weight(.semibold))
                    .foregroundStyle(Color.upflerInk)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if let reminder = goal.reminderText {
                Text("“\(reminder)”")
                    .font(.footnote.italic())
                    .foregroundStyle(Color.upflerMuted)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.leading, 8)
                    .overlay(alignment: .leading) {
                        Capsule().fill(Color.upflerTrack).frame(width: 2)
                    }
            }
        }
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 14).fill(Color.upflerSurface))
        .accessibilityElement(children: .combine)
    }
}
