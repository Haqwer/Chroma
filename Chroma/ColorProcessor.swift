import UIKit
import CoreImage
import CoreImage.CIFilterBuiltins

/// Applique le profil à une image avec Core Image (API publiques uniquement).
/// Concerne l'aperçu de CHROMA, pas l'affichage système d'iOS.
enum ColorProcessor {
    private static let context = CIContext()

    static func render(_ profile: ColorProfile, _ source: UIImage) -> UIImage {
        guard var image = CIImage(image: source) else { return source }
        let extent = image.extent

        // Saturation, contraste, luminosité
        let controls = CIFilter.colorControls()
        controls.inputImage = image
        controls.saturation = Float(profile.saturation / 100)
        controls.contrast = Float(profile.contrast / 100)
        controls.brightness = Float(profile.brightness / 100)
        image = controls.outputImage ?? image

        // Gamma (1 / gamma : une valeur plus haute éclaircit, comme sur NVIDIA)
        let gamma = CIFilter.gammaAdjust()
        gamma.inputImage = image
        gamma.power = Float(1.0 / max(profile.gamma, 0.1))
        image = gamma.outputImage ?? image

        // Température : cible plus basse = plus chaud
        let temp = CIFilter.temperatureAndTint()
        temp.inputImage = image
        temp.neutral = CIVector(x: 6500, y: 0)
        temp.targetNeutral = CIVector(x: CGFloat(6500 - profile.temperature * 20), y: 0)
        image = temp.outputImage ?? image

        // Intensité des couleurs
        let vibrance = CIFilter.vibrance()
        vibrance.inputImage = image
        vibrance.amount = Float(profile.vibrance / 100)
        image = vibrance.outputImage ?? image

        guard let cg = context.createCGImage(image, from: extent) else { return source }
        return UIImage(cgImage: cg)
    }
}
