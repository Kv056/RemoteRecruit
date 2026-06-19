import Foundation

final class RemotiveJobService: JobServiceProtocol {

    private let networkClient: NetworkClient

    init(networkClient: NetworkClient = URLSessionNetworkClient()) {
        self.networkClient = networkClient
    }

    func fetchJobs() async throws -> [Job] {
        guard let url = URL(
            string: APIConfig.remotiveBaseURL + APIConfig.remoteJobsEndpoint
        ) else {
            throw ServiceError.invalidResponse
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"

        let data: Data
        do {
            data = try await networkClient.data(for: request)
        } catch let error as ServiceError {
            throw error
        } catch {
            throw ServiceError.invalidResponse
        }

        let response: RemotiveJobsResponse
        do {
            response = try JSONDecoder().decode(
                RemotiveJobsResponse.self,
                from: data
            )
        } catch {
            throw ServiceError.decodingFailed
        }

        return response.jobs
            .sorted { lhs, rhs in
                (lhs.publicationDate ?? "") > (rhs.publicationDate ?? "")
            }
            .toDomainJobs()
    }
}
