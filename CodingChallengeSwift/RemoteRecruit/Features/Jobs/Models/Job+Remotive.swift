import Foundation

extension Job {

    init(remotiveJob: RemotiveJobDTO) {
        let salary = remotiveJob.salary?.trimmingCharacters(in: .whitespacesAndNewlines)
        let location = remotiveJob.candidateRequiredLocation?.trimmingCharacters(in: .whitespacesAndNewlines)
        let rawDescription = remotiveJob.description ?? ""

        self.init(
            id: String(remotiveJob.id),
            title: remotiveJob.title,
            companyName: remotiveJob.companyName,
            location: (location?.isEmpty == false) ? location! : "Remote",
            salaryRange: (salary?.isEmpty == false) ? salary! : "Not specified",
            description: HTMLStripper.stripHTML(rawDescription),
            companyInfo: Self.makeCompanyInfo(
                category: remotiveJob.category,
                jobType: remotiveJob.jobType
            )
        )
    }

    private static func makeCompanyInfo(
        category: String?,
        jobType: String?
    ) -> String {
        let trimmedCategory = category?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let trimmedJobType = jobType?
            .replacingOccurrences(of: "_", with: " ")
            .trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        switch (trimmedCategory.isEmpty, trimmedJobType.isEmpty) {
        case (false, false):
            return "\(trimmedCategory) · \(trimmedJobType)"
        case (false, true):
            return trimmedCategory
        case (true, false):
            return trimmedJobType
        case (true, true):
            return "Company information not available"
        }
    }
}

extension Array where Element == RemotiveJobDTO {

    func toDomainJobs() -> [Job] {
        map(Job.init(remotiveJob:))
    }
}
