import SwiftData
import SwiftUI

// MARK: - 🧠 SkillsView
struct SkillsView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Skill.title) private var skills: [Skill]

    @State private var newSkillTitle = ""
    @State private var showingAddSkill = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(skills) { skill in
                    Text(skill.title)
                        .font(.headline)
                        .padding(.vertical, 6)
                }
                .onDelete(perform: deleteSkills)
            }
            .navigationTitle("Skills 🧠")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddSkill = true
                    } label: {
                        Label(
                            "Skill hinzufügen",
                            systemImage: "plus.circle.fill"
                        )
                    }
                }
            }
            .alert("Neuen Skill hinzufügen", isPresented: $showingAddSkill) {
                TextField("Skill-Titel", text: $newSkillTitle)
                Button("Speichern") { addSkill() }
                Button("Abbrechen", role: .cancel) {}
            } message: {
                Text(
                    "Gib den Namen der Fähigkeit ein, die du speichern möchtest."
                )
            }
            .onAppear(perform: ensureDefaultSkills)  // 🔹 Skills automatisch anlegen
        }
    }

    // MARK: - 📦 Skill hinzufügen
    private func addSkill() {
        guard !newSkillTitle.isEmpty else { return }
        let newSkill = Skill(title: newSkillTitle)
        context.insert(newSkill)
        try? context.save()
        newSkillTitle = ""
    }

    // MARK: - 🗑 Skill löschen
    private func deleteSkills(at offsets: IndexSet) {
        for index in offsets {
            context.delete(skills[index])
        }
        try? context.save()
    }

    // MARK: - 🧩 Standard-Skills initialisieren
    private func ensureDefaultSkills() {
        guard skills.isEmpty else { return }  // nur, wenn leer

        let defaultSkills = [
            "Teamarbeit",
            "Kommunikation",
            "Swift-Entwicklung",
            "UI/UX Design",
            "Projektmanagement",
            "Zeitmanagement",
            "Problemlösung",
            "Kreativität",
            "Empathie",
            "Analytisches Denken",
        ].map { Skill(title: $0) }

        defaultSkills.forEach { context.insert($0) }
        try? context.save()
    }
}
