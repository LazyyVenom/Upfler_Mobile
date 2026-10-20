import SwiftUI
import UpflerWatchKit
import WidgetKit

struct StreakEntry: TimelineEntry {
    let date: Date
    let data: ComplicationEntry
    var isPlaceholder = false
}

struct StreakProvider: TimelineProvider {
    func placeholder(in context: Context) -> StreakEntry {
        StreakEntry(date: Date(), data: ComplicationEntry(streak: 7, done: 3, total: 5), isPlaceholder: true)
    }

    func getSnapshot(in context: Context, completion: @escaping (StreakEntry) -> Void) {
        completion(current())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<StreakEntry>) -> Void) {
        let now = Date()
        let calendar = Calendar.current
        let next = calendar.date(byAdding: .minute, value: 30, to: now) ?? now
        var entries = [current(now)]
        if let midnight = calendar.nextDate(
            after: now, matching: DateComponents(hour: 0, minute: 0, second: 0),
            matchingPolicy: .nextTime)
        {
            entries.append(current(midnight))
        }
        completion(Timeline(entries: entries, policy: .after(next)))
    }

    private func current(_ date: Date = Date()) -> StreakEntry {
        let snapshot = SnapshotStore.load(from: SharedContainer.snapshotURL())
        return StreakEntry(date: date, data: ComplicationEntry(snapshot: snapshot, now: date))
    }
}

struct StreakWidgetView: View {
    @Environment(\.widgetFamily) private var family
    @Environment(\.widgetRenderingMode) private var renderingMode
    var entry: StreakEntry

    private var flame: Color {
        renderingMode == .fullColor ? Color(red: 0xFA / 255, green: 0xCC / 255, blue: 0x15 / 255) : .primary
    }

    private var description: String {
        "Streak \(entry.data.streak) days, \(entry.data.done) of \(entry.data.total) habits done"
    }

    var body: some View {
        content
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(description)
            .containerBackground(.fill.tertiary, for: .widget)
    }

    @ViewBuilder
    private var content: some View {
        switch family {
        case .accessoryRectangular:
            HStack(spacing: 6) {
                Image(systemName: "flame.fill")
                    .widgetAccentable()
                    .foregroundStyle(flame)
                VStack(alignment: .leading, spacing: 0) {
                    Text("Streak \(entry.data.streak) days")
                        .font(.headline)
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                    Text("\(entry.data.done)/\(entry.data.total) habits today")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                }
                Spacer(minLength: 0)
            }
        case .accessoryInline:
            Label("\(entry.data.streak) · \(entry.data.done)/\(entry.data.total)", systemImage: "flame.fill")
        default:
            Gauge(value: entry.data.progress) {
                Image(systemName: "flame.fill")
                    .widgetAccentable()
                    .foregroundStyle(flame)
            } currentValueLabel: {
                Text("\(entry.data.streak)")
            }
            .gaugeStyle(.accessoryCircular)
            .tint(.accentColor)
        }
    }
}

struct StreakWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "StreakWidget", provider: StreakProvider()) { entry in
            StreakWidgetView(entry: entry)
                .redacted(reason: entry.isPlaceholder ? .placeholder : [])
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
