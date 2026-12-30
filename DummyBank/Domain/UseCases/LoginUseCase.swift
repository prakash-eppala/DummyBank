import Foundation

struct LoginUseCase: Sendable {
    let repository: AuthRepository

    func execute(username: String, password: String) async throws -> Session {
        let username = username.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !username.isEmpty else { throw LoginError.emptyUsername }
        guard !password.isEmpty else { throw LoginError.emptyPassword }

        return try await repository.login(username: username, password: password)
    }
}
