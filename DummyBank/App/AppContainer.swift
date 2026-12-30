import Foundation

@MainActor
final class AppContainer {
    let sessionStore = SessionStore()

    private let authRepository: AuthRepository = MockAuthRepository()
    private let customerRepository: CustomerRepository = RemoteCustomerRepository(client: URLSessionHTTPClient())
    private let accountRepository: AccountRepository = LocalAccountRepository()

    func makeLoginViewModel() -> LoginViewModel {
        LoginViewModel(
            loginUseCase: LoginUseCase(repository: authRepository),
            sessionStore: sessionStore
        )
    }

    func makeAccountOverviewViewModel() -> AccountOverviewViewModel {
        AccountOverviewViewModel(
            getAccountOverview: GetAccountOverviewUseCase(
                customerRepository: customerRepository,
                accountRepository: accountRepository
            )
        )
    }
}
