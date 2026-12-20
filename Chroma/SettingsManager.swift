import Foundation
import SwiftUI

/// Gère le profil et l'interrupteur ON/OFF, avec sauvegarde automatique.
final class SettingsManager: ObservableObject {
    private let profileKey = "chroma.profile"
    private let enabledKey = "chroma.enabled"
    private let defaults = UserDefaults.standard

    @Published var profile: ColorProfile {
        didSet { saveProfile() }
    }
    @Published var isEnabled: Bool {
        didSet { defaults.set(isEnabled, forKey: enabledKey) }
    }

    init() {
        if let data = defaults.data(forKey: profileKey),
           let decoded = try? JSONDecoder().decode(ColorProfile.self, from: data) {
            profile = decoded
        } else {
            profile = ColorProfile()
        }
        isEnabled = defaults.bool(forKey: enabledKey)
    }

    private func saveProfile() {
        do {
            let data = try JSONEncoder().encode(profile)
            defaults.set(data, forKey: profileKey)
        } catch {
            print("CHROMA : échec de la sauvegarde du profil : \(error)")
        }
    }

    /// À appeler uniquement après confirmation de l'utilisateur.
    func resetToDefaults() {
        profile = ColorProfile()
    }
}
