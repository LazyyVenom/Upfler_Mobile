import SwiftUI
import UpflerWatchKit
import WidgetKit

struct StreakEntry: TimelineEntry {
    let date: Date
    let data: ComplicationEntry
}

struct StreakProvider: TimelineProvider {
    func placeholder(in context: Context) -> StreakEntry {
        StreakEntry(date: Date(), data: ComplicationEntry(streak: 0, done: 0, total: 0))
    }

    func getSnapshot(in context: Context, completion: @escaping (StreakEntry) -> Void) {
        completion(current())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<StreakEntry>) -> Void) {
        let next = Calendar.current.date(byAdding: .minute, value: 30, to: Date()) ?? Date()
        completion(Timeline(entries: [current()], policy: .after(next)))
    }

    private func current() -> StreakEntry {
        let snapshot = SnapshotStore.load(from: SharedContainer.snapshotURL())
        return StreakEntry(date: Date(), data: ComplicationEntry(snapshot: snapshot))
    }
}

struct StreakWidgetView: View {
    @Environment(\.widgetFamily) private var family
    var entry: StreakEntry

    var body: some View {
        switch family {
        case .accessoryRectangular:
            HStack(spacing: 4) {
                Image(systemName: "flame.fill")
                Text("\(entry.data.streak) · \(entry.data.done)/\(entry.data.total) habits")
            }
            .containerBackground(.fill.tertiary, for: .widget)
        case .accessoryInline:
            Label("\(entry.data.streak) · \(entry.data.done)/\(entry.data.total)", systemImage: "flame.fill")
                .containerBackground(.fill.tertiary, for: .widget)
        default:
            Gauge(value: entry.data.progress) {
                Image(systemName: "flame.fill")
            } currentValueLabel: {
                Text("\(entry.data.streak)")
            }
            .gaugeStyle(.accessoryCircular)
            .containerBackground(.fill.tertiary, for: .widget)
        }
    }
}

struct StreakWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "StreakWidget", provider: StreakProvider()) { entry in
            StreakWidgetView(entry: entry)
        }
        .configurationDisplayName("Streak")
        .description("Your habit streak.")
        .supportedFamilies([.accessoryCircular, .accessoryRectangular, .accessoryInline])
    }
}

@main
struct UpflerWatchComplicationBundle: WidgetBundle {
    var body: some Widget {
        StreakWidget()
    }
}
