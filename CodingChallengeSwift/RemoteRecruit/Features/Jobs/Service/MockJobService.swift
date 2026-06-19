import Foundation

final class MockJobService: JobServiceProtocol {

    private let loader: LocalJSONLoading
    private let fileName: String

    init(
        loader: LocalJSONLoading = LocalJSONLoader(),
        fileName: String = "jobs"
    ) {
        self.loader = loader
        self.fileName = fileName
    }

    func fetchJobs() async throws -> [Job] {
        try loader.load(
            fileName: fileName,
            type: [Job].self
        )
    }
}
