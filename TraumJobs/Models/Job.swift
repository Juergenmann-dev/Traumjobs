import Foundation
import SwiftData
import SwiftUI

@Model
final class Job: Identifiable {
    var id: UUID
    var title: String
    var jobDescription: String
    var salary: Double
    var isFavorite: Bool
    var skills: [Skill]  // ✅ Beziehung zu Skill
    var imageData: Data?

    init(
        title: String,
        jobDescription: String,
        salary: Double,
        isFavorite: Bool = false,
        skills: [Skill] = [],
        imageData: Data? = nil
    ) {
        self.id = UUID()
        self.title = title
        self.jobDescription = jobDescription
        self.salary = salary
        self.isFavorite = isFavorite
        self.skills = skills
        self.imageData = imageData
    }

    var image: Image {
        if let data = imageData, let uiImage = UIImage(data: data) {
            Image(uiImage: uiImage)
        } else {
            Image(systemName: "briefcase.circle.fill")
        }
    }
}
