import Foundation
import UpflerWatchKit
import WatchKit
import WidgetKit

@MainActor
final class AppModel: ObservableObject {
    let session: SessionStore
    let today: TodayModel
    let focus: FocusModel
    private let link: PhoneLink
    private let runtime = FocusRuntime()

    init() {
        let defaults = UserDefaults(suiteName: "group.com.upfler.app.companion") ?? .standard
        let store = SessionStore(defaults: defaults)
        let api = APIClient(session: store)
        let dir = SharedContainer.privateDirectory()
        let queue = MutationQueue(fileURL: dir.appendingPathComponent("queue.json"), client: api)
        let model = TodayModel(
            session: store, api: api, queue: queue,
            snapshotURL: dir.appendingPathComponent("snapshot.json"),
            complicationURL: SharedContainer.complicationURL(),
            reloadWidgets: { WidgetCenter.shared.reloadAllTimelines() },
            haptic: { Haptics.feedback($0) })
        session = store
        today = model
        var effects = runtime.effects
        effects.publish = { live in
            FocusLiveStore.save(live, to: SharedContainer.focusURL())
            for kind in WidgetKinds.all { WidgetCenter.shared.reloadTimelines(ofKind: kind) }
            if #available(watchOS 11.0, *) {
                WidgetCenter.shared.invalidateRelevance(ofKind: WidgetKinds.focus)
            }
        }
        focus = FocusModel(
            api: api, queue: queue, defaults: defaults, effects: effects,
            habitName: { id in model.habits.first { $0.templateId == id }?.name })
        let focusModel = focus
        let previous = store.onSignOut
        store.onSignOut = {
            previous?()
            Task { @MainActor in focusModel.reset() }
        }
        let runtime = runtime
        link = PhoneLink(session: store) {
            Task { @MainActor in
                await model.sessionChanged()
                if model.isSignedIn { runtime.requestPermission() }
            }
        }
    }

    func start() async {
        link.activate()
        await link.waitUntilActivated(timeout: 3)
        await today.refresh()
        if today.isSignedIn { runtime.requestPermission() }
        await focus.resumeIfNeeded()
    }
}
