import SwiftUI

struct JobRowView: View {

    let job: Job

    var body: some View {

        VStack(alignment: .leading, spacing: 8) {

            Text(job.title)
                .font(.headline)

            Text(job.companyName)
                .font(.subheadline)

            Text(job.location)
                .font(.caption)
                .foregroundStyle(.secondary)

            Text(job.salaryRange)
                .font(.caption)
                .foregroundStyle(.green)
        }
        .padding(.vertical, 4)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(job.title) at \(job.companyName), \(job.location), salary \(job.salaryRange)")
    }
}
