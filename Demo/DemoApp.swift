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
                HabitsListView()
                    .tabItem {
                        Image(systemName: "house")
                        Text("Home")
                    }

                TodoFeatureView()
                    .tabItem {
                        Image(systemName: "checklist")
                        Text("Todo")
                    }

                GamesView()
                    .tabItem {
                        Image(systemName: "gamecontroller")
                        Text("Games")
                    }

                HealthView()
                    .tabItem {
                        Image(systemName: "heart")
                        Text("Health")
                    }

                SettingsFeatureView()
                    .tabItem {
                        Image(systemName: "gearshape")
                        Text("Settings")
                    }
            }
            .environmentObject(habits)
        }
    }
}
