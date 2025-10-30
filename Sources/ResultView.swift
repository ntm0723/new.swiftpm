import SwiftUI

struct ResultView: View {
    let selectedFood: FoodItem
    let otherFood: FoodItem
    @ObservedObject var pointsManager: PointsManager

    @Environment(\.dismiss) private var dismiss
    @State private var showConfetti = false
    @State private var scale: CGFloat = 0.5

    var calorieDifference: Int {
        return otherFood.calories - selectedFood.calories
    }

    var isGoodChoice: Bool {
        return calorieDifference > 0
    }

    var body: some View {
        ZStack {
            // 背景グラデーション
            LinearGradient(
                gradient: Gradient(colors: isGoodChoice ?
                    [Color.green.opacity(0.3), Color.blue.opacity(0.3)] :
                    [Color.orange.opacity(0.3), Color.yellow.opacity(0.3)]
                ),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 30) {
                Spacer()

                // メインメッセージ
                if isGoodChoice {
                    Text("えらい！")
                        .font(.system(size: 72, weight: .black, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.green, .blue],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .scaleEffect(scale)
                        .shadow(color: .green.opacity(0.5), radius: 20)
                } else {
                    Text("いい選択！")
                        .font(.system(size: 60, weight: .black, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.orange, .yellow],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .scaleEffect(scale)
                }

                // 選択した食べ物
                VStack(spacing: 15) {
                    Text("あなたの選択")
                        .font(.system(size: 20, weight: .semibold, design: .rounded))
                        .foregroundColor(.secondary)

                    Text(selectedFood.name)
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundColor(.primary)

                    HStack(spacing: 20) {
                        Label("\(selectedFood.calories) kcal", systemImage: "flame.fill")
                            .font(.system(size: 22, weight: .bold, design: .rounded))
                            .foregroundColor(isGoodChoice ? .green : .orange)

                        Label("\(String(format: "%.1f", selectedFood.protein))g", systemImage: "bolt.fill")
                            .font(.system(size: 18, weight: .medium, design: .rounded))
                            .foregroundColor(.blue)
                    }
                }
                .padding(25)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.white)
                        .shadow(color: .gray.opacity(0.3), radius: 10, x: 0, y: 5)
                )
                .padding(.horizontal, 30)

                // カロリー削減表示
                if isGoodChoice {
                    VStack(spacing: 10) {
                        Text("カロリー削減")
                            .font(.system(size: 18, weight: .semibold, design: .rounded))
                            .foregroundColor(.green)

                        HStack(spacing: 10) {
                            Image(systemName: "arrow.down.circle.fill")
                                .font(.system(size: 32))
                                .foregroundColor(.green)

                            Text("-\(calorieDifference) kcal")
                                .font(.system(size: 42, weight: .black, design: .rounded))
                                .foregroundColor(.green)
                        }

                        Text("\(otherFood.name)より\(calorieDifference)kcal少ない！")
                            .font(.system(size: 16, weight: .medium, design: .rounded))
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(20)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.green.opacity(0.1))
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.green, lineWidth: 2)
                            )
                    )
                    .padding(.horizontal, 30)
                } else {
                    VStack(spacing: 10) {
                        if calorieDifference == 0 {
                            Text("同じカロリーです")
                                .font(.system(size: 24, weight: .bold, design: .rounded))
                                .foregroundColor(.orange)
                        } else {
                            Text("高カロリー選択")
                                .font(.system(size: 18, weight: .semibold, design: .rounded))
                                .foregroundColor(.orange)

                            Text("+\(-calorieDifference) kcal")
                                .font(.system(size: 36, weight: .black, design: .rounded))
                                .foregroundColor(.orange)

                            Text("次回は低カロリーを選んでみよう！")
                                .font(.system(size: 16, weight: .medium, design: .rounded))
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(20)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.orange.opacity(0.1))
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.orange, lineWidth: 2)
                            )
                    )
                    .padding(.horizontal, 30)
                }

                // 累積ポイント表示
                VStack(spacing: 8) {
                    Text("累計えらいポイント")
                        .font(.system(size: 16, weight: .semibold, design: .rounded))
                        .foregroundColor(.purple)

                    Text("\(pointsManager.totalPoints) kcal")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.purple, .pink],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                }
                .padding(20)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.white.opacity(0.8))
                        .shadow(color: .purple.opacity(0.2), radius: 8, x: 0, y: 4)
                )
                .padding(.horizontal, 30)

                Spacer()

                // ホームに戻るボタン
                Button(action: {
                    dismiss()
                    dismiss()
                }) {
                    HStack(spacing: 10) {
                        Image(systemName: "house.fill")
                            .font(.system(size: 22))
                        Text("ホームに戻る")
                            .font(.system(size: 22, weight: .bold, design: .rounded))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(
                        LinearGradient(
                            colors: [.purple, .pink],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(15)
                }
                .padding(.horizontal, 30)

                Spacer()
            }
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            // ポイント加算（低カロリーを選んだ場合のみ）
            if isGoodChoice {
                pointsManager.addPoints(calorieDifference)
            } else {
                // 高カロリーでも選択回数はカウント
                pointsManager.todaySelections += 1
            }

            // アニメーション
            withAnimation(.spring(response: 0.6, dampingFraction: 0.6)) {
                scale = 1.0
            }
        }
    }
}
