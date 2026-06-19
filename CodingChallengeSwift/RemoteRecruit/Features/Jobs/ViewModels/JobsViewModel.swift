import Foundation
import Observation

@Observable
@MainActor
final class JobsViewModel {

    // MARK: - Properties

    private let repository: JobRepositoryProtocol

    private(set) var allJobs: [Job] = []

    var searchText: String = ""

    private(set) var state: ViewState = .idle

    private let pageSize = 20

    private var currentPage = 1

    private var searchTask: Task<Void, Never>?

    // MARK: - Init

    init(repository: JobRepositoryProtocol) {
            self.repository = repository
    }


    // MARK: - Computed Properties

    private var filteredJobs: [Job] {

        guard !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return allJobs
        }

        return allJobs.filter {
            $0.title.localizedCaseInsensitiveContains(searchText)
            ||
            $0.companyName.localizedCaseInsensitiveContains(searchText)
        }
    }

    var visibleJobs: [Job] {

        let count = min(
            currentPage * pageSize,
            filteredJobs.count
        )

        return Array(filteredJobs.prefix(count))
    }

    var canLoadMore: Bool {
        visibleJobs.count < filteredJobs.count
    }

    var isSearchEmpty: Bool {
        state == .loaded
            && !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && filteredJobs.isEmpty
    }

    // MARK: - Public

    func loadJobs() async {

        state = .loading

        do {
            let jobs = try await repository.fetchJobs()

            allJobs = jobs

            state = jobs.isEmpty
                ? .empty
                : .loaded

        } catch {

            state = .error(
                error.localizedDescription
            )
        }
    }

    func searchChanged() {

        searchTask?.cancel()

        searchTask = Task {

            do {

                try await Task.sleep(
                    for: .milliseconds(400)
                )

                guard !Task.isCancelled else {
                    return
                }

                currentPage = 1

            } catch {
                return
            }
        }
    }

    func loadMoreIfNeeded(
        currentJob: Job
    ) {

        guard currentJob.id == visibleJobs.last?.id else {
            return
        }

        guard visibleJobs.count < filteredJobs.count else {
            return
        }

        currentPage += 1
    }
}