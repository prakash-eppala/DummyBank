import Observation

@MainActor
@Observable
final class SessionStore {
    private(set) var session: Session?

    var isLoggedIn: Bool { session != nil }

    func start(_ session: Session) {
        self.session = session
    }

    func end() {
        session = nil
    }
}
