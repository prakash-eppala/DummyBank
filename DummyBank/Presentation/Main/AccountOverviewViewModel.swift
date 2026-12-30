import Observation

@MainActor
@Observable
final class AccountOverviewViewModel {
    private(set) var state: LoadState<AccountOverview> = .idle
    var refreshError: String?

    private let getAccountOverview: GetAccountOverviewUseCase

    init(getAccountOverview: GetAccountOverviewUseCase) {
        self.getAccountOverview = getAccountOverview
    }

    func loadIfNeeded() async {
        guard case .idle = state else { return }
        await load()
    }

    func load() async {
        state = .loading
        do {
            state = .loaded(try await getAccountOverview.execute())
        } catch is CancellationError {
            state = .idle
        } catch {
            state = .failed(error.localizedDescription)
        }
    }

    func refresh() async {
        do {
            state = .loaded(try await getAccountOverview.execute())
        } catch is CancellationError {
            return
        } catch {
            refreshError = error.localizedDescription
        }
    }
}
