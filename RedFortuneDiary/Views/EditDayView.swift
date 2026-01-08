
import SwiftUI

struct EditDayView: View {
    let date: Date
    @State private var selectedLuck: Luck?
    @State private var note: String = ""
    @ObservedObject var dataManager = DataManager.shared
    @Environment(\.dismiss) var dismiss
    
    init(date: Date) {
        self.date = date
        if let entry = dataManager.entry(for: date) {
            _selectedLuck = State(initialValue: entry.luck)
            _note = State(initialValue: entry.note)
        }
    }
    
    var body: some View {
        ZStack {
            backgroundGradient()
            
            VStack(spacing: 20) {
                Text("Edit Day")
                    .font(.title)
                    .foregroundColor(.white)
                
                // Luck buttons similar to TodayView
                VStack(spacing: 10) {
                    Button("🔥 Lucky day") { selectedLuck = .lucky }
                        .background(selectedLuck == .lucky ? Color.orange : Color.red.opacity(0.5))
                        .cornerRadius(10)
                        .foregroundColor(.white)
                    
                    Button("⚖️ Neutral day") { selectedLuck = .neutral }
                        .background(selectedLuck == .neutral ? Color.orange : Color.red.opacity(0.5))
                        .cornerRadius(10)
                        .foregroundColor(.white)
                    
                    Button("💨 Unlucky day") { selectedLuck = .unlucky }
                        .background(selectedLuck == .unlucky ? Color.orange : Color.red.opacity(0.5))
                        .cornerRadius(10)
                        .foregroundColor(.white)
                }
                
                TextEditor(text: $note)
                    .frame(height: 200)
                    .background(Color.black.opacity(0.5))
                    .cornerRadius(10)
                    .foregroundColor(.white)
                
                Button("Save") {
                    dataManager.updateEntry(for: date, luck: selectedLuck, note: note)
                    dismiss()
                }
                .background(Color.orange)
                .cornerRadius(10)
                .foregroundColor(.white)
            }
            .padding()
        }
    }
}

