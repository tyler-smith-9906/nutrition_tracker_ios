import Foundation
import Observation

// The @Observable macro automatically handles change notifications.
@Observable
final class NutritionDataStore {
    
    // MARK: - App Data Containers
    var foodBank: [FoodDefinition] = []
    var dailyLog: [MealEntry] = []
    
    // MARK: - Initialization (Setup Sample Data)
    init() {
        // Load the sample definitions into the bank
        foodBank = FoodDefinition.sampleData
        
        // Create sample MealEntry events using IDs from the loaded definitions
        setupSampleLog()
    }
    
    private func setupSampleLog() {
        // Safely get the IDs of the sample foods
        guard let oatmealID = foodBank.first(where: { $0.name == "Oatmeal" })?.id,
              let chickenID = foodBank.first(where: { $0.name == "Chicken Breast" })?.id,
              let spinachID = foodBank.first(where: { $0.name == "Spinach Salad" })?.id
        else {
            return // Stop if sample data wasn't initialized correctly
        }
        
        // Create sample log entries for today
        dailyLog = [
            MealEntry(
                foodDefinitionID: oatmealID,
                servingsConsumed: 1.5,
                date: Date(),
                mealType: .breakfast
            ),
            MealEntry(
                foodDefinitionID: spinachID,
                servingsConsumed: 0.5,
                date: Date(),
                mealType: .lunch
            ),
            MealEntry(
                foodDefinitionID: chickenID,
                servingsConsumed: 1.0,
                date: Date(),
                mealType: .dinner
            )
        ]
    }
}
