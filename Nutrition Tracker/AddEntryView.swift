import SwiftUI

struct AddEntryView: View {
    // 1. Create the temporary FoodDefinition model using @State
    @State private var newFoodDefinition = FoodDefinition(name: "", servingSize: 1.0, unit: "g")
    @Environment(NutritionDataStore.self) var store
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            Form {
                // MARK: - General Details
                Section("Food Details") {
                    TextField("Name (e.g., Apple, Salad)", text: $newFoodDefinition.name)
                    
                    HStack {
                        Text("Serving Size:")
                        TextField("Amount", value: $newFoodDefinition.servingSize, formatter: NumberFormatter())
                            .keyboardType(.decimalPad)
                        
                        Picker("Unit", selection: $newFoodDefinition.unit) {
                            Text("g").tag("g")
                            Text("oz").tag("oz")
                            Text("serving").tag("serving")
                            Text("unit").tag("unit")
                        }
                        .pickerStyle(.menu)
                    }
                }
                
                // MARK: - Macronutrients (grams)
                Section("Macronutrients (grams)") {
                    NutrientInputRow(label: "Calories (kcal)", value: $newFoodDefinition.macros.calories, unit: "kcal")
                    
                    NutrientInputRow(label: "Protein", value: $newFoodDefinition.macros.protein)
                    NutrientInputRow(label: "Carbs", value: $newFoodDefinition.macros.carbohydrates)
                    NutrientInputRow(label: "Total Fat", value: $newFoodDefinition.macros.totalFat)
                    NutrientInputRow(label: "Fiber", value: $newFoodDefinition.macros.fiber)
                }
                
                // --- NEW MICRONUTRIENT SECTIONS START HERE ---
                
                // MARK: - Vitamins
                Section("Vitamins") {
                    // Fat-Soluble (A, D, E, K)
                    NutrientInputRow(label: "Vitamin A (RAE)", value: $newFoodDefinition.micros.vitaminA_RAE, unit: "µg RAE")
                    NutrientInputRow(label: "Vitamin D", value: $newFoodDefinition.micros.vitaminD, unit: "IU") // Often measured in IU or µg
                    NutrientInputRow(label: "Vitamin E", value: $newFoodDefinition.micros.vitaminE, unit: "mg")
                    NutrientInputRow(label: "Vitamin K1", value: $newFoodDefinition.micros.vitaminK1_phylloquinone, unit: "µg")
                    
                    // Water-Soluble (C, B-Complex)
                    NutrientInputRow(label: "Vitamin C", value: $newFoodDefinition.micros.vitaminC, unit: "mg")
                    NutrientInputRow(label: "Thiamin (B1)", value: $newFoodDefinition.micros.thiamin_B1, unit: "mg")
                    NutrientInputRow(label: "Folate (B9)", value: $newFoodDefinition.micros.folate_DFE, unit: "µg DFE")
                }
                
                // MARK: - Minerals
                Section("Key Minerals") {
                    NutrientInputRow(label: "Calcium", value: $newFoodDefinition.micros.calcium, unit: "mg")
                    NutrientInputRow(label: "Iron", value: $newFoodDefinition.micros.iron, unit: "mg")
                    NutrientInputRow(label: "Sodium", value: $newFoodDefinition.micros.sodium, unit: "mg")
                    NutrientInputRow(label: "Potassium", value: $newFoodDefinition.micros.potassium, unit: "mg")
                }
                
                // MARK: - Bioactive Compounds (Example)
                Section("Other Compounds (mg)") {
                    NutrientInputRow(label: "Choline", value: $newFoodDefinition.micros.choline, unit: "mg")
                    NutrientInputRow(label: "Lutein", value: $newFoodDefinition.micros.lutein, unit: "mg")
                }
                
                // --- NEW MICRONUTRIENT SECTIONS END HERE ---
                
                // MARK: - Saving
                Section {
                    Button("Add Food Item") {
                        saveFoodDefinition()
                    }
                    .frame(maxWidth: .infinity)
                    .disabled(newFoodDefinition.name.isEmpty)
                }
            }
            .navigationTitle("Add New Food ➕")
        }
    }
    
    // MARK: - Functions (Remains the same for now)
    func saveFoodDefinition() {
        let itemToSave = newFoodDefinition
        store.foodBank.append(itemToSave)
        // This is where the actual storage logic will go next!
        print("Attempting to save: \(itemToSave.name) with \(itemToSave.micros.vitaminC) mg Vitamin C.")
        
        // Reset the form
        newFoodDefinition = FoodDefinition(name: "", servingSize: 1.0, unit: "g")
        // dismiss()
    }
}

// MARK: - Helper View for Nutrient Input
// This struct must be defined OUTSIDE of AddEntryView, but within the same file.

struct NutrientInputRow: View {
    var label: String
    // @Binding allows two-way communication with the parent view's @State variable
    @Binding var value: Double
    var unit: String = "g"
    
    var body: some View {
        HStack {
            Text(label)
            Spacer()
            TextField("0.0", value: $value, formatter: NumberFormatter())
                .keyboardType(.decimalPad)
                .multilineTextAlignment(.trailing)
            Text(unit)
                .foregroundColor(.secondary)
        }
    }
}

// NOTE: The NutrientInputRow struct remains unchanged and works for all these fields.

#Preview {
    AddEntryView()
        // Inject the store here as well
        .environment(NutritionDataStore())
}
