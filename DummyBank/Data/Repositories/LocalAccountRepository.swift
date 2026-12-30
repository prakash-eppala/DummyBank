struct LocalAccountRepository: AccountRepository {
    func fetchAccounts() async throws -> [Account] {
        [
            Account(id: "current", kind: .current, lastFourDigits: "1234", availableBalance: 5250, currencyCode: "GBP"),
            Account(id: "savings", kind: .savings, lastFourDigits: "5678", availableBalance: 12750, currencyCode: "GBP"),
            Account(id: "credit", kind: .creditCard, lastFourDigits: "9012", availableBalance: 1200, currencyCode: "GBP")
        ]
    }
}
