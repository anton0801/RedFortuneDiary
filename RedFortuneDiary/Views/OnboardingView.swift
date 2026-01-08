import SwiftUI

struct OnboardingView: View {
    @State private var selection = 0
    @State var goToMain = false
    
    var body: some View {
        ZStack {
            TabView(selection: $selection) {
                OnboardingPage(text: "Track your daily luck", tag: 0)
                OnboardingPage(text: "Save notes and moments", tag: 1)
                OnboardingPage(text: "See your luck statistics", tag: 2)
            }
            .tabViewStyle(PageTabViewStyle())
            .indexViewStyle(.page(backgroundDisplayMode: .always))
            .background(fireGradient)
            .ignoresSafeArea()
            
            VStack {
                Spacer()
                HStack {
                    Button("Skip") {
                        completeOnboarding()
                    }
                    .foregroundColor(.white)
                    
                    Spacer()
                    
                    if selection < 2 {
                        Button("Next") {
                            withAnimation {
                                selection += 1
                            }
                        }
                        .foregroundColor(.white)
                    } else {
                        Button("Start") {
                            completeOnboarding()
                        }
                        .foregroundColor(.white)
                    }
                }
                .padding()
            }
        }
        .fullScreenCover(isPresented: $goToMain) {
            MainView()
        }
    }
    
    private func completeOnboarding() {
        UserDefaults.standard.set(true, forKey: "onboarded")
        goToMain = true
    }
}

#Preview {
    OnboardingView()
}

struct OnboardingPage: View {
    let text: String
    let tag: Int
    
    var body: some View {
        VStack {
            Text(text)
                .font(.title)
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .padding()
            Text("🎩🂡")
                .font(.system(size: 80))
        }
        .tag(tag)
    }
}
