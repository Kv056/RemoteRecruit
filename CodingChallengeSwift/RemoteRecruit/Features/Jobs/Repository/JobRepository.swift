import Foundation

final class JobRepository: JobRepositoryProtocol {

    private let service: JobServiceProtocol

    init(service: JobServiceProtocol) {
        self.service = service
    }

    func fetchJobs() async throws -> [Job] {
        try await service.fetchJobs()
    }
}