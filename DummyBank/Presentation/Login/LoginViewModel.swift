import Observation

@MainActor
@Observable
final class LoginViewModel {
    var username = ""
    var password = ""
    private(set) var errorMessage: String?
    private(set) var isLoggingIn = false

    private let loginUseCase: LoginUseCase
    private let sessionStore: SessionStore

    init(loginUseCase: LoginUseCase, sessionStore: SessionStore) {
        self.loginUseCase = loginUseCase
        self.sessionStore = sessionStore
    }

    func login() async {
        guard !isLoggingIn else { return }
        isLoggingIn = true
        errorMessage = nil
        defer { isLoggingIn = false }

        do {
            let session = try await loginUseCase.execute(username: username, password: password)
            password = ""
            sessionStore.start(session)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
