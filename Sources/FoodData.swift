import Foundation

// サンプル食べ物データ
struct FoodData {
    static let allFoods: [FoodItem] = [
        // 日高屋メニュー
        FoodItem(name: "日高屋 中華そば", calories: 624, protein: 24.3, category: "日高屋"),
        FoodItem(name: "日高屋 野菜たっぷりタンメン", calories: 713, protein: 25.7, category: "日高屋"),
        FoodItem(name: "日高屋 餃子（6個）", calories: 312, protein: 12.1, category: "日高屋"),
        FoodItem(name: "日高屋 チャーハン", calories: 687, protein: 16.4, category: "日高屋"),

        // 吉野家メニュー
        FoodItem(name: "吉野家 牛丼 並盛", calories: 635, protein: 21.9, category: "吉野家"),
        FoodItem(name: "吉野家 牛丼 大盛", calories: 895, protein: 31.3, category: "吉野家"),
        FoodItem(name: "吉野家 豚丼 並盛", calories: 633, protein: 20.6, category: "吉野家"),

        // 松屋メニュー
        FoodItem(name: "松屋 牛めし 並盛", calories: 709, protein: 24.5, category: "松屋"),
        FoodItem(name: "松屋 牛めし 大盛", calories: 960, protein: 33.9, category: "松屋"),
        FoodItem(name: "松屋 カレー 並盛", calories: 832, protein: 17.2, category: "松屋"),

        // すき家メニュー
        FoodItem(name: "すき家 牛丼 並盛", calories: 733, protein: 23.5, category: "すき家"),
        FoodItem(name: "すき家 牛丼 大盛", calories: 1008, protein: 33.1, category: "すき家"),

        // 一般的な食べ物
        FoodItem(name: "とんかつ定食", calories: 920, protein: 35.0, category: "定食"),
        FoodItem(name: "唐揚げ定食", calories: 780, protein: 42.0, category: "定食"),
        FoodItem(name: "サバの塩焼き定食", calories: 520, protein: 38.0, category: "定食"),
        FoodItem(name: "焼き魚定食", calories: 480, protein: 35.0, category: "定食"),

        // ラーメン
        FoodItem(name: "ラーメン（醤油）", calories: 436, protein: 17.5, category: "ラーメン"),
        FoodItem(name: "ラーメン（味噌）", calories: 560, protein: 21.3, category: "ラーメン"),
        FoodItem(name: "ラーメン（豚骨）", calories: 650, protein: 23.8, category: "ラーメン"),
        FoodItem(name: "家で作るラーメン", calories: 380, protein: 12.5, category: "ラーメン"),

        // 丼もの
        FoodItem(name: "親子丼", calories: 731, protein: 32.0, category: "丼もの"),
        FoodItem(name: "カツ丼", calories: 893, protein: 33.5, category: "丼もの"),
        FoodItem(name: "天丼", calories: 790, protein: 24.0, category: "丼もの"),

        // ファストフード
        FoodItem(name: "ビッグマック", calories: 525, protein: 26.0, category: "ファストフード"),
        FoodItem(name: "フィレオフィッシュ", calories: 323, protein: 14.0, category: "ファストフード"),
        FoodItem(name: "チキンナゲット5個", calories: 270, protein: 15.0, category: "ファストフード"),

        // 軽食
        FoodItem(name: "おにぎり（鮭）", calories: 180, protein: 4.5, category: "軽食"),
        FoodItem(name: "おにぎり（ツナマヨ）", calories: 220, protein: 6.0, category: "軽食"),
        FoodItem(name: "サンドイッチ（卵）", calories: 260, protein: 11.0, category: "軽食"),
        FoodItem(name: "サラダチキン", calories: 110, protein: 24.0, category: "軽食"),

        // デザート
        FoodItem(name: "ショートケーキ", calories: 308, protein: 5.2, category: "デザート"),
        FoodItem(name: "アップルパイ", calories: 237, protein: 2.1, category: "デザート"),
        FoodItem(name: "ヨーグルト", calories: 62, protein: 3.6, category: "デザート"),
        FoodItem(name: "果物（りんご）", calories: 57, protein: 0.2, category: "デザート")
    ]

    static func getFoodsByCategory(_ category: String) -> [FoodItem] {
        return allFoods.filter { $0.category == category }
    }

    static var categories: [String] {
        return Array(Set(allFoods.map { $0.category })).sorted()
    }
}
