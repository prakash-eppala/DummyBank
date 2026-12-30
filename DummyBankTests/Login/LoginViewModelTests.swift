import XCTest
@testable import DummyBank

@MainActor
final class LoginViewModelTests: XCTestCase {
    private var sessionStore: SessionStore!
    private var viewModel: LoginViewModel!

    override func setUp() async throws {
        sessionStore = SessionStore()
        viewModel = LoginViewModel(
            loginUseCase: LoginUseCase(repository: MockAuthRepository()),
            sessionStore: sessionStore
        )
    }

    func testValidCredentialsStartSessionAndClearPassword() async {
        await login(username: " testuser ", password: "Password123")

        XCTAssertEqual(sessionStore.session, Session(username: "testuser"))
        XCTAssertNil(viewModel.errorMessage)
        XCTAssertTrue(viewModel.password.isEmpty)
    }

    func testWrongPasswordShowsError() async {
        await login(username: "testuser", password: "password123")

        XCTAssertFalse(sessionStore.isLoggedIn)
        XCTAssertEqual(viewModel.errorMessage, LoginError.invalidCredentials.errorDescription)
    }

    func testBlankUsernameShowsError() async {
        await login(username: "   ", password: "Password123")

        XCTAssertFalse(sessionStore.isLoggedIn)
        XCTAssertEqual(viewModel.errorMessage, LoginError.emptyUsername.errorDescription)
    }

    func testEmptyPasswordShowsError() async {
        await login(username: "testuser", password: "")

        XCTAssertFalse(sessionStore.isLoggedIn)
        XCTAssertEqual(viewModel.errorMessage, LoginError.emptyPassword.errorDescription)
    }

    private func login(username: String, password: String) async {
        viewModel.username = username
        viewModel.password = password
        await viewModel.login()
    }
}
