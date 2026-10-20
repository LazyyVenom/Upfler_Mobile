import Foundation
import UpflerWatchKit
import WidgetKit

@MainActor
final class AppModel: ObservableObject {
    let session: SessionStore
    let today: TodayModel
    let focus: FocusModel
    private let link: PhoneLink
    private let runtime = FocusRuntime()

    init() {
        let defaults = UserDefaults(suiteName: "group.com.upfler.app.watch") ?? .standard
        let store = SessionStore(defaults: defaults)
        let api = APIClient(session: store)
        let dir = Self.containerURL()
        let queue = MutationQueue(fileURL: dir.appendingPathComponent("queue.json"), client: api)
        let model = TodayModel(
            session: store, api: api, queue: queue,
            snapshotURL: dir.appendingPathComponent("snapshot.json"),
            reloadWidgets: { WidgetCenter.shared.reloadAllTimelines() })
        session = store
        today = model
        focus = FocusModel(
            api: api, queue: queue, defaults: defaults, effects: runtime.effects)
        let focusModel = focus
        let previous = store.onSignOut
        store.onSignOut = {
            previous?()
            Task { @MainActor in focusModel.reset() }
        }
        link = PhoneLink(session: store) { Task { @MainActor in await model.sessionChanged() } }
    }

    func start() async {
        link.activate()
        await today.refresh()
        await focus.resumeIfNeeded()
    }

    static func containerURL() -> URL {
        let fm = FileManager.default
        if let url = fm.containerURL(
            forSecurityApplicationGroupIdentifier: "group.com.upfler.app.watch")
        {
            return url
        }
        return fm.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
    }
}
