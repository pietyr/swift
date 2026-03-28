import SwiftUI

struct RowView: View {
    var item: Data

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                    .foregroundColor(item.color)
                    .font(.headline)

                Text("Kwota: \(item.amount, specifier: "%.2f") zł")
                    .font(.subheadline)
            }

            Spacer()

            VStack(spacing: 8) {
                Image(systemName: item.imageName)
                    .foregroundColor(item.color)

                Image(systemName: item.isIncome
                      ? "plus.arrow.trianglehead.clockwise"
                      : "minus.arrow.trianglehead.clockwise")
                    .foregroundColor(.black)
            }
            .font(.title3)
        }
        .padding(.vertical, 6)
    }
}