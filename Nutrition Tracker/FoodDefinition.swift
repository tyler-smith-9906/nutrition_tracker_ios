import Foundation

// MARK: - Parent Model
struct FoodDefinition: Codable, Identifiable {
    let id = UUID()
    var name: String
    var servingSize: Double // e.g., 1.0
    var unit: String // e.g., "cup", "serving", "g"
    
    // Embedded Models
    var macros: MacronutrientModel = MacronutrientModel()
    var micros: MicronutrientModel = MicronutrientModel()
    
    // MARK: - Sample Data for Testing
    static let sampleData: [FoodDefinition] = [
        FoodDefinition(
            name: "Oatmeal",
            servingSize: 1.0,
            unit: "cup",
            macros: MacronutrientModel(calories: 166, protein: 5.9, carbohydrates: 28.1, totalFat: 3.6, fiber: 4.0)
        ),
        FoodDefinition(
            name: "Chicken Breast",
            servingSize: 4.0,
            unit: "oz",
            macros: MacronutrientModel(calories: 186, protein: 35.0, carbohydrates: 0.0, totalFat: 4.0, fiber: 0.0)
        ),
        FoodDefinition(
            name: "Spinach Salad",
            servingSize: 1.0,
            unit: "bowl",
            macros: MacronutrientModel(calories: 45, protein: 2.0, carbohydrates: 7.0, totalFat: 1.5, fiber: 3.0)
        )
    ]
}

// MARK: - Array Extension for Calculation
extension Array where Element == FoodDefinition {
    // This function iterates over all FoodDefinitions and sums up the macro properties.
    var totalMacros: MacronutrientModel {
        return self.reduce(MacronutrientModel()) { result, item in
            var total = result
            total.calories += item.macros.calories
            total.protein += item.macros.protein
            total.carbohydrates += item.macros.carbohydrates
            total.totalFat += item.macros.totalFat
            total.fiber += item.macros.fiber
            
            // You would repeat this for ALL sub-macros (saturatedFat, mono, poly)
            // but we'll stick to the main ones for this view.
            
            return total
        }
    }
}
