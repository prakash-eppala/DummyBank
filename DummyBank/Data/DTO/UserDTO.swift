struct UserDTO: Decodable {
    let id: Int
    let name: String
    let username: String
    let email: String
}

extension UserDTO {
    func toDomain() -> Customer {
        Customer(
            id: id,
            name: name,
            username: username,
            email: email
        )
    }
}
