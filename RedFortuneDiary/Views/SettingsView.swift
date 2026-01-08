import SwiftUI

struct SettingsView: View {
    @State private var reminderTime = Date()
    @AppStorage("theme") private var theme: String = Theme.fire.rawValue
    
    var body: some View {
        ZStack {
            backgroundGradient()
                .ignoresSafeArea()
            
            List { // Default iOS style list for settings (one of the 2-3 default screens)
                Section(header: Text("Theme")) {
                    Picker("Theme", selection: $theme) {
                        Text("Fire").tag(Theme.fire.rawValue)
                        Text("Dark").tag(Theme.dark.rawValue)
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }
                
                Section(header: Text("Reminders")) {
                    DatePicker("Daily reminder time", selection: $reminderTime, displayedComponents: .hourAndMinute)
                    Button("Set Reminder") {
                        setReminder()
                    }
                }
                
                Section(header: Text("Data")) {
                    Button("Reset data") {
                        DataManager.shared.entries = []
                        DataManager.shared.save()
                    }
                    .foregroundColor(.red)
                }
                
                Section(header: Text("About")) {
                    Text("Red Fortune Diary v1.0")
                    Text("Privacy Policy: We store data locally only.")
                }
            }
            .listStyle(InsetGroupedListStyle())
            .foregroundColor(.white)
        }
    }
    
    private func setReminder() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { granted, _ in
            if granted {
                let content = UNMutableNotificationContent()
                content.title = "Red Fortune Diary"
                content.body = "Don’t forget to log your luck today"
                
                let components = Calendar.current.dateComponents([.hour, .minute], from: reminderTime)
                let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: true)
                
                let request = UNNotificationRequest(identifier: "dailyLuck", content: content, trigger: trigger)
                UNUserNotificationCenter.current().add(request)
            }
        }
    }
}

#Preview {
    SettingsView()
}
