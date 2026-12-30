@testable import DummyBank

actor MockCustomerRepository: CustomerRepository {
    private(set) var fetchCount = 0
    private var result: Result<Customer, Error>

    init(result: Result<Customer, Error>) {
        self.result = result
    }

    func setResult(_ result: Result<Customer, Error>) {
        self.result = result
    }

    func fetchCustomer() async throws -> Customer {
        fetchCount += 1
        return try result.get()
    }
}
