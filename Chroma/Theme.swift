import SwiftUI

enum Theme {
    static let background = Color(red: 0.05, green: 0.05, blue: 0.06)
    static let card = Color(red: 0.11, green: 0.11, blue: 0.12)
    static let accent = Color(red: 0.25, green: 0.95, blue: 0.45)
    static let secondaryText = Color(white: 0.62)
}

struct CardModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.card)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

extension View {
    func chromaCard() -> some View { modifier(CardModifier()) }
}
