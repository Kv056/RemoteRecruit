import Foundation

enum ServiceError: LocalizedError, Equatable {

    case fileNotFound
    case decodingFailed
    case invalidResponse
    case networkFailure(statusCode: Int)

    var errorDescription: String? {
        switch self {
        case .fileNotFound:
            return "Jobs file not found"

        case .decodingFailed:
            return "Unable to decode jobs"

        case .invalidResponse:
            return "Invalid server response"

        case .networkFailure(let statusCode):
            return "Network request failed with status code \(statusCode)"
        }
    }
}
