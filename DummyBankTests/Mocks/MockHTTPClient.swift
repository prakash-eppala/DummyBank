import Foundation
@testable import DummyBank

struct MockHTTPClient: HTTPClient {
    let result: Result<Data, Error>

    func get(_ url: URL) async throws -> Data {
        try result.get()
    }
}
