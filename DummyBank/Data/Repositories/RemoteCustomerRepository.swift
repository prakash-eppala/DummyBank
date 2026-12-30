import Foundation

struct RemoteCustomerRepository: CustomerRepository {
    private static let usersURL = URL(string: "https://jsonplaceholder.typicode.com/users")!

    let client: HTTPClient

    func fetchCustomer() async throws -> Customer {
        let data = try await client.get(Self.usersURL)

        guard let users = try? JSONDecoder().decode([UserDTO].self, from: data),
              let user = users.first else {
            throw NetworkError.invalidData
        }
        return user.toDomain()
    }
}
