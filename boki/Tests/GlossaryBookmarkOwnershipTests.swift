import Foundation

@main
struct GlossaryBookmarkOwnershipTests {
    static func main() {
        let suite = "boki.glossary.ownership." + UUID().uuidString
        let defaults = UserDefaults(suiteName: suite)!
        defer { defaults.removePersistentDomain(forName: suite) }
        let store = GlossaryBookmarkStore(defaults: defaults)
        let first = Glossary.all[0], second = Glossary.all[1]
        store.configure(userID: "alice")
        precondition(store.toggle(first, subscribed: false))
        store.configure(userID: "bob")
        precondition(store.terms.isEmpty)
        precondition(store.toggle(second, subscribed: false))
        store.configure(userID: "alice")
        precondition(store.ids == [first.id])
        store.configure(userID: nil)
        precondition(store.terms.isEmpty)
        let reopened = GlossaryBookmarkStore(defaults: defaults)
        reopened.configure(userID: "bob")
        precondition(reopened.ids == [second.id])
        // Legacy records stay on disk until the owner explicitly confirms them.
        defaults.set([first.id, second.id], forKey: "glossaryBookmarksV1")
        precondition(reopened.hasUnassignedLegacyBookmarks)
        reopened.configure(userID: "alice")
        precondition(reopened.ids == [first.id])
        reopened.assignLegacyBookmarks(userID: "alice")
        precondition(Set(reopened.ids) == [first.id, second.id])
        precondition(!reopened.hasUnassignedLegacyBookmarks)
        reopened.configure(userID: "bob")
        reopened.assignLegacyBookmarks(userID: "bob")
        precondition(reopened.ids == [second.id])
        precondition(defaults.stringArray(forKey: "glossaryBookmarksV1") == [first.id, second.id])
        print("PASS: glossary account isolation, sign-out, relaunch, explicit legacy migration, no reassignment")
    }
}
