protocol AuthRepository: Sendable {
    func login(username: String, password: String) async throws -> Session
}
