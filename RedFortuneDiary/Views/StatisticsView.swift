import SwiftUI

struct StatisticsView: View {
    @ObservedObject var dataManager = DataManager.shared
    @State private var showSettings = false
    @State private var showExport = false
    
    var body: some View {
        NavigationView {
            ZStack {
                backgroundGradient()
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        StatCard(title: "Lucky days", value: "\(dataManager.luckyDaysCount())")
                        StatCard(title: "Unlucky days", value: "\(dataManager.unluckyDaysCount())")
                        StatCard(title: "Current streak", value: "\(dataManager.currentStreak())")
                        StatCard(title: "Longest streak", value: "\(dataManager.longestStreak())")
                        
                        Text("Luck favors the brave")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding()
                        
                        MonthlyGraph()
                    }
                    .padding()
                }
            }
            .navigationTitle("Statistics")
            .toolbar {
                Button("Settings") {
                    showSettings = true
                }
            }
            .sheet(isPresented: $showSettings) {
                SettingsView()
            }
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Text(title)
            Spacer()
            Text(value)
        }
        .padding()
        .background(Color.black.opacity(0.5))
        .cornerRadius(10)
        .foregroundColor(.white)
    }
}

// Simple Monthly Graph (custom bars since no Charts in iOS 14)
struct MonthlyGraph: View {
    @ObservedObject var dataManager = DataManager.shared
    
    var monthly: [String: Int] {
        dataManager.monthlyLuckyDays()
    }
    
    var maxValue: Int {
        monthly.values.max() ?? 1
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Lucky days per month")
                .font(.headline)
                .foregroundColor(.white)
            
            ForEach(Array(monthly.keys.sorted()), id: \.self) { month in
                HStack {
                    Text(month)
                        .frame(width: 100)
                    Rectangle()
                        .fill(Color.red)
                        .frame(width: CGFloat(monthly[month] ?? 0) / CGFloat(maxValue) * 200, height: 20)
                    Text("\(monthly[month] ?? 0)")
                        .foregroundColor(.white)
                }
            }
        }
    }
}

#Preview {
    StatisticsView()
}
