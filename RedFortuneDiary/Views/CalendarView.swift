import SwiftUI

struct CalendarView: View {
    @State private var selectedMonth = Date()
    @State private var selectedDay: Date? = nil
    @ObservedObject var dataManager = DataManager.shared
    
    var body: some View {
        NavigationView {
            ZStack {
                backgroundGradient()
                    .ignoresSafeArea()
                
                VStack {
                    HStack {
                        Button(action: {
                            selectedMonth = Calendar.current.date(byAdding: .month, value: -1, to: selectedMonth)!
                        }) {
                            Image(systemName: "chevron.left")
                                .foregroundColor(.white)
                        }
                        
                        Spacer()
                        
                        Text(monthYearString(from: selectedMonth))
                            .font(.title)
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        Button(action: {
                            selectedMonth = Calendar.current.date(byAdding: .month, value: 1, to: selectedMonth)!
                        }) {
                            Image(systemName: "chevron.right")
                                .foregroundColor(.white)
                        }
                    }
                    .padding()
                    
                    CustomCalendar(date: selectedMonth, selectedDay: $selectedDay)
                }
            }
            .navigationTitle("Calendar")
            .sheet(item: $selectedDay) { day in
                DayDetailsView(date: day)
            }
        }
    }
    
    private func monthYearString(from date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        return formatter.string(from: date)
    }
}

// Custom Calendar
struct CustomCalendar: View {
    let date: Date
    @Binding var selectedDay: Date?
    @ObservedObject var dataManager = DataManager.shared
    
    private let calendar = Calendar.current
    private let weekdays = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
    
    var body: some View {
        let firstDayOfMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: date))!
        let daysInMonth = calendar.range(of: .day, in: .month, for: date)!.count
        let firstWeekday = calendar.component(.weekday, from: firstDayOfMonth)
        
        VStack(spacing: 10) {
            HStack {
                ForEach(weekdays, id: \.self) { day in
                    Text(day)
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.white)
                }
            }
            .padding(.horizontal)
            
            ForEach(0..<6) { week in
                HStack {
                    ForEach(1..<8) { weekday in
                        let dayOffset = week * 7 + weekday - firstWeekday
                        if dayOffset >= 0 && dayOffset < daysInMonth {
                            let dayDate = calendar.date(byAdding: .day, value: dayOffset, to: firstDayOfMonth)!
                            let entry = dataManager.entry(for: dayDate)
                            Button(action: {
                                selectedDay = dayDate
                            }) {
                                Circle()
                                    .fill(dayColor(entry?.luck))
                                    .frame(width: 40, height: 40)
                                    .overlay(
                                        Text("\(dayOffset + 1)")
                                            .foregroundColor(.white)
                                    )
                            }
                        } else {
                            Color.clear
                                .frame(width: 40, height: 40)
                        }
                    }
                }
                .padding(.horizontal)
            }
        }
    }
    
    private func dayColor(_ luck: Luck?) -> Color {
        switch luck {
        case .lucky: return .red
        case .neutral: return .gray
        case .unlucky: return .black
        case .none: return .orange.opacity(0.3)
        }
    }
}

#Preview {
    CalendarView()
}
