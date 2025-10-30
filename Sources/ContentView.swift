import SwiftUI

struct ContentView: View {
    @StateObject private var pointsManager = PointsManager()
    @State private var showComparison = false

    var body: some View {
        NavigationStack {
            ZStack {
                // 背景グラデーション
                LinearGradient(
                    gradient: Gradient(colors: [Color.pink.opacity(0.3), Color.purple.opacity(0.3)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 30) {
                    Spacer()

                    // タイトル
                    Text("えらい！カロリー選択")
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.pink, .purple],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .shadow(color: .white.opacity(0.5), radius: 10)

                    // えらいポイント表示
                    VStack(spacing: 15) {
                        Text("累計えらいポイント")
                            .font(.system(size: 20, weight: .semibold, design: .rounded))
                            .foregroundColor(.purple)

                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [Color.pink.opacity(0.7), Color.purple.opacity(0.7)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 200, height: 200)
                                .shadow(color: .purple.opacity(0.3), radius: 10, x: 0, y: 5)

                            VStack(spacing: 5) {
                                Text("\(pointsManager.totalPoints)")
                                    .font(.system(size: 60, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)

                                Text("kcal")
                                    .font(.system(size: 24, weight: .medium, design: .rounded))
                                    .foregroundColor(.white.opacity(0.9))
                            }
                        }

                        Text("今日の選択回数: \(pointsManager.todaySelections)回")
                            .font(.system(size: 16, weight: .medium, design: .rounded))
                            .foregroundColor(.purple.opacity(0.8))
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 25)
                            .fill(Color.white.opacity(0.8))
                            .shadow(color: .purple.opacity(0.2), radius: 10, x: 0, y: 5)
                    )
                    .padding(.horizontal, 20)

                    Spacer()

                    // 今日の選択ボタン
                    Button(action: {
                        showComparison = true
                    }) {
                        HStack(spacing: 15) {
                            Image(systemName: "fork.knife.circle.fill")
                                .font(.system(size: 28))

                            Text("今日の選択をする")
                                .font(.system(size: 24, weight: .bold, design: .rounded))
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 20)
                        .background(
                            LinearGradient(
                                colors: [.pink, .purple],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(20)
                        .shadow(color: .purple.opacity(0.4), radius: 10, x: 0, y: 5)
                    }
                    .padding(.horizontal, 30)

                    Spacer()
                }
            }
            .navigationDestination(isPresented: $showComparison) {
                ComparisonView(pointsManager: pointsManager)
            }
        }
    }
}
