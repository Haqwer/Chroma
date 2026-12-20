import SwiftUI

struct ColorSettingsView: View {
    @EnvironmentObject var settings: SettingsManager
    @State private var confirmReset = false

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                ProcessedImageView(applyAlways: true)
                    .frame(height: 170)
                Text("Aperçu des réglages (dans CHROMA uniquement)")
                    .font(.caption)
                    .foregroundColor(Theme.secondaryText)

                SettingSlider(
                    title: "Saturation",
                    description: "Rend les couleurs plus ou moins vives.",
                    value: $settings.profile.saturation,
                    range: 0...200, step: 1,
                    format: { String(format: "%.0f %%", $0) })

                SettingSlider(
                    title: "Contraste",
                    description: "Écart entre les zones sombres et claires.",
                    value: $settings.profile.contrast,
                    range: 50...150, step: 1,
                    format: { String(format: "%.0f %%", $0) })

                SettingSlider(
                    title: "Luminosité",
                    description: "Éclaircit ou assombrit l'ensemble de l'image.",
                    value: $settings.profile.brightness,
                    range: -50...50, step: 1,
                    format: { String(format: "%+.0f", $0) })

                SettingSlider(
                    title: "Gamma",
                    description: "Ajuste les tons moyens. Plus haut = plus clair.",
                    value: $settings.profile.gamma,
                    range: 0.5...2.0, step: 0.05,
                    format: { String(format: "%.2f", $0) })

                SettingSlider(
                    title: "Température des couleurs",
                    description: "Du froid (bleuté) au chaud (orangé).",
                    value: $settings.profile.temperature,
                    range: -100...100, step: 1,
                    format: { String(format: "%+.0f", $0) })

                SettingSlider(
                    title: "Intensité des couleurs",
                    description: "Renforce surtout les couleurs peu saturées.",
                    value: $settings.profile.vibrance,
                    range: 0...100, step: 1,
                    format: { String(format: "%.0f", $0) })

                Button(role: .destructive) {
                    confirmReset = true
                } label: {
                    Text("Restaurer les valeurs par défaut")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Theme.card)
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                }
                .padding(.top, 6)
            }
            .padding()
        }
        .background(Theme.background.ignoresSafeArea())
        .navigationTitle("Réglages")
        .navigationBarTitleDisplayMode(.inline)
        .confirmationDialog("Restaurer toutes les valeurs par défaut ?",
                            isPresented: $confirmReset,
                            titleVisibility: .visible) {
            Button("Restaurer", role: .destructive) { settings.resetToDefaults() }
            Button("Annuler", role: .cancel) {}
        }
    }
}

struct SettingSlider: View {
    let title: String
    let description: String
    @Binding var value: Double
    let range: ClosedRange<Double>
    let step: Double
    let format: (Double) -> String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(title)
                    .font(.headline)
                    .foregroundColor(.white)
                Spacer()
                Text(format(value))
                    .font(.system(.body, design: .monospaced).weight(.semibold))
                    .foregroundColor(Theme.accent)
            }
            Text(description)
                .font(.footnote)
                .foregroundColor(Theme.secondaryText)
            Slider(value: $value, in: range, step: step)
                .tint(Theme.accent)
        }
        .chromaCard()
    }
}
