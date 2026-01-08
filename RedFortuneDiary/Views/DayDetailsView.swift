import SwiftUI

struct DayDetailsView: View {
    let date: Date
    @ObservedObject var dataManager = DataManager.shared
    @State private var showEdit = false
    
    var entry: DayEntry? { dataManager.entry(for: date) }
    
    var body: some View {
        ZStack {
            backgroundGradient()
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text(formattedDate(date))
                    .font(.title)
                    .foregroundColor(.white)
                
                Text(entry?.luck?.rawValue ?? "No status")
                    .font(.headline)
                    .foregroundColor(.white)
                
                Text(entry?.note ?? "No note")
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                
                Button("Edit") {
                    showEdit = true
                }
                .foregroundColor(.white)
                
                Button("Delete") {
                    dataManager.deleteEntry(for: date)
                }
                .foregroundColor(.red)
            }
            .padding()
            .sheet(isPresented: $showEdit) {
                EditDayView(date: date)
            }
        }
    }
    
    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        return formatter.string(from: date)
    }
}
