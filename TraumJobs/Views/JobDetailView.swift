import SwiftData
import SwiftUI

struct JobDetailView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @Bindable var job: Job

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                job.image
                    .resizable()
                    .scaledToFit()
                    .frame(height: 180)
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                VStack(alignment: .leading, spacing: 8) {
                    Text(job.title)
                        .font(.title.bold())
                    Text(job.jobDescription)
                        .font(.body)
                        .foregroundColor(.secondary)
                    Text("💰 Gehalt: \(Int(job.salary)) €")
                        .font(.headline)
                }
                .padding()

                if !job.skills.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Fähigkeiten")
                            .font(.headline)
                            .padding(.bottom, 4)
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 10) {
                                ForEach(job.skills) { skill in
                                    Text(skill.title)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 6)
                                        .background(Color.blue.opacity(0.15))
                                        .clipShape(Capsule())
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                    .padding(.horizontal)
                }

                Button {
                    job.isFavorite.toggle()
                    try? context.save()
                } label: {
                    Label(
                        job.isFavorite
                            ? "Favorit entfernen" : "Als Favorit markieren",
                        systemImage: job.isFavorite
                            ? "star.slash.fill" : "star.fill"
                    )
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(
                        job.isFavorite ? Color.gray.opacity(0.2) : .yellow
                    )
                    .cornerRadius(12)
                }

                Button(role: .destructive) {
                    deleteJob()
                } label: {
                    Label("Job löschen", systemImage: "trash")
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.red.opacity(0.1))
                        .cornerRadius(12)
                }
                .padding(.horizontal)
            }
        }
        .presentationDetents([.medium, .large])
    }

    private func deleteJob() {
        context.delete(job)
        try? context.save()
        dismiss()
    }
}
