import SwiftData
import SwiftUI

struct JobsView: View {
    @Query(sort: \Job.title) private var jobs: [Job]
    @Environment(\.modelContext) private var context
    @State private var showingAddJob = false
    @State private var selectedJob: Job?

    var body: some View {
        NavigationStack {
            if jobs.isEmpty {
                VStack(spacing: 20) {
                    Image(systemName: "briefcase.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 120, height: 120)
                        .foregroundColor(.gray.opacity(0.6))
                        .padding(.top, 60)
                    Text("Noch keine Jobs gespeichert")
                        .font(.title3.bold())
                        .foregroundColor(.secondary)
                    Button {
                        showingAddJob = true
                    } label: {
                        Label(
                            "Ersten Job hinzufügen",
                            systemImage: "plus.circle.fill"
                        )
                        .font(.headline)
                        .padding()
                        .background(Color.blue.opacity(0.15))
                        .cornerRadius(12)
                    }
                }
                .padding()
                .navigationTitle("TraumJobs 💼")
                .sheet(isPresented: $showingAddJob) {
                    JobAddView()
                }
            } else {
                List {
                    ForEach(jobs) { job in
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
                                if job.isFavorite {
                                    Image(systemName: "star.fill")
                                        .foregroundColor(.yellow)
                                }
                            }
                            .padding(.vertical, 4)
                        }
                        .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                            Button {
                                toggleFavorite(job)
                            } label: {
                                Label(
                                    job.isFavorite
                                        ? "Favorit entfernen" : "Favorit",
                                    systemImage: job.isFavorite
                                        ? "star.slash.fill" : "star.fill"
                                )
                            }
                            .tint(.yellow)

                            Button(role: .destructive) {
                                deleteJob(job)
                            } label: {
                                Label("Löschen", systemImage: "trash")
                            }
                        }
                    }
                }
                .navigationTitle("TraumJobs 💼")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            showingAddJob = true
                        } label: {
                            Label("Add Job", systemImage: "plus.circle.fill")
                        }
                    }
                }
                .sheet(item: $selectedJob) { job in
                    JobDetailView(job: job)
                }
                .sheet(isPresented: $showingAddJob) {
                    JobAddView()
                }
            }
        }
    }

    private func toggleFavorite(_ job: Job) {
        job.isFavorite.toggle()
        try? context.save()
    }

    private func deleteJob(_ job: Job) {
        context.delete(job)
        try? context.save()
    }
}
