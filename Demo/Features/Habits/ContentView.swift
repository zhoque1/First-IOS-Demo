//
//  ContentView.swift
//  Demo
//
//  Created by Ziaul Hoque on 11/25/25.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var habits: Habits
    @State private var showingAdd = false
    @State private var editMode: EditMode = .inactive

    var body: some View {
        NavigationView {
            List {
                ForEach(habits.items) { habit in
                    HabitRow(habit: habit)
                }
                .onDelete(perform: habits.remove)
            }
            .navigationTitle("Habits")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    EditButton()
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAdd = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .environment(\.editMode, $editMode)
            .sheet(isPresented: $showingAdd) {
                AddHabitView().environmentObject(habits)
            }
        }
    }
}

#Preview {
    ContentView().environmentObject(Habits())
}
