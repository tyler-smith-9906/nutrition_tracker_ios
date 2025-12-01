import SwiftUI

struct DayView: View {
    @Binding var date: Date
    let store: NutritionDataStore
    
    // Computed property to filter meals for the single selected day
    var dailyMeals: [MealEntry] {
        let calendar = Calendar.current
        return store.dailyLog.filter { meal in
            // Filter meals that fall on the selected day
            return calendar.isDate(meal.date, inSameDayAs: date)
        }
        // Sort meals by time for better display
        .sorted { $0.date < $1.date }
    }
    
    var body: some View {
        List {
            Section("Meals Eaten on \(date, style: .date)") {
                if dailyMeals.isEmpty {
                    Text("No meals logged for this day.")
                        .foregroundColor(.secondary)
                } else {
                    ForEach(dailyMeals) { meal in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(meal.mealType.rawValue)
                                    .fontWeight(.bold)
                                    .font(.caption)
                                // Find the definition name for display
                                if let definition = store.foodBank.first(where: { $0.id == meal.foodDefinitionID }) {
                                    Text("\(definition.name) (\(meal.servingsConsumed, specifier: "%.1f") \(definition.unit))")
                                        .font(.subheadline)
                                        .foregroundColor(.primary)
                                }
                            }
                            Spacer()
                            // Placeholder for calories (must calculate this here or in a separate helper)
                            // For a complete app, you would calculate the consumed calories:
                            if let definition = store.foodBank.first(where: { $0.id == meal.foodDefinitionID }) {
                                let calories = definition.macros.calories * meal.servingsConsumed
                                Text("\(calories, specifier: "%.0f") kcal")
                                    .fontWeight(.semibold)
                            } else {
                                Text("N/A")
                            }
                        }
                    }
                }
            }
        }
    }
}
