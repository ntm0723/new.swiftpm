import Foundation

// 食べ物のデータモデル
struct FoodItem: Identifiable, Codable {
    let id = UUID()
    let name: String
    let calories: Int
    let protein: Double
    let category: String

    init(name: String, calories: Int, protein: Double, category: String = "一般") {
        self.name = name
        self.calories = calories
        self.protein = protein
        self.category = category
    }
}
