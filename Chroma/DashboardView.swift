import SwiftUI

struct DashboardView: View {
    @EnvironmentObject var settings: SettingsManager

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // État du profil
                VStack(alignment: .leading, spacing: 8) {
                    Text("PROFIL ACTIF")
                        .font(.caption.weight(.semibold))
                        .foregroundColor(Theme.secondaryText)
                    Text(settings.profile.name)
                        .font(.title2.bold())
                        .foregroundColor(.white)
                    HStack(spacing: 8) {
                        Circle()
                            .fill(settings.isEnabled ? Theme.accent : Color.gray)
                            .frame(width: 10, height: 10)
                        Text(settings.isEnabled ? "ACTIVÉ" : "DÉSACTIVÉ")
                            .font(.subheadline.weight(.semibold))
                            .foregroundColor(settings.isEnabled ? Theme.accent : Theme.secondaryText)
                    }
                }
                .chromaCard()

                // Interrupteur principal
                Button {
                    withAnimation(.easeInOut(duration: 0.25)) { settings.isEnabled.toggle() }
                } label: {
                    ZStack {
                        Circle()
                            .fill(settings.isEnabled ? Theme.accent.opacity(0.18) : Theme.card)
                        Circle()
                            .stroke(settings.isEnabled ? Theme.accent : Color.gray.opacity(0.5), lineWidth: 3)
                        Image(systemName: "power")
                            .font(.system(size: 54, weight: .semibold))
                            .foregroundColor(settings.isEnabled ? Theme.accent : Theme.secondaryText)
                    }
                    .frame(width: 150, height: 150)
                    .shadow(color: settings.isEnabled ? Theme.accent.opacity(0.45) : .clear, radius: 16)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(settings.isEnabled ? "Désactiver le profil" : "Activer le profil")
                .padding(.vertical, 8)

                Text("Le profil s'applique à l'aperçu de CHROMA. iOS ne permet pas à une application de modifier les couleurs de tout l'écran.")
                    .font(.footnote)
                    .foregroundColor(Theme.secondaryText)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                // Navigation
                NavigationLink { ColorSettingsView() } label: {
                    MenuRow(icon: "slider.horizontal.3", title: "Réglages des couleurs")
                }
                NavigationLink { ColorPreviewView() } label: {
                    MenuRow(icon: "photo", title: "Aperçu des couleurs")
                }
                NavigationLink { InfoView() } label: {
                    MenuRow(icon: "info.circle", title: "Limites d'iOS et réglages système")
                }
            }
            .padding()
        }
        .background(Theme.background.ignoresSafeArea())
        .navigationTitle("CHROMA")
    }
}

struct MenuRow: View {
    let icon: String
    let title: String

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .foregroundColor(Theme.accent)
                .frame(width: 28)
            Text(title)
                .foregroundColor(.white)
            Spacer()
            Image(systemName: "chevron.right")
                .font(.footnote.weight(.semibold))
                .foregroundColor(Theme.secondaryText)
        }
        .chromaCard()
    }
}
