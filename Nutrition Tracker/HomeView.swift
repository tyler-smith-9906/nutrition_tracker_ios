import SwiftUI

struct HomeView: View {
    // 1. Access the shared data store
    @Environment(NutritionDataStore.self) var store
    
    // 2. Complex Calculation: This computed property aggregates the data.
    var dailyTotals: MacronutrientModel {
        var totalMacros = MacronutrientModel()
        
        // Iterate over every logged meal event for today
        for meal in store.dailyLog {
            // ⭐️ Find the nutritional facts in the food bank using the ID
            if let definition = store.foodBank.first(where: { $0.id == meal.foodDefinitionID }) {
                let factor = meal.servingsConsumed
                
                // Aggregate the totals, factoring in the servings consumed
                totalMacros.calories += definition.macros.calories * factor
                totalMacros.protein += definition.macros.protein * factor
                totalMacros.carbohydrates += definition.macros.carbohydrates * factor
                totalMacros.totalFat += definition.macros.totalFat * factor
                totalMacros.fiber += definition.macros.fiber * factor
                
                // You would repeat this for ALL macros and micros
            }
        }
        return totalMacros
    }
    
    var body: some View {
        NavigationStack {
            List {
                // ... (Rest of the HomeView body remains mostly the same,
                // but replace all instances of totals with dailyTotals) ...
                
                // MARK: - Daily Calorie Total (Updated)
                Section(header: Text("Today's Totals").font(.headline)) {
                    HStack {
                        Text("Calories Consumed")
                        Spacer()
                        // Using the new dailyTotals property
                        Text("\(dailyTotals.calories, specifier: "%.0f") kcal")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.green)
                    }
                }
                
                // MARK: - Macronutrient Breakdown (Updated)
                Section(header: Text("Macronutrient Breakdown")) {
                    MacroRow(label: "Protein", value: dailyTotals.protein)
                    MacroRow(label: "Carbohydrates", value: dailyTotals.carbohydrates)
                    MacroRow(label: "Fat", value: dailyTotals.totalFat)
                    MacroRow(label: "Fiber", value: dailyTotals.fiber)
                }
                
                // MARK: - Logged Items
                Section(header: Text("Logged Food Events (\(store.dailyLog.count))")) {
                    // Display the logged events (MealEntry)
                    ForEach(store.dailyLog) { meal in
                        if let definition = store.foodBank.first(where: { $0.id == meal.foodDefinitionID }) {
                            VStack(alignment: .leading) {
                                Text("\(definition.name)").fontWeight(.semibold)
                                Text("\(meal.mealType.rawValue) - \(meal.servingsConsumed, specifier: "%.1f") \(definition.unit) serving(s)")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Home Dashboard 🏡")
        }
    }
}
// MARK: - Helper View for Macro Rows

struct MacroRow: View {
    var label: String
    var value: Double
    
    var body: some View {
        HStack {
            Text(label)
            Spacer()
            // Display with one decimal place and the 'g' unit
            Text("\(value, specifier: "%.1f") g")
                .fontWeight(.medium)
        }
    }
}
// NOTE: The MacroRow helper view remains unchanged.

#Preview {
    HomeView()
        // ⭐️ Inject the store here so the preview can find it!
        .environment(NutritionDataStore())
}
