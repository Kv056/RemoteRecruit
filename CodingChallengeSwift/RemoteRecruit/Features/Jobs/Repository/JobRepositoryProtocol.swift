import Foundation

protocol JobRepositoryProtocol {
    func fetchJobs() async throws -> [Job]
}