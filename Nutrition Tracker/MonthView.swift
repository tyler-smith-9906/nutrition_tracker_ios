import SwiftUI

struct MonthView: View {
    @Binding var date: Date
    let store: NutritionDataStore // Passed down from parent
    
    var body: some View {
        Text("Month View Placeholder")
            .foregroundColor(.secondary)
            .padding()
        
        Text("Currently viewing: \(date, style: .date)")
    }
}
