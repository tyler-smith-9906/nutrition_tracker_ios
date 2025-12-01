import SwiftUI

struct SupplementView: View {
    var body: some View {
        NavigationStack {
            List {
                Text("Multivitamin")
                Text("Creatine")
                Text("Omega-3")
            }
            .navigationTitle("Supplements")
        }
    }
}

#Preview {
    SupplementView()
}
