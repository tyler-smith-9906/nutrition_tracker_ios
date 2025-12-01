import Foundation

// MARK: - Helper Enum for Meal Type
enum MealType: String, Codable, CaseIterable {
    case breakfast = "Breakfast"
    case lunch = "Lunch"
    case dinner = "Dinner"
    case snack = "Snack"
}

// MARK: - MealEntry Model (The Logged Event)
struct MealEntry: Codable, Identifiable {
    let id = UUID()
    
    // Links back to the FoodDefinition in the Bank
    // This allows us to look up the nutritional facts later.
    var foodDefinitionID: UUID
    
    // The amount consumed (this is the user's input at logging time)
    var servingsConsumed: Double
    
    // Contextual Data
    var date: Date
    var mealType: MealType
}
