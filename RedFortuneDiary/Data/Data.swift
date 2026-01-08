import Foundation
import SwiftUI

enum Luck: String, Codable {
    case lucky = "Lucky day"
    case neutral = "Neutral day"
    case unlucky = "Unlucky day"
}

struct DayEntry: Codable, Identifiable {
    let id: UUID = UUID()
    let date: Date
    var luck: Luck?
    var note: String = ""
}

extension Date: Identifiable {
    public var id: Date { self }
}

// Data Manager
class DataManager: ObservableObject {
    static let shared = DataManager()
    @Published var entries: [DayEntry] = []
    
    private init() {
        load()
    }
    
    func load() {
        if let data = UserDefaults.standard.data(forKey: "entries") {
            do {
                entries = try JSONDecoder().decode([DayEntry].self, from: data)
            } catch {
                print("Error loading data: \(error)")
            }
        }
    }
    
    func save() {
        do {
            let data = try JSONEncoder().encode(entries)
            UserDefaults.standard.set(data, forKey: "entries")
        } catch {
            print("Error saving data: \(error)")
        }
    }
    
    func entry(for date: Date) -> DayEntry? {
        entries.first { Calendar.current.isDate($0.date, equalTo: date, toGranularity: .day) }
    }
    
    func updateEntry(for date: Date, luck: Luck?, note: String) {
        if let index = entries.firstIndex(where: { Calendar.current.isDate($0.date, equalTo: date, toGranularity: .day) }) {
            entries[index].luck = luck
            entries[index].note = note
        } else {
            entries.append(DayEntry(date: date, luck: luck, note: note))
        }
        save()
    }
    
    func deleteEntry(for date: Date) {
        entries.removeAll { Calendar.current.isDate($0.date, equalTo: date, toGranularity: .day) }
        save()
    }
    
    // Statistics calculations
    func luckyDaysCount() -> Int {
        entries.filter { $0.luck == .lucky }.count
    }
    
    func unluckyDaysCount() -> Int {
        entries.filter { $0.luck == .unlucky }.count
    }
    
    func currentStreak() -> Int {
        var streak = 0
        let today = Date()
        var currentDate = today
        while let entry = entry(for: currentDate), entry.luck == .lucky {
            streak += 1
            currentDate = Calendar.current.date(byAdding: .day, value: -1, to: currentDate)!
        }
        return streak
    }
    
    func longestStreak() -> Int {
        var maxStreak = 0
        var currentStreak = 0
        let sortedEntries = entries.sorted { $0.date < $1.date }
        for entry in sortedEntries {
            if entry.luck == .lucky {
                currentStreak += 1
                maxStreak = max(maxStreak, currentStreak)
            } else {
                currentStreak = 0
            }
        }
        return maxStreak
    }
    
    // Monthly lucky days for graph
    func monthlyLuckyDays() -> [String: Int] {
        var monthly: [String: Int] = [:]
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM yyyy"
        for entry in entries where entry.luck == .lucky {
            let key = formatter.string(from: entry.date)
            monthly[key] = (monthly[key] ?? 0) + 1
        }
        return monthly
    }
}

// Theme Manager
enum Theme: String {
    case fire, dark
}

struct ThemeManager {
    @AppStorage("theme") static var currentTheme: Theme = .fire
}

let fireGradient = LinearGradient(gradient: Gradient(colors: [.red, .orange]), startPoint: .top, endPoint: .bottom)
let darkGradient = LinearGradient(gradient: Gradient(colors: [.black, .gray]), startPoint: .top, endPoint: .bottom)
let smokeEffect = LinearGradient(gradient: Gradient(colors: [.clear, .black.opacity(0.2)]), startPoint: .top, endPoint: .bottom)
