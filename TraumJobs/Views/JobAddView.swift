import PhotosUI
import SwiftData
import SwiftUI

struct JobAddView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    // MARK: - Job-Daten
    @State private var title = ""
    @State private var jobDescription = ""
    @State private var salary = ""
    @State private var selectedImage: UIImage?
    @State private var showImagePicker = false

    // MARK: - Skills
    @Query(sort: \Skill.title) private var skills: [Skill]
    @State private var selectedSkills: Set<Skill> = []
    @State private var showSkillSheet = false  // für Mehrfachauswahl

    var body: some View {
        NavigationStack {
            Form {
                // MARK: - Jobinformationen
                Section("Job-Informationen") {
                    TextField("Titel", text: $title)
                    TextField("Beschreibung", text: $jobDescription)
                    TextField("Gehalt (€)", text: $salary)
                        .keyboardType(.decimalPad)
                }

                // MARK: - Bildauswahl
                Section("Bild") {
                    if let selectedImage {
                        Image(uiImage: selectedImage)
                            .resizable()
                            .scaledToFit()
                            .frame(height: 150)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .shadow(radius: 3)
                    }
                    Button("Bild auswählen") {
                        showImagePicker = true
                    }
                }

                // MARK: - Skills-Auswahl
                Section("Fähigkeiten (Skills)") {
                    if selectedSkills.isEmpty {
                        Text("Keine Skills ausgewählt")
                            .foregroundColor(.secondary)
                    } else {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack {
                                ForEach(Array(selectedSkills), id: \.id) {
                                    skill in
                                    Text(skill.title)
                                        .padding(.horizontal, 10)
                                        .padding(.vertical, 6)
                                        .background(Color.blue.opacity(0.15))
                                        .clipShape(Capsule())
                                }
                            }
                        }
                    }

                    Button("Skills auswählen") {
                        showSkillSheet = true
                    }
                }
            }
            .navigationTitle("Neuen Job hinzufügen")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Speichern") {
                        saveJob()
                        dismiss()
                    }
                    .disabled(title.isEmpty || salary.isEmpty)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Abbrechen") { dismiss() }
                }
            }
            .sheet(isPresented: $showImagePicker) {
                ImagePicker(image: $selectedImage)
            }
            .sheet(isPresented: $showSkillSheet) {
                SkillSelectionSheet(
                    skills: skills,
                    selectedSkills: $selectedSkills
                )
            }
        }
    }

    // MARK: - 💾 Job speichern
    private func saveJob() {
        let newJob = Job(
            title: title,
            jobDescription: jobDescription,
            salary: Double(salary) ?? 0,
            isFavorite: false,
            skills: Array(selectedSkills),
            imageData: selectedImage?.jpegData(compressionQuality: 0.8)
        )
        context.insert(newJob)
        try? context.save()
    }
}

// MARK: - 🧠 Skill-Auswahl-Sheet
struct SkillSelectionSheet: View {
    let skills: [Skill]
    @Binding var selectedSkills: Set<Skill>
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List(skills) { skill in
                Button {
                    toggleSkill(skill)
                } label: {
                    HStack {
                        Text(skill.title)
                        Spacer()
                        if selectedSkills.contains(skill) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.accentColor)
                        }
                    }
                }
            }
            .navigationTitle("Skills auswählen")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Fertig") { dismiss() }
                }
            }
        }
    }

    private func toggleSkill(_ skill: Skill) {
        if selectedSkills.contains(skill) {
            selectedSkills.remove(skill)
        } else {
            selectedSkills.insert(skill)
        }
    }
}
