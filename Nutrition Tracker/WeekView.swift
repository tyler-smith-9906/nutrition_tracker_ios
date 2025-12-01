import SwiftUI

struct WeekView: View {
    @Binding var date: Date
    let store: NutritionDataStore
    
    // Computed property to filter meals for the selected week
    var weeklyMeals: [MealEntry] {
        let calendar = Calendar.current
        
        // Find the date range for the current week
        guard let interval = calendar.dateInterval(of: .weekOfYear, for: date) else { return [] }
        let startOfWeek = interval.start
        let endOfWeek = interval.end

        return store.dailyLog.filter { meal in
            return meal.date >= startOfWeek && meal.date < endOfWeek
        }
        .sorted { $0.date < $1.date }
    }
    
    var body: some View {
        List {
            Section("Logged Meals for the Week") {
                if weeklyMeals.isEmpty {
                    Text("No meals logged for this week.")
                        .foregroundColor(.secondary)
                } else {
                    ForEach(weeklyMeals) { meal in
                        // Similar display logic as DayView, perhaps grouping by date
                        HStack {
                            Text("\(meal.date, style: .date)")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            // Find the definition name for display
                            if let definition = store.foodBank.first(where: { $0.id == meal.foodDefinitionID }) {
                                Text("\(meal.mealType.rawValue): \(definition.name)")
                            }
                            Spacer()
                        }
                    }
                }
            }
        }
    }
}
