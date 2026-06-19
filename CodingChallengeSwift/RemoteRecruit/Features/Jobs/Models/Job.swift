import Foundation

struct Job: Identifiable, Codable, Equatable {
    let id: String
    let title: String
    let companyName: String
    let location: String
    let salaryRange: String
    let description: String
    let companyInfo: String
}

extension Job {

    static let mock = Job(
        id: "mock-1",
        title: "iOS Engineer",
        companyName: "Spotify",
        location: "Remote",
        salaryRange: "$120k",
        description: "Description",
        companyInfo: "Company"
    )

    static let mockIOS = Job(
        id: "mock-ios",
        title: "iOS Engineer",
        companyName: "Spotify",
        location: "Remote",
        salaryRange: "$120k",
        description: "",
        companyInfo: ""
    )

    static let mockAndroid = Job(
        id: "mock-android",
        title: "Android Engineer",
        companyName: "Google",
        location: "Remote",
        salaryRange: "$120k",
        description: "",
        companyInfo: ""
    )

    static let mockSpotify = Job(
        id: "mock-spotify",
        title: "Engineer",
        companyName: "Spotify",
        location: "Remote",
        salaryRange: "$120k",
        description: "",
        companyInfo: ""
    )

    static let mockNetflix = Job(
        id: "mock-netflix",
        title: "Engineer",
        companyName: "Netflix",
        location: "Remote",
        salaryRange: "$120k",
        description: "",
        companyInfo: ""
    )
}
