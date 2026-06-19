import SwiftUI

struct JobDetailsView: View {

    let job: Job

    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 16) {

                Text(job.title)
                    .font(.largeTitle)
                    .bold()
                    .accessibilityAddTraits(.isHeader)

                infoSection(title: "Company", value: job.companyName)
                infoSection(title: "Location", value: job.location)
                infoSection(title: "Salary", value: job.salaryRange)

                section(title: "Description", value: job.description)
                section(title: "Company Information", value: job.companyInfo)

                Link("View on Remotive", destination: remotiveURL)
                    .font(.footnote)
                    .padding(.top, 8)
            }
            .padding()
        }
        .navigationTitle("Job Details")
        .navigationBarTitleDisplayMode(.inline)
        .accessibilityElement(children: .contain)
    }

    private var remotiveURL: URL {
        URL(string: "https://remotive.com/remote-jobs/\(job.id)")!
    }

    private func infoSection(title: String, value: String) -> some View {

        VStack(alignment: .leading, spacing: 4) {

            Text(title)
                .font(.headline)

            Text(value)
                .foregroundStyle(.secondary)
        }
        .accessibilityElement(children: .combine)
    }

    private func section(title: String, value: String) -> some View {

        VStack(alignment: .leading, spacing: 8) {

            Text(title)
                .font(.headline)

            Text(value.isEmpty ? "Not available" : value)
                .foregroundStyle(value.isEmpty ? .secondary : .primary)
        }
        .accessibilityElement(children: .combine)
    }
}
