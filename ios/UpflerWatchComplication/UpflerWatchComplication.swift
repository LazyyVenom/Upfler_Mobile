import RelevanceKit
import SwiftUI
import UpflerWatchKit
import WidgetKit

struct UpflerEntry: TimelineEntry {
    let date: Date
    let face: WidgetFace
    var relevance: TimelineEntryRelevance?
    var isPlaceholder = false

    init(_ moment: WidgetMoment, isPlaceholder: Bool = false) {
        date = moment.date
        face = moment.face
        relevance =
            moment.score > 0
            ? TimelineEntryRelevance(score: moment.score, duration: moment.duration) : nil
        self.isPlaceholder = isPlaceholder
    }
}

enum SharedState {
    static func moments(now: Date = Date()) -> [WidgetMoment] {
        WidgetTimeline.moments(
            focus: FocusLiveStore.load(from: SharedContainer.focusURL()),
            counts: ComplicationStore.load(from: SharedContainer.complicationURL()), now: now)
    }

    static func current(now: Date = Date()) -> UpflerEntry {
        UpflerEntry(moments(now: now).first ?? WidgetMoment(date: now, face: .habits(ComplicationEntry(counts: nil))))
    }

    static func timeline(now: Date = Date()) -> Timeline<UpflerEntry> {
        let next = Calendar.current.date(byAdding: .minute, value: 30, to: now) ?? now
        return Timeline(entries: moments(now: now).map { UpflerEntry($0) }, policy: .after(next))
    }
}

struct StreakProvider: TimelineProvider {
    func placeholder(in context: Context) -> UpflerEntry {
        UpflerEntry(
            WidgetMoment(date: Date(), face: .habits(ComplicationEntry(streak: 7, done: 3, total: 5))),
            isPlaceholder: true)
    }

    func getSnapshot(in context: Context, completion: @escaping (UpflerEntry) -> Void) {
        completion(SharedState.current())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<UpflerEntry>) -> Void) {
        completion(SharedState.timeline())
    }
}

struct FocusProvider: TimelineProvider {
    func placeholder(in context: Context) -> UpflerEntry {
        let now = Date()
        return UpflerEntry(
            WidgetMoment(
                date: now,
                face: .running(
                    start: now, end: now.addingTimeInterval(1500), planned: 1500, habit: nil)),
            isPlaceholder: true)
    }

    func getSnapshot(in context: Context, completion: @escaping (UpflerEntry) -> Void) {
        if context.isPreview {
            completion(placeholder(in: context))
            return
        }
        completion(SharedState.current())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<UpflerEntry>) -> Void) {
        completion(SharedState.timeline())
    }

    @available(watchOS 11.0, *)
    func relevance() async -> WidgetRelevance<Void> {
        let now = Date()
        guard
            let window = WidgetTimeline.relevantWindow(
                focus: FocusLiveStore.load(from: SharedContainer.focusURL()), now: now)
        else { return WidgetRelevance([]) }
        let context: RelevantContext
        if #available(watchOS 26.0, *) {
            context = .date(interval: window, kind: .default)
        } else {
            context = .date(from: window.start, to: window.end)
        }
        return WidgetRelevance([WidgetRelevanceAttribute(context: context)])
    }
}

struct UpflerWidgetView: View {
    @Environment(\.widgetFamily) private var family
    @Environment(\.widgetRenderingMode) private var renderingMode
    var entry: UpflerEntry
    var focusOnly = false

    private var flame: Color {
        renderingMode == .fullColor ? Color.upflerFlame : .primary
    }

    private var ring: Color {
        renderingMode == .fullColor ? Color.upflerInk : .primary
    }

    var body: some View {
        Group {
            switch entry.face {
            case .habits(let data):
                if focusOnly {
                    FocusIdleView(flame: flame)
                } else {
                    HabitsFaceView(data: data, family: family, flame: flame, ring: ring)
                }
            default:
                FocusFaceView(face: entry.face, family: family, flame: flame, ring: ring)
                    .widgetURL(WidgetLinks.focus)
            }
        }
        .containerBackground(.fill.tertiary, for: .widget)
    }
}

struct FocusIdleView: View {
    let flame: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack(spacing: 4) {
                Image(systemName: "timer")
                    .foregroundStyle(flame)
                    .widgetAccentable()
                Text("Focus")
            }
            .font(.system(.headline, design: .rounded))
            Text("Tap to start a session")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .widgetURL(WidgetLinks.focus)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Focus, tap to start a session")
    }
}

struct FocusFaceView: View {
    let face: WidgetFace
    let family: WidgetFamily
    let flame: Color
    let ring: Color

    var body: some View {
        content
            .accessibilityElement(children: .combine)
    }

    @ViewBuilder
    private var content: some View {
        switch family {
        case .accessoryRectangular: rectangular
        case .accessoryInline: inline
        case .accessoryCorner: corner
        default: circular
        }
    }

    private var habit: String? {
        switch face {
        case .running(_, _, _, let habit), .paused(_, _, let habit), .finished(let habit):
            return habit
        case .habits:
            return nil
        }
    }

    private var title: String {
        if let habit, !habit.isEmpty { return habit }
        return "Focus"
    }

    private var symbol: String {
        switch face {
        case .paused: return "pause.fill"
        case .finished: return "checkmark"
        default: return "timer"
        }
    }

    private func countdown(_ start: Date, _ end: Date, planned: Int) -> Text {
        Text(timerInterval: start...end, countsDown: true, showsHours: planned >= 3600)
    }

    @ViewBuilder
    private var circular: some View {
        switch face {
        case .running(let start, let end, let planned, _):
            ProgressView(timerInterval: start...end, countsDown: false) {
                Image(systemName: "timer")
            } currentValueLabel: {
                countdown(start, end, planned: planned)
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .monospacedDigit()
                    .multilineTextAlignment(.center)
                    .minimumScaleFactor(0.5)
            }
            .progressViewStyle(.circular)
            .tint(flame)
            .widgetAccentable()
        case .paused(let remaining, let planned, _):
            Gauge(value: progress(remaining, planned)) {
                Image(systemName: "pause.fill")
            } currentValueLabel: {
                VStack(spacing: -1) {
                    Image(systemName: "pause.fill")
                        .font(.system(size: 9, weight: .bold))
                        .foregroundStyle(flame)
                        .widgetAccentable()
                    Text(FocusTimer.display(remaining))
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .monospacedDigit()
                        .minimumScaleFactor(0.5)
                }
            }
            .gaugeStyle(.accessoryCircularCapacity)
            .tint(ring)
        default:
            Gauge(value: 1) {
                Image(systemName: "checkmark")
            } currentValueLabel: {
                Image(systemName: "checkmark")
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(flame)
                    .widgetAccentable()
            }
            .gaugeStyle(.accessoryCircularCapacity)
            .tint(flame)
        }
    }

    @ViewBuilder
    private var corner: some View {
        switch face {
        case .running(let start, let end, let planned, _):
            countdown(start, end, planned: planned)
                .font(.system(size: 13, weight: .bold, design: .rounded))
                .monospacedDigit()
                .multilineTextAlignment(.center)
                .minimumScaleFactor(0.5)
                .widgetLabel {
                    ProgressView(timerInterval: start...end, countsDown: false) {
                        Text("Focus")
                    } currentValueLabel: {
                        EmptyView()
                    }
                    .tint(flame)
                }
        case .paused(let remaining, let planned, _):
            Image(systemName: "pause.fill")
                .font(.title3.weight(.bold))
                .foregroundStyle(flame)
                .widgetAccentable()
                .widgetLabel {
                    Gauge(value: progress(remaining, planned)) {
                        Text("Focus")
                    } currentValueLabel: {
                        Text(FocusTimer.display(remaining))
                    } minimumValueLabel: {
                        Text(FocusTimer.display(remaining))
                    } maximumValueLabel: {
                        Text("")
                    }
                    .tint(ring)
                }
        default:
            Image(systemName: "checkmark")
                .font(.title3.weight(.bold))
                .foregroundStyle(flame)
                .widgetAccentable()
                .widgetLabel("Focus done")
        }
    }

    @ViewBuilder
    private var inline: some View {
        switch face {
        case .running(let start, let end, let planned, _):
            Label {
                countdown(start, end, planned: planned)
            } icon: {
                Image(systemName: "timer")
            }
        case .paused(let remaining, _, _):
            Label("Paused \(FocusTimer.display(remaining))", systemImage: "pause.fill")
        default:
            Label("Focus done", systemImage: "checkmark.circle.fill")
        }
    }

    private var rectangular: some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack(spacing: 4) {
                Image(systemName: symbol)
                    .foregroundStyle(flame)
                    .widgetAccentable()
                Text(title)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            }
            .font(.system(.headline, design: .rounded))
            switch face {
            case .running(let start, let end, let planned, _):
                countdown(start, end, planned: planned)
                    .font(.system(.title2, design: .rounded).weight(.bold))
                    .monospacedDigit()
                ProgressView(timerInterval: start...end, countsDown: false) {
                    EmptyView()
                } currentValueLabel: {
                    EmptyView()
                }
                .progressViewStyle(.linear)
                .tint(flame)
                .widgetAccentable()
            case .paused(let remaining, let planned, _):
                HStack(alignment: .firstTextBaseline, spacing: 4) {
                    Text(FocusTimer.display(remaining))
                        .font(.system(.title2, design: .rounded).weight(.bold))
                        .monospacedDigit()
                        .foregroundStyle(.secondary)
                    Text("Paused")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                Gauge(value: progress(remaining, planned)) { EmptyView() }
                    .gaugeStyle(.accessoryLinearCapacity)
                    .tint(ring)
            default:
                Text("Focus done")
                    .font(.system(.title3, design: .rounded).weight(.bold))
                Gauge(value: 1) { EmptyView() }
                    .gaugeStyle(.accessoryLinearCapacity)
                    .tint(flame)
                    .widgetAccentable()
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func progress(_ remaining: Int, _ planned: Int) -> Double {
        planned > 0 ? min(1, max(0, 1 - Double(remaining) / Double(planned))) : 0
    }
}

struct HabitsFaceView: View {
    let data: ComplicationEntry
    let family: WidgetFamily
    let flame: Color
    let ring: Color

    var body: some View {
        content
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(data.accessibilityText)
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
                if let detail = data.detailText {
                    Text(detail)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                }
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
        StaticConfiguration(kind: WidgetKinds.today, provider: StreakProvider()) { entry in
            UpflerWidgetView(entry: entry)
                .redacted(reason: entry.isPlaceholder ? .placeholder : [])
        }
        .configurationDisplayName("Today")
        .description("Your streak and today's habit progress, or your focus timer while it runs.")
        .supportedFamilies([
            .accessoryCircular, .accessoryRectangular, .accessoryInline, .accessoryCorner,
        ])
    }
}

struct FocusWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: WidgetKinds.focus, provider: FocusProvider()) { entry in
            UpflerWidgetView(entry: entry, focusOnly: true)
                .redacted(reason: entry.isPlaceholder ? .placeholder : [])
        }
        .configurationDisplayName("Focus")
        .description("Your focus timer, live while a session runs.")
        .supportedFamilies([.accessoryRectangular])
    }
}

@main
struct UpflerWatchComplicationBundle: WidgetBundle {
    var body: some Widget {
        StreakWidget()
        FocusWidget()
    }
}
