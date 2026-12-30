protocol CustomerRepository: Sendable {
    func fetchCustomer() async throws -> Customer
}
