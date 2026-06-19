import Foundation

protocol JobServiceProtocol {
    func fetchJobs() async throws -> [Job]
}