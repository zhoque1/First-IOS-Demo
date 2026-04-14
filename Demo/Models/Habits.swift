import Foundation
import Combine

final class Habits: ObservableObject {
    @Published private(set) var items: [Habit] = [] {
        didSet { save() }
    }

    private let saveKey = "com.demo.habits"

    init() {
        load()
    }

    // MARK: - CRUD
    func add(name: String, description: String? = nil) {
        let new = Habit(name: name, description: description)
        items.append(new)
    }

    func remove(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }

    func increment(_ habit: Habit) {
        guard let idx = items.firstIndex(where: { $0.id == habit.id }) else { return }
        items[idx].count += 1
        items[idx].lastCompleted = Date()
    }

    func resetCounts() {
        for i in items.indices {
            items[i].count = 0
            items[i].lastCompleted = nil
        }
    }

    // MARK: - Persistence
    private func save() {
        do {
            let data = try JSONEncoder().encode(items)
            UserDefaults.standard.set(data, forKey: saveKey)
        } catch {
            print("Failed to save habits: \(error)")
        }
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: saveKey) else {
            items = []
            return
        }

        do {
            items = try JSONDecoder().decode([Habit].self, from: data)
        } catch {
            print("Failed to load habits: \(error) — resetting to empty list")
            items = []
        }
    }
}