import XCTest
@testable import DummyBank

final class RemoteCustomerRepositoryTests: XCTestCase {
    func testReturnsFirstUser() async throws {
        let json = """
        [
          {"id": 1, "name": "Jane Doe", "username": "jane", "email": "jane@example.com"},
          {"id": 2, "name": "John Smith", "username": "john", "email": "john@example.com"}
        ]
        """
        let repository = RemoteCustomerRepository(client: MockHTTPClient(result: .success(Data(json.utf8))))

        let customer = try await repository.fetchCustomer()

        XCTAssertEqual(customer, .sample)
    }

    func testEmptyListThrowsInvalidData() async {
        let repository = RemoteCustomerRepository(client: MockHTTPClient(result: .success(Data("[]".utf8))))

        do {
            _ = try await repository.fetchCustomer()
            XCTFail("Expected an error")
        } catch {
            XCTAssertEqual(error as? NetworkError, .invalidData)
        }
    }
}
