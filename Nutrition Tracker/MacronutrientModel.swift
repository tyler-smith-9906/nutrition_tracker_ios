import Foundation

struct MacronutrientModel: Codable, Identifiable {
    let id = UUID() // Required for Identifiable, useful for tracking in data stores
    
    // MARK: - Energy
    var calories: Double = 0.0 // kcal
    
    // MARK: - Primary Macros (grams)
    var protein: Double = 0.0
    var carbohydrates: Double = 0.0
    var totalFat: Double = 0.0
    var fiber: Double = 0.0
    
    // MARK: - Fat Breakdown (grams)
    var saturatedFat: Double = 0.0
    var transFat: Double = 0.0
    var monounsaturatedFat: Double = 0.0
    var polyunsaturatedFat: Double = 0.0
}
