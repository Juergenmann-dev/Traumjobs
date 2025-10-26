import Foundation
import SwiftData

@Model
final class Skill: Identifiable {
    var id: UUID
    var title: String
    var jobs: [Job]   // Beziehung zu Job

    init(title: String, jobs: [Job] = []) {
        self.id = UUID()
        self.title = title
        self.jobs = jobs
    }
}
