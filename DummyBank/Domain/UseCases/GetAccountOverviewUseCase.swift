struct GetAccountOverviewUseCase: Sendable {
    let customerRepository: CustomerRepository
    let accountRepository: AccountRepository

    func execute() async throws -> AccountOverview {
        async let customer = customerRepository.fetchCustomer()
        async let accounts = accountRepository.fetchAccounts()
        return try await AccountOverview(customer: customer, accounts: accounts)
    }
}
