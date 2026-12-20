import SwiftUI

struct ColorPreviewView: View {
    @EnvironmentObject var settings: SettingsManager
    @State private var showOriginal = false

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                ProcessedImageView(applyAlways: false, showOriginal: showOriginal)

                Picker("Affichage", selection: $showOriginal) {
                    Text("Modifié").tag(false)
                    Text("Original").tag(true)
                }
                .pickerStyle(.segmented)

                if !settings.isEnabled {
                    Text("Le profil est désactivé : l'aperçu affiche l'image d'origine. Activez-le sur l'écran principal.")
                        .font(.footnote)
                        .foregroundColor(Theme.secondaryText)
                }

                Text("Il s'agit d'un aperçu dans CHROMA. Il ne modifie pas l'affichage du système.")
                    .font(.footnote)
                    .foregroundColor(Theme.secondaryText)
            }
            .padding()
        }
        .background(Theme.background.ignoresSafeArea())
        .navigationTitle("Aperçu")
        .navigationBarTitleDisplayMode(.inline)
    }
}

/// Affiche l'image de démonstration avec le profil appliqué.
struct ProcessedImageView: View {
    @EnvironmentObject var settings: SettingsManager
    let applyAlways: Bool
    var showOriginal: Bool = false
    @State private var processed: UIImage?

    var body: some View {
        let apply = !showOriginal && (applyAlways || settings.isEnabled)
        Image(uiImage: apply ? (processed ?? DemoImage.shared) : DemoImage.shared)
            .resizable()
            .scaledToFit()
            .frame(maxWidth: .infinity)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            .onAppear { refresh() }
            .onChange(of: settings.profile) { _ in refresh() }
    }

    private func refresh() {
        processed = ColorProcessor.render(settings.profile, DemoImage.shared)
    }
}
