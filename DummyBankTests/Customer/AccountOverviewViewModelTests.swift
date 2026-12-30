import XCTest
@testable import DummyBank

@MainActor
final class AccountOverviewViewModelTests: XCTestCase {
    func testLoadShowsCustomerAndAccounts() async {
        let viewModel = makeViewModel(MockCustomerRepository(result: .success(.sample)))

        await viewModel.loadIfNeeded()

        guard case .loaded(let overview) = viewModel.state else {
            return XCTFail("Expected loaded state, got \(viewModel.state)")
        }
        XCTAssertEqual(overview.customer, .sample)
        XCTAssertEqual(overview.accounts.count, 3)
    }

    func testFailureThenRetryRecovers() async {
        let repository = MockCustomerRepository(result: .failure(NetworkError.noConnection))
        let viewModel = makeViewModel(repository)

        await viewModel.loadIfNeeded()
        XCTAssertEqual(viewModel.state, .failed(NetworkError.noConnection.localizedDescription))

        await repository.setResult(.success(.sample))
        await viewModel.load()
        guard case .loaded = viewModel.state else {
            return XCTFail("Expected loaded state, got \(viewModel.state)")
        }
    }

    func testLoadIfNeededOnlyFetchesOnce() async {
        let repository = MockCustomerRepository(result: .success(.sample))
        let viewModel = makeViewModel(repository)

        await viewModel.loadIfNeeded()
        await viewModel.loadIfNeeded()

        let fetchCount = await repository.fetchCount
        XCTAssertEqual(fetchCount, 1)
    }

    func testFailedRefreshKeepsExistingData() async {
        let repository = MockCustomerRepository(result: .success(.sample))
        let viewModel = makeViewModel(repository)
        await viewModel.loadIfNeeded()
        let loadedState = viewModel.state

        await repository.setResult(.failure(NetworkError.requestFailed))
        await viewModel.refresh()

        XCTAssertEqual(viewModel.state, loadedState)
        XCTAssertEqual(viewModel.refreshError, NetworkError.requestFailed.localizedDescription)
    }

    private func makeViewModel(_ repository: MockCustomerRepository) -> AccountOverviewViewModel {
        AccountOverviewViewModel(
            getAccountOverview: GetAccountOverviewUseCase(
                customerRepository: repository,
                accountRepository: LocalAccountRepository()
            )
        )
    }
}
