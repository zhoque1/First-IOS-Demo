import SwiftUI

struct AddHabitView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var habits: Habits

    @State private var name = ""
    @State private var detail = ""

    var isValid: Bool { Habit.isValidName(name) }

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Habit")) {
                    TextField("Name", text: $name)
                    TextField("Description (optional)", text: $detail)
                }
            }
            .navigationTitle("Add Habit")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        save()
                    }
                    .disabled(!isValid)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }

    private func save() {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard Habit.isValidName(trimmed) else { return }
        habits.add(name: trimmed, description: detail.trimmingCharacters(in: .whitespacesAndNewlines))
        dismiss()
    }
}

// Preview
struct AddHabitView_Previews: PreviewProvider {
    static var previews: some View {
        AddHabitView().environmentObject(Habits())
    }
}