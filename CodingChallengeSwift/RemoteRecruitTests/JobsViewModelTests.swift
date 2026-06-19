import XCTest
@testable import RemoteRecruit

@MainActor
final class JobsViewModelTests: XCTestCase {

    private var repository: MockJobRepository!
    private var sut: JobsViewModel!

    override func setUp() {

        repository = MockJobRepository()

        sut = JobsViewModel(
            repository: repository
        )
    }

    override func tearDown() {

        repository = nil
        sut = nil
    }

    func testLoadJobsSuccess() async {

    repository.jobs = [
        Job.mock
    ]

    await sut.loadJobs()

    XCTAssertEqual(
        sut.visibleJobs.count,
        1
    )

    XCTAssertEqual(
        sut.state,
        .loaded
    )
}
    
    func testLoadJobsEmpty() async {

    repository.jobs = []

    await sut.loadJobs()

    XCTAssertEqual(
        sut.state,
        .empty
    )
}

    func testLoadJobsFailure() async {

    repository.error = URLError(
        .badServerResponse
    )

    await sut.loadJobs()

    if case .error = sut.state {

        XCTAssertTrue(true)

    } else {

        XCTFail()
    }
}

    func testSearchByTitle() async {

    repository.jobs = [
        .mockIOS,
        .mockAndroid
    ]

    await sut.loadJobs()

    sut.searchText = "iOS"

    XCTAssertEqual(
        sut.visibleJobs.count,
        1
    )
}

    func testSearchByCompany() async {

    repository.jobs = [
        .mockSpotify,
        .mockNetflix
    ]

    await sut.loadJobs()

    sut.searchText = "Spotify"

    XCTAssertEqual(
        sut.visibleJobs.count,
        1
    )
}

    func testPaginationLoadsMore() async {

    repository.jobs = (0..<25).map {

        Job(
            id: UUID(),
            title: "Job \($0)",
            companyName: "Company",
            location: "Remote",
            salaryRange: "$100k",
            description: "",
            companyInfo: ""
        )
    }

    await sut.loadJobs()

    XCTAssertEqual(
        sut.visibleJobs.count,
        20
    )

    sut.loadMoreIfNeeded(
        currentJob: sut.visibleJobs.last!
    )

    XCTAssertEqual(
        sut.visibleJobs.count,
        25
    )
}

}