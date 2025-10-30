import SwiftUI

struct ComparisonView: View {
    @ObservedObject var pointsManager: PointsManager
    @Environment(\.dismiss) private var dismiss

    @State private var selectedFood1: FoodItem?
    @State private var selectedFood2: FoodItem?
    @State private var showResult = false
    @State private var selectedChoice: FoodItem?

    var body: some View {
        ZStack {
            // 背景グラデーション
            LinearGradient(
                gradient: Gradient(colors: [Color.orange.opacity(0.2), Color.pink.opacity(0.3)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 25) {
                    // タイトル
                    Text("どっちを食べる？")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.orange, .pink],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .padding(.top, 20)

                    // 食べ物選択1
                    VStack(alignment: .leading, spacing: 10) {
                        Text("選択肢 1")
                            .font(.system(size: 18, weight: .semibold, design: .rounded))
                            .foregroundColor(.orange)

                        FoodPickerCard(selectedFood: $selectedFood1, cardColor: .orange)
                    }
                    .padding(.horizontal, 20)

                    // VS表示
                    Text("VS")
                        .font(.system(size: 36, weight: .black, design: .rounded))
                        .foregroundColor(.pink)
                        .padding(.vertical, 10)

                    // 食べ物選択2
                    VStack(alignment: .leading, spacing: 10) {
                        Text("選択肢 2")
                            .font(.system(size: 18, weight: .semibold, design: .rounded))
                            .foregroundColor(.pink)

                        FoodPickerCard(selectedFood: $selectedFood2, cardColor: .pink)
                    }
                    .padding(.horizontal, 20)

                    // 比較ボタン
                    if selectedFood1 != nil && selectedFood2 != nil {
                        Button(action: {
                            // 何もせず、下の選択ボタンを表示
                        }) {
                            HStack(spacing: 10) {
                                Image(systemName: "arrow.left.arrow.right.circle.fill")
                                    .font(.system(size: 24))
                                Text("比較結果")
                                    .font(.system(size: 22, weight: .bold, design: .rounded))
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 15)
                            .background(
                                LinearGradient(
                                    colors: [.orange, .pink],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(15)
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 10)

                        // 比較結果表示
                        ComparisonResultView(
                            food1: selectedFood1!,
                            food2: selectedFood2!,
                            onSelect: { selectedFood in
                                selectedChoice = selectedFood
                                showResult = true
                            }
                        )
                    }
                }
                .padding(.bottom, 30)
            }
        }
        .navigationTitle("食べ物を比較")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $showResult) {
            if let choice = selectedChoice, let food1 = selectedFood1, let food2 = selectedFood2 {
                ResultView(
                    selectedFood: choice,
                    otherFood: choice.id == food1.id ? food2 : food1,
                    pointsManager: pointsManager
                )
            }
        }
    }
}

// 食べ物選択カード
struct FoodPickerCard: View {
    @Binding var selectedFood: FoodItem?
    let cardColor: Color

    var body: some View {
        Menu {
            ForEach(FoodData.categories, id: \.self) { category in
                Menu(category) {
                    ForEach(FoodData.getFoodsByCategory(category)) { food in
                        Button(action: {
                            selectedFood = food
                        }) {
                            Text(food.name)
                        }
                    }
                }
            }
        } label: {
            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    if let food = selectedFood {
                        Text(food.name)
                            .font(.system(size: 20, weight: .bold, design: .rounded))
                            .foregroundColor(.primary)

                        HStack(spacing: 15) {
                            Label("\(food.calories) kcal", systemImage: "flame.fill")
                                .font(.system(size: 16, weight: .medium, design: .rounded))
                                .foregroundColor(cardColor)

                            Label("\(String(format: "%.1f", food.protein))g", systemImage: "bolt.fill")
                                .font(.system(size: 16, weight: .medium, design: .rounded))
                                .foregroundColor(cardColor.opacity(0.8))
                        }

                        Text(food.category)
                            .font(.system(size: 14, design: .rounded))
                            .foregroundColor(.secondary)
                    } else {
                        Text("タップして選択")
                            .font(.system(size: 20, weight: .semibold, design: .rounded))
                            .foregroundColor(.secondary)
                    }
                }

                Spacer()

                Image(systemName: "chevron.down.circle.fill")
                    .font(.system(size: 28))
                    .foregroundColor(cardColor)
            }
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.white)
                    .shadow(color: cardColor.opacity(0.3), radius: 8, x: 0, y: 4)
            )
        }
    }
}

// 比較結果ビュー
struct ComparisonResultView: View {
    let food1: FoodItem
    let food2: FoodItem
    let onSelect: (FoodItem) -> Void

    var body: some View {
        VStack(spacing: 20) {
            Text("どっちを選ぶ？")
                .font(.system(size: 22, weight: .bold, design: .rounded))
                .foregroundColor(.purple)

            HStack(spacing: 15) {
                // 選択肢1
                SelectionButton(food: food1, isLowerCalorie: food1.calories <= food2.calories) {
                    onSelect(food1)
                }

                // 選択肢2
                SelectionButton(food: food2, isLowerCalorie: food2.calories <= food1.calories) {
                    onSelect(food2)
                }
            }
            .padding(.horizontal, 20)
        }
        .padding(.vertical, 20)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.white.opacity(0.8))
                .shadow(color: .purple.opacity(0.2), radius: 8, x: 0, y: 4)
        )
        .padding(.horizontal, 20)
    }
}

// 選択ボタン
struct SelectionButton: View {
    let food: FoodItem
    let isLowerCalorie: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 10) {
                Text(food.name)
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundColor(.primary)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)

                Text("\(food.calories) kcal")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundColor(isLowerCalorie ? .green : .orange)

                if isLowerCalorie {
                    Image(systemName: "hand.thumbsup.fill")
                        .font(.system(size: 24))
                        .foregroundColor(.green)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .padding(.horizontal, 10)
            .background(
                RoundedRectangle(cornerRadius: 15)
                    .fill(isLowerCalorie ? Color.green.opacity(0.1) : Color.orange.opacity(0.1))
                    .overlay(
                        RoundedRectangle(cornerRadius: 15)
                            .stroke(isLowerCalorie ? Color.green : Color.orange, lineWidth: 2)
                    )
            )
        }
    }
}
