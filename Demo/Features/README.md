# Features

This folder contains lightweight feature wrappers that forward to the existing implementation in `Demo/`.

Structure (logical):

- Features/Habits/
  - HabitsListView.swift -> forwards to existing `ContentView` (Habits list)
- Features/Todo/
  - TodoFeatureView.swift -> forwards to `TodoView`
- Features/Settings/
  - SettingsFeatureView.swift -> forwards to `SettingsView`

Notes:
- These wrappers allow a feature-based layout without duplicating types.
- If you want to fully relocate files into these folders, update the Xcode project (`.pbxproj`) so Xcode references the moved files, or re-add them in the Xcode project navigator.
- I created these wrappers so we can start using a feature-based API (`HabitsListView`, `TodoFeatureView`, `SettingsFeatureView`) while keeping the original sources untouched.
