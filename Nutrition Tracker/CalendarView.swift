import SwiftUI

// Assume CalendarViewMode enum is accessible

struct CalendarView: View {
    @Environment(NutritionDataStore.self) var store // Access the log data
    @State private var showingLogSheet = false
    // State to control the calendar's display mode (default to Month)
    @State private var selectedMode: CalendarViewMode = .month
    // State to track the currently viewed date/week/month
    @State private var selectedDate: Date = Date()
    // This function returns the start and end of the currently selected period.
    func getPeriodRange(for date: Date, mode: CalendarViewMode) -> (start: Date, end: Date) {
        let calendar = Calendar.current
        var calculatedStart: Date
        var calculatedEnd: Date
        switch mode {
        case .day:
            calculatedStart = calendar.startOfDay(for: date)
            // The end date is the start of the *next* day (half-open range [start, end))
            calculatedEnd = calendar.date(byAdding: .day, value: 1, to: calculatedStart)!
        case .week:
            // Find the start of the week (e.g., Sunday)
            calculatedStart = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: date))!
            // The end is the start of the next week
            calculatedEnd = calendar.date(byAdding: .day, value: 7, to: calculatedStart)!
        case .month:
            // Find the start of the month
            calculatedStart = calendar.date(from: calendar.dateComponents([.year, .month], from: date))!
            // The end is the start of the next month
            calculatedEnd = calendar.date(byAdding: .month, value: 1, to: calculatedStart)!
        }
        return (start: calculatedStart, end: calculatedEnd)
    }
    // MARK: - Computed Properties for Aggregation
    var totalNutrientsForSelectedPeriod: MacronutrientModel {
            // 1. Get the start and end date for the selected period
        let range = getPeriodRange(for: selectedDate, mode: selectedMode)
        let startDate = range.start
        let endDate = range.end
            
        var totalMacros = MacronutrientModel()
            
        // 2. Filter the dailyLog based on the date range
        let filteredLog = store.dailyLog.filter { meal in
            return meal.date >= startDate && meal.date < endDate
        }

            // 3. Aggregate the totals (Factoring in servings)
        for meal in filteredLog {
            if let definition = store.foodBank.first(where: { $0.id == meal.foodDefinitionID }) {
                let factor = meal.servingsConsumed
                totalMacros.calories += definition.macros.calories * factor
                totalMacros.protein += definition.macros.protein * factor
                totalMacros.carbohydrates += definition.macros.carbohydrates * factor
                totalMacros.totalFat += definition.macros.totalFat * factor
                // NOTE: You would repeat this aggregation for all micronutrients as well
            }
        }
        return totalMacros
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // 1. Mode Selector (Segmented Control)
                Picker("View Mode", selection: $selectedMode) {
                    ForEach(CalendarViewMode.allCases) { mode in
                        Text(mode.rawValue).tag(mode)
                    }
                }
                .pickerStyle(.segmented)
                .padding([.horizontal, .top])
                
                // 2. Date Picker (Dynamically changes based on mode)
                HStack {
                    // ⭐️ FUTURE LOGIC: Use buttons to navigate previous/next period
                    Spacer()
                    DatePicker("", selection: $selectedDate, displayedComponents: .date)
                        .labelsHidden()
                    Spacer()
                }
                .padding(.bottom, 8)

                // 3. Current Nutrient Totals for the Selected Period
                Group {
                    // Display the key total macros for the selected time frame
                    HStack {
                        VStack(alignment: .leading) {
                            Text("\(selectedMode.rawValue) Totals")
                                .font(.headline)
                            Text("Total Calories: \(totalNutrientsForSelectedPeriod.calories, specifier: "%.0f") kcal")
                                .font(.subheadline)
                                .fontWeight(.bold)
                                .foregroundColor(.green)
                        }
                        Spacer()
                        VStack(alignment: .trailing) {
                            Text("P: \(totalNutrientsForSelectedPeriod.protein, specifier: "%.0f") g")
                            Text("C: \(totalNutrientsForSelectedPeriod.carbohydrates, specifier: "%.0f") g")
                            Text("F: \(totalNutrientsForSelectedPeriod.totalFat, specifier: "%.0f") g")
                        }
                        .font(.caption)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                }
                .padding(.horizontal)
                
                // --- Main Calendar Content ---
                // Conditional View Switching based on selectedMode
                ZStack {
                    switch selectedMode {
                    case .month:
                        MonthView(date: $selectedDate, store: store)
                    case .week:
                        WeekView(date: $selectedDate, store: store)
                    case .day:
                        DayView(date: $selectedDate, store: store)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                // Log Meal Button (Remains)
                Button("Log a Meal") {
                    showingLogSheet = true
                }
                .padding(.bottom)
                .buttonStyle(.borderedProminent)
            }
            .navigationTitle("Calendar 🗓️")
            .sheet(isPresented: $showingLogSheet) {
                MealLoggingView()
            }
        }
    }
}
#Preview {
    // Remember to inject the store for the preview to work!
    CalendarView()
        .environment(NutritionDataStore())
}
