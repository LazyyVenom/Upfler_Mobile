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
        let counts = ComplicationStore.load(from: SharedContainer.complicationURL())
        return StreakEntry(date: date, data: ComplicationEntry(counts: counts, now: date))
    }
}

struct StreakWidgetView: View {
    @Environment(\.widgetFamily) private var family
    @Environment(\.widgetRenderingMode) private var renderingMode
    var entry: StreakEntry

    private var data: ComplicationEntry { entry.data }

    private var flame: Color {
        renderingMode == .fullColor ? Color.upflerFlame : .primary
    }

    private var ring: Color {
        renderingMode == .fullColor ? Color.upflerInk : .primary
    }

    var body: some View {
        content
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(data.accessibilityText)
            .containerBackground(.fill.tertiary, for: .widget)
    }

    @ViewBuilder
    private var content: some View {
        switch family {
        case .accessoryRectangular:
            rectangular
        case .accessoryInline:
            Label(data.inlineText, systemImage: data.isAllDone ? "checkmark.circle.fill" : "flame.fill")
        case .accessoryCorner:
            Image(systemName: data.isAllDone ? "checkmark" : "flame.fill")
                .font(.title3.weight(.bold))
                .foregroundStyle(data.isAllDone ? ring : flame)
                .widgetAccentable()
                .widgetLabel {
                    Gauge(value: data.progress) {
                        Text("Habits")
                    } currentValueLabel: {
                        Text(data.countText)
                    } minimumValueLabel: {
                        Text("\(data.streak)")
                    } maximumValueLabel: {
                        Text("")
                    }
                    .tint(ring)
                }
        default:
            circular
        }
    }

    private var circular: some View {
        Gauge(value: data.progress) {
            Image(systemName: "flame.fill")
        } currentValueLabel: {
            VStack(spacing: -2) {
                Image(systemName: data.isAllDone ? "checkmark" : "flame.fill")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(data.isAllDone ? ring : flame)
                    .widgetAccentable()
                Text("\(data.streak)")
                    .font(.system(size: 17, weight: .bold, design: .rounded))
                    .minimumScaleFactor(0.6)
            }
        }
        .gaugeStyle(.accessoryCircularCapacity)
        .tint(ring)
    }

    private var rectangular: some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack(spacing: 4) {
                Image(systemName: "flame.fill")
                    .foregroundStyle(flame)
                    .widgetAccentable()
                Text("\(data.streak) day streak")
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            }
            .font(.system(.headline, design: .rounded))
            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Text(data.countText)
                    .font(.system(.title3, design: .rounded).weight(.bold))
                    .monospacedDigit()
                Text(data.detailText)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            }
            Gauge(value: data.progress) { EmptyView() }
                .gaugeStyle(.accessoryLinearCapacity)
                .tint(ring)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct StreakWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "StreakWidget", provider: StreakProvider()) { entry in
            StreakWidgetView(entry: entry)
                .redacted(reason: entry.isPlaceholder ? .placeholder : [])
        }
        .configurationDisplayName("Today")
        .description("Your streak and today's habit progress.")
        .supportedFamilies([
            .accessoryCircular, .accessoryRectangular, .accessoryInline, .accessoryCorner,
        ])
    }
}

@main
struct UpflerWatchComplicationBundle: WidgetBundle {
    var body: some Widget {
        StreakWidget()
    }
}
