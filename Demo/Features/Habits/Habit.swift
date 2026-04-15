import Foundation

struct Habit: Identifiable, Codable {
    var id: UUID = UUID()
    var name: String
    var description: String?
    var count: Int = 0
    var lastCompleted: Date?

    init(id: UUID = UUID(), name: String, description: String? = nil, count: Int = 0, lastCompleted: Date? = nil) {
        self.id = id
        self.name = name
        self.description = description
        self.count = count
        self.lastCompleted = lastCompleted
    }

    static func isValidName(_ name: String) -> Bool {
        return !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && name.trimmingCharacters(in: .whitespacesAndNewlines).count <= 100
    }
}