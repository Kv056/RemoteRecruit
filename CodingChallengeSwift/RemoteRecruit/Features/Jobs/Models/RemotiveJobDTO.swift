import Foundation

struct RemotiveJobsResponse: Decodable {
    let jobs: [RemotiveJobDTO]
}

struct RemotiveJobDTO: Decodable {
    let id: Int
    let title: String
    let companyName: String
    let candidateRequiredLocation: String?
    let salary: String?
    let description: String?
    let category: String?
    let jobType: String?
    let publicationDate: String?

    enum CodingKeys: String, CodingKey {
        case id
        case title
        case companyName = "company_name"
        case candidateRequiredLocation = "candidate_required_location"
        case salary
        case description
        case category
        case jobType = "job_type"
        case publicationDate = "publication_date"
    }
}
