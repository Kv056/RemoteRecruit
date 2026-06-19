import Foundation

protocol NetworkClient {
    func data(for request: URLRequest) async throws -> Data
}

struct URLSessionNetworkClient: NetworkClient {

    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func data(for request: URLRequest) async throws -> Data {
        let (data, response) = try await session.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw ServiceError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw ServiceError.networkFailure(statusCode: httpResponse.statusCode)
        }

        return data
    }
}
