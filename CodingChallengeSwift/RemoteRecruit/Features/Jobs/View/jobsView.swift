import SwiftUI

struct JobsView: View {

    @State
    private var viewModel = JobsViewModel(repository: DIContainer.shared.jobRepository)

    var body: some View {

        NavigationStack {

            content
                .navigationTitle("Jobs")
                .searchable(
                    text: $viewModel.searchText,
                    prompt: "Search jobs or companies"
                )
                .onChange(
                    of: viewModel.searchText
                ) { _, _ in
                    viewModel.searchChanged()
                }
                .task {
                    await viewModel.loadJobs()
                }
        }
    }
}

// MARK: - Content

private extension JobsView {

    @ViewBuilder
    var content: some View {

        switch viewModel.state {

        case .idle,
             .loading:
            loadingView

        case .empty:
            emptyView

        case .error(let message):
            errorView(message)

        case .loaded:
            if viewModel.isSearchEmpty {
                searchEmptyView
            } else {
                jobsList
            }
        }
    }

    var jobsList: some View {

        List {

            ForEach(viewModel.visibleJobs) { job in

                NavigationLink {
                    JobDetailsView(job: job)
                } label: {
                    JobRowView(job: job)
                }
                .onAppear {
                    viewModel.loadMoreIfNeeded(currentJob: job)
                }
            }

            if viewModel.canLoadMore {
                HStack {
                    Spacer()
                    ProgressView()
                    Spacer()
                }
                .listRowSeparator(.hidden)
            }
        }
        .listStyle(.plain)
    }

    var loadingView: some View {

        VStack {
            Spacer()
            ProgressView()
                .accessibilityLabel("Loading jobs")
            Spacer()
        }
    }

    var emptyView: some View {

        EmptyStateView(
            title: "No Jobs Available",
            message: "Check back later for new opportunities.",
            imageName: "briefcase"
        )
    }

    var searchEmptyView: some View {

        EmptyStateView(
            title: "No Matching Jobs",
            message: "Try searching with a different title or company name.",
            imageName: "magnifyingglass"
        )
    }

    func errorView(_ message: String) -> some View {

        EmptyStateView(
            title: "Something Went Wrong",
            message: message,
            imageName: "exclamationmark.triangle",
            retryAction: {
                Task {
                    await viewModel.loadJobs()
                }
            }
        )
    }
}
