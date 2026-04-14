import SwiftUI

struct HabitRow: View {
    @EnvironmentObject var habits: Habits
    let habit: Habit

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(habit.name)
                    .font(.headline)
                if let desc = habit.description, !desc.isEmpty {
                    Text(desc)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                HStack(spacing: 12) {
                    Text("Count: \(habit.count)")
                        .font(.caption)
                    if let last = habit.lastCompleted {
                        Text("Last: \(formatted(date: last))")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                }
            }
            Spacer()
            Button(action: { habits.increment(habit) }) {
                Image(systemName: "plus.circle")
                    .imageScale(.large)
            }
            .buttonStyle(.borderless)
        }
        .padding(.vertical, 8)
    }

    private func formatted(date: Date) -> String {
        let fmt = DateFormatter()
        fmt.dateStyle = .short
        fmt.timeStyle = .short
        return fmt.string(from: date)
    }
}

struct HabitRow_Previews: PreviewProvider {
    static var previews: some View {
        let h = Habit(name: "Read", description: "Read 20 pages")
        HabitRow(habit: h).environmentObject(Habits())
            .previewLayout(.sizeThatFits)
            .padding()
    }
}