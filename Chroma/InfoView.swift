import SwiftUI

struct InfoView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                block("Ce que fait CHROMA",
                      "CHROMA règle vos couleurs et les applique à l'aperçu intégré. Vos réglages sont sauvegardés automatiquement.")
                block("Ce que CHROMA ne peut pas faire",
                      "iOS ne permet pas à une application de modifier la saturation, le contraste ou le gamma de tout l'écran ou des autres applications. Aucune méthode conforme à Apple n'existe pour cela.")
                block("Réglages système disponibles",
                      "Vous pouvez ajuster l'affichage vous-même dans Réglages > Accessibilité > Affichage et taille du texte : Filtres de couleur, Réduire le point blanc, Teinte. D'autres options se trouvent dans Réglages > Affichage et luminosité (True Tone, Night Shift).")
            }
            .padding()
        }
        .background(Theme.background.ignoresSafeArea())
        .navigationTitle("Limites d'iOS")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func block(_ title: String, _ text: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title).font(.headline).foregroundColor(.white)
            Text(text).font(.subheadline).foregroundColor(Theme.secondaryText)
        }
        .chromaCard()
    }
}
