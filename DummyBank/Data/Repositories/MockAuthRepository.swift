struct MockAuthRepository: AuthRepository {
    func login(username: String, password: String) async throws -> Session {
        guard username == "testuser", password == "Password123" else {
            throw LoginError.invalidCredentials
        }
        return Session(username: username)
    }
}
