import Foundation

enum NetworkError: LocalizedError, Equatable {
    case noConnection
    case requestFailed
    case badStatus(Int)
    case invalidData

    var errorDescription: String? {
        switch self {
        case .noConnection:
            "You appear to be offline. Check your connection and try again."
        case .requestFailed, .badStatus:
            "We couldn't reach the bank right now. Please try again."
        case .invalidData:
            "We received an unexpected response. Please try again."
        }
    }
}
