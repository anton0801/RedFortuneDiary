
import SwiftUI

struct SplashView: View {
    @State private var isActive = false
    
    var body: some View {
        if isActive {
            if UserDefaults.standard.bool(forKey: "onboarded") {
                MainView()
            } else {
                OnboardingView()
            }
        } else {
            ZStack {
                fireGradient
                    .ignoresSafeArea()
                
                VStack {
                    Text("🎩🂡")
                        .font(.system(size: 100))
                        .shadow(color: .yellow, radius: 10)
                    Text("Red Fortune Diary")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .shadow(color: .orange, radius: 5)
                }
                .overlay(smokeEffect)
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                    withAnimation {
                        isActive = true
                    }
                }
            }
        }
    }
}

#Preview {
    SplashView()
}
