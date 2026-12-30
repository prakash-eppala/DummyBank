import Foundation

struct URLSessionHTTPClient: HTTPClient {
    var session: URLSession = .shared

    func get(_ url: URL) async throws -> Data {
        // The API sends a long max-age, so a refresh would otherwise be served from the cache.
        let request = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 20)

        do {
            let (data, response) = try await session.data(for: request)
            guard let response = response as? HTTPURLResponse else {
                throw NetworkError.requestFailed
            }
            guard 200..<300 ~= response.statusCode else {
                throw NetworkError.badStatus(response.statusCode)
            }
            return data
        } catch let error as URLError {
            throw map(error)
        }
    }

    private func map(_ error: URLError) -> Error {
        switch error.code {
        case .cancelled: CancellationError()
        case .notConnectedToInternet, .networkConnectionLost, .dataNotAllowed: NetworkError.noConnection
        default: NetworkError.requestFailed
        }
    }
}
