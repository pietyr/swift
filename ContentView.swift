import SwiftUI

struct ContentView: View {
    @State private var financeData: [Data] = [
        Data(
            title: "Umowa",
            imageName: "chart.bar.fill",
            amount: 3000,
            color: .blue,
            isIncome: true
        ),
        Data(
            title: "Zakupy",
            imageName: "chart.bar.fill",
            amount: 1000,
            color: .red,
            isIncome: false
        ),
        Data(
            title: "Pensja",
            imageName: "chart.bar.fill",
            amount: 1000,
            color: .green,
            isIncome: true
        )
    ]

    func calculateProfit() -> Double {
        let income = financeData
            .filter { $0.isIncome }
            .map { $0.amount }
            .reduce(0, +)

        let expense = financeData
            .filter { !$0.isIncome }
            .map { $0.amount }
            .reduce(0, +)

        return income - expense
    }

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                List {
                    ForEach($financeData) { $item in
                        NavigationLink {
                            FinanceDetail(item: $item)
                        } label: {
                            RowView(item: item)
                        }
                    }
                }
                .listStyle(.plain)
                .navigationTitle("Finanse")

                HStack {
                    Spacer()
                    Text("Zysk: \(calculateProfit(), specifier: "%.2f") zł")
                        .font(.title3)
                        .bold()
                    Spacer()
                }
                .padding(.vertical, 20)
                .background(Color(.systemGray6))
            }
        }
    }
}