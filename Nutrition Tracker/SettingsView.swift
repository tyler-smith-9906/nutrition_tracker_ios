import SwiftUI

struct SettingsView: View {
    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("User Profile")) {
                    Text("Edit Goals")
                    Text("Personal Details")
                }
                
                Section(header: Text("App")) {
                    Text("Notifications")
                    Text("Privacy Policy")
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
}
