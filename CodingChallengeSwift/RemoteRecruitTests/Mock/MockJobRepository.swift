@testable import RemoteRecruit

final class MockJobRepository: JobRepositoryProtocol {

    var jobs: [Job] = []

    var error: Error?

    func fetchJobs() async throws -> [Job] {

        if let error {
            throw error
        }

        return jobs
    }
}
