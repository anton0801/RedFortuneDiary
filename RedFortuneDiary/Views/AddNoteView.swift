import SwiftUI

struct AddNoteView: View {
    @Binding var note: String
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            backgroundGradient()
                .ignoresSafeArea()
            
            VStack {
                Text("What happened?")
                    .font(.title)
                    .foregroundColor(.white)
                
                TextEditor(text: $note)
                    .frame(height: 200)
                    .background(Color.black.opacity(0.5))
                    .cornerRadius(10)
                    .foregroundColor(.white)
                
                Button("Save") {
                    dismiss()
                }
                .padding()
                .background(Color.orange)
                .cornerRadius(10)
                .foregroundColor(.white)
                
                Text("🂡🎩")
                    .font(.system(size: 50))
                    .padding()
            }
            .padding()
        }
    }
}
