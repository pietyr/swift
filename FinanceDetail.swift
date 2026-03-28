import SwiftUI

struct FinanceDetail: View {
    @Binding var item: Data

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("Edytuj wpis")
                .font(.largeTitle)
                .padding(.top)

            Toggle("Czy przychód?", isOn: $item.isIncome)

            HStack {
                Text("Tytuł:")
                TextField("Wpisz tytuł", text: $item.title)
                    .textFieldStyle(.roundedBorder)
                    .onChange(of: item.title) { newValue in
                        if newValue.isEmpty {
                            item.title = "Brak kwoty"
                        }
                    }
            }

            ColorPicker("Wybierz kolor", selection: $item.color)

            VStack(alignment: .leading, spacing: 12) {
                Text("Ustal kwotę:")

                Slider(
                    value: $item.amount,
                    in: -3000...3000,
                    step: 100
                )

                Text("\(item.amount, specifier: "%.2f")")
                    .font(.title3)
            }

            Spacer()
        }
        .padding()
        .navigationBarTitleDisplayMode(.inline)
    }
}