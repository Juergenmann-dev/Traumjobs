import SwiftData
import SwiftUI

struct JobsFavoriteView: View {
    @Query(
        filter: #Predicate<Job> { $0.isFavorite == true },
        sort: \.title
    ) private var favoriteJobs: [Job]
    @Environment(\.modelContext) private var context
    @State private var selectedJob: Job?

    var body: some View {
        NavigationStack {
            if favoriteJobs.isEmpty {
                VStack(spacing: 20) {
                    Image(systemName: "star.slash.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                        .foregroundColor(.gray.opacity(0.5))
                    Text("Noch keine Favoriten ⭐️")
                        .font(.title3.bold())
                        .foregroundColor(.secondary)
                }
                .padding()
                .navigationTitle("Favoriten ⭐️")
            } else {
                List {
                    ForEach(favoriteJobs) { job in
                        Button {
                            selectedJob = job
                        } label: {
                            HStack(spacing: 12) {
                                job.image
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 50, height: 50)
                                    .clipShape(
                                        RoundedRectangle(cornerRadius: 10)
                                    )
                                    .shadow(radius: 2)
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(job.title)
                                        .font(.headline)
                                    Text(job.jobDescription)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                Image(systemName: "star.fill")
                                    .foregroundColor(.yellow)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
                .navigationTitle("Favoriten ⭐️")
                .sheet(item: $selectedJob) { job in
                    JobDetailView(job: job)
                }
            }
        }
    }
}
