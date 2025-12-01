import SwiftUI
import Observation

struct MealLoggingView: View {
    @Environment(NutritionDataStore.self) var store // Access the food bank and log
    @Environment(\.dismiss) var dismiss // Used to close the modal sheet
    
    // MARK: - State Variables for User Input
    // Note: selectedFood is Optional, as the user might not select one initially.
    @State private var selectedFoodID: UUID?
    @State private var servingsConsumed: Double = 1.0
    @State private var mealType: MealType = .lunch
    @State private var selectedDate: Date = Date()
    
    // Add this computed property right after your @State variables:
    var selectedFoodDefinition: FoodDefinition? {
        // Only search the bank if we have a selected ID
        guard let id = selectedFoodID else { return nil }
        return store.foodBank.first(where: { $0.id == id })
    }
    
    var body: some View {
        NavigationStack {
            Form {
                // MARK: - Date and Meal Type
                Section("When and What Meal") {
                    DatePicker("Date Eaten", selection: $selectedDate)
                    
                    Picker("Meal Type", selection: $mealType) {
                        // Iterate through the MealType enum cases
                        ForEach(MealType.allCases, id: \.self) { type in
                            Text(type.rawValue).tag(type)
                        }
                    }
                }
                
                // MARK: - Select Food from Bank (ID-based)
                Section("Select Food from Bank") {
                    if store.foodBank.isEmpty {
                        Text("Food Bank is Empty. Add a new food definition first!")
                            .foregroundColor(.red)
                    } else {
                        Picker("Food Definition", selection: $selectedFoodID) {
                            // Placeholder: tag is nil (optional UUID)
                            Text("Select a Food").tag(nil as UUID?)

                            // Items: tags are the food's ID (non-optional UUID)
                            ForEach(store.foodBank, id: \.id) { food in
                                Text(food.name).tag(food.id as UUID?)
                            }
                        }
                        .pickerStyle(.menu)
                    }
                }
                
                // MARK: - Servings Input
                Section("Servings Consumed") {
                    HStack {
                        Text("Servings:")
                        TextField("Amount", value: $servingsConsumed, formatter: NumberFormatter())
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                        
                        // Display the unit from the selected food for clarity
                        Text(selectedFoodDefinition?.unit ?? "unit")
                            .foregroundColor(.secondary)
                    }
                }
                
                // MARK: - Log Button
                Button("Log Meal to Daily History") {
                    saveMealEntry()
                }
                .frame(maxWidth: .infinity)
                .disabled(selectedFoodID == nil) // Requires a food to be selected
                
            }
            .navigationTitle("Log Meal Event")
            // Toolbar for the "Cancel" button to dismiss the modal
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    // MARK: - Save Function
    func saveMealEntry() {
        // 1. Guard against nil ID
        guard let foodID = selectedFoodID,
              // 2. Look up the full FoodDefinition object using the ID
              let food = store.foodBank.first(where: { $0.id == foodID })
        else { return }
        
        // 3. Create the new MealEntry object
        let newEntry = MealEntry(
            foodDefinitionID: food.id, // Use the ID found
            servingsConsumed: servingsConsumed,
            date: selectedDate,
            mealType: mealType
        )
        
        // 4. Add the entry to the shared daily log
        store.dailyLog.append(newEntry)
        
        // 5. Dismiss the logging sheet
        dismiss()
    }
}

#Preview {
    MealLoggingView()
        .environment(NutritionDataStore())
}
