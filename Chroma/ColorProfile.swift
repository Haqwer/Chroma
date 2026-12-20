import Foundation

/// Modèle du profil de couleurs (sauvegardé en JSON dans UserDefaults).
struct ColorProfile: Codable, Equatable {
    var name: String = "Mon profil"
    var saturation: Double = 100   // 0...200 %
    var contrast: Double = 100     // 50...150 %
    var brightness: Double = 0     // -50...+50
    var gamma: Double = 1.0        // 0.5...2.0
    var temperature: Double = 0    // -100 (froid) ... +100 (chaud)
    var vibrance: Double = 0       // 0...100 (intensité des couleurs)
}
