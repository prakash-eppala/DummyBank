protocol AccountRepository: Sendable {
    func fetchAccounts() async throws -> [Account]
}
