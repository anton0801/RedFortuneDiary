import SwiftUI

struct TodayView: View {
    @State private var selectedLuck: Luck?
    @State private var showNote = false
    @State private var note = ""
    let today = Date()
    @ObservedObject var dataManager = DataManager.shared
    
    var body: some View {
        NavigationView {
            ZStack {
                backgroundGradient()
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Text(formattedDate(today))
                        .font(.title)
                        .foregroundColor(.white)
                    
                    Text("How lucky was your day?")
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    VStack(spacing: 10) {
                        Button(action: { selectedLuck = .lucky }) {
                            Text("🔥 Lucky day")
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(selectedLuck == .lucky ? Color.orange : Color.red.opacity(0.5))
                                .cornerRadius(10)
                                .foregroundColor(.white)
                        }
                        
                        Button(action: { selectedLuck = .neutral }) {
                            Text("⚖️ Neutral day")
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(selectedLuck == .neutral ? Color.orange : Color.red.opacity(0.5))
                                .cornerRadius(10)
                                .foregroundColor(.white)
                        }
                        
                        Button(action: { selectedLuck = .unlucky }) {
                            Text("💨 Unlucky day")
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(selectedLuck == .unlucky ? Color.orange : Color.red.opacity(0.5))
                                .cornerRadius(10)
                                .foregroundColor(.white)
                        }
                    }
                    .padding(.horizontal)
                    
                    Button("Add note") {
                        showNote = true
                    }
                    .foregroundColor(.white)
                    .sheet(isPresented: $showNote) {
                        AddNoteView(note: $note)
                    }
                    
                    Button("Save day") {
                        dataManager.updateEntry(for: today, luck: selectedLuck, note: note)
                        selectedLuck = nil
                        note = ""
                    }
                    .padding()
                    .background(Color.orange)
                    .cornerRadius(10)
                    .foregroundColor(.white)
                    .disabled(selectedLuck == nil)
                }
                .padding()
            }
            .navigationTitle("Today")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        return formatter.string(from: date)
    }
}

#Preview {
    TodayView()
}
