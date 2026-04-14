import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var habits: Habits
    @State private var showingConfirm = false

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Habits")) {
                    Button(role: .destructive) {
                        showingConfirm = true
                    } label: {
                        Text("Reset All Counts")
                    }
                    .confirmationDialog("Are you sure you want to reset all habit counts?", isPresented: $showingConfirm, titleVisibility: .visible) {
                        Button("Reset", role: .destructive) {
                            habits.resetCounts()
                        }
                        Button("Cancel", role: .cancel) {}
                    }
                }
                Section(header: Text("About")) {
                    Text("Habit Tracker demo app")
                        .foregroundColor(.secondary)
                }
            }
            .navigationTitle("Settings")
        }
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView().environmentObject(Habits())
    }
}