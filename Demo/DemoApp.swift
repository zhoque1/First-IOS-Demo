//
//  DemoApp.swift
//  Demo
//
//  Created by Ziaul Hoque on 11/25/25.
//

import SwiftUI

@main
struct DemoApp: App {
    @StateObject private var habits = Habits()

    var body: some Scene {
        WindowGroup {
            TabView {
                ContentView()
                    .tabItem {
                        Image(systemName: "house")
                        Text("Home")
                    }

                TodoView()
                    .tabItem {
                        Image(systemName: "checklist")
                        Text("Todo")
                    }

                SettingsView()
                    .tabItem {
                        Image(systemName: "gearshape")
                        Text("Settings")
                    }
            }
            .environmentObject(habits)
        }
    }
}
