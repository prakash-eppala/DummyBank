import Foundation

enum LoginError: LocalizedError, Equatable {
    case emptyUsername
    case emptyPassword
    case invalidCredentials

    var errorDescription: String? {
        switch self {
        case .emptyUsername: "Please enter your username."
        case .emptyPassword: "Please enter your password."
        case .invalidCredentials: "Incorrect username or password."
        }
    }
}
