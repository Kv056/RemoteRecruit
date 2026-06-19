import Foundation

final class DIContainer {

    static let shared = DIContainer()

    private init() {}

    lazy var jobService: JobServiceProtocol = {
        RemotiveJobService()
    }()

    lazy var jobRepository: JobRepositoryProtocol = {
        JobRepository(service: jobService)
    }()
}