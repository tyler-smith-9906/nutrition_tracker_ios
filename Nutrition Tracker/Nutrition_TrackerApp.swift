//
//  Nutrition_TrackerApp.swift
//  Nutrition Tracker
//
//  Created by Tyler Smith on 11/29/25.
//

import SwiftUI

@main
struct Nutrition_TrackerApp: App {
    @State private var dataStore = NutritionDataStore()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(dataStore)
        }
    }
}
