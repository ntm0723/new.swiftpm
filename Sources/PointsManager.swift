import Foundation
import SwiftUI

// えらいポイントを管理するクラス
class PointsManager: ObservableObject {
    @Published var totalPoints: Int {
        didSet {
            savePoints()
        }
    }

    @Published var todaySelections: Int {
        didSet {
            saveTodaySelections()
        }
    }

    private let pointsKey = "totalEraiPoints"
    private let selectionsKey = "todaySelections"
    private let lastDateKey = "lastDate"

    init() {
        self.totalPoints = UserDefaults.standard.integer(forKey: pointsKey)
        self.todaySelections = UserDefaults.standard.integer(forKey: selectionsKey)

        // 日付が変わっていたら今日の選択回数をリセット
        let lastDate = UserDefaults.standard.string(forKey: lastDateKey)
        let today = Self.dateString()
        if lastDate != today {
            todaySelections = 0
            UserDefaults.standard.set(today, forKey: lastDateKey)
        }
    }

    func addPoints(_ points: Int) {
        totalPoints += points
        todaySelections += 1
    }

    func resetPoints() {
        totalPoints = 0
        todaySelections = 0
    }

    private func savePoints() {
        UserDefaults.standard.set(totalPoints, forKey: pointsKey)
    }

    private func saveTodaySelections() {
        UserDefaults.standard.set(todaySelections, forKey: selectionsKey)
    }

    private static func dateString() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: Date())
    }
}
