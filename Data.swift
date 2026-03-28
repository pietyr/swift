import SwiftUI

struct Data: Identifiable {
    let id = UUID()

    var title: String
    var imageName: String
    var amount: Double
    var color: Color
    var isIncome: Bool
}