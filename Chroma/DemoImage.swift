import UIKit

/// Image de démonstration générée dans l'app : couleurs vives, dégradés, zones sombres et claires.
enum DemoImage {
    static let shared: UIImage = make()

    static func make() -> UIImage {
        let size = CGSize(width: 800, height: 520)
        let renderer = UIGraphicsImageRenderer(size: size)
        return renderer.image { ctx in
            let cg = ctx.cgContext
            let space = CGColorSpaceCreateDeviceRGB()

            UIColor(white: 0.08, alpha: 1).setFill()
            cg.fill(CGRect(origin: .zero, size: size))

            // Arc-en-ciel
            let hues: [CGColor] = stride(from: 0.0, through: 1.0, by: 1.0 / 12.0).map {
                UIColor(hue: CGFloat($0), saturation: 1, brightness: 1, alpha: 1).cgColor
            }
            if let g = CGGradient(colorsSpace: space, colors: hues as CFArray, locations: nil) {
                cg.saveGState()
                cg.clip(to: CGRect(x: 0, y: 0, width: 800, height: 120))
                cg.drawLinearGradient(g, start: .zero, end: CGPoint(x: 800, y: 0), options: [])
                cg.restoreGState()
            }

            // Échelle de gris (16 paliers)
            for i in 0..<16 {
                UIColor(white: CGFloat(i) / 15.0, alpha: 1).setFill()
                cg.fill(CGRect(x: CGFloat(i) * 50, y: 120, width: 50, height: 70))
            }

            // Pastilles de couleurs
            let swatches: [UIColor] = [.red, .orange, .yellow, .green, .cyan, .blue, .purple, .magenta]
            for (i, color) in swatches.enumerated() {
                color.setFill()
                cg.fill(CGRect(x: CGFloat(i) * 100 + 8, y: 200, width: 84, height: 84))
            }

            // Tons chair et pastels
            let soft: [UIColor] = [
                UIColor(red: 0.96, green: 0.80, blue: 0.69, alpha: 1),
                UIColor(red: 0.78, green: 0.58, blue: 0.45, alpha: 1),
                UIColor(red: 0.55, green: 0.38, blue: 0.30, alpha: 1),
                UIColor(red: 0.70, green: 0.85, blue: 0.95, alpha: 1),
                UIColor(red: 0.75, green: 0.90, blue: 0.70, alpha: 1),
                UIColor(red: 0.95, green: 0.75, blue: 0.85, alpha: 1)
            ]
            for (i, color) in soft.enumerated() {
                color.setFill()
                cg.fill(CGRect(x: CGFloat(i) * 133, y: 292, width: 133, height: 50))
            }

            // Dégradé de coucher de soleil
            let sunset = [
                UIColor(red: 1.0, green: 0.85, blue: 0.3, alpha: 1).cgColor,
                UIColor(red: 1.0, green: 0.4, blue: 0.2, alpha: 1).cgColor,
                UIColor(red: 0.5, green: 0.1, blue: 0.5, alpha: 1).cgColor,
                UIColor(red: 0.02, green: 0.02, blue: 0.15, alpha: 1).cgColor
            ]
            if let g = CGGradient(colorsSpace: space, colors: sunset as CFArray, locations: nil) {
                cg.saveGState()
                cg.clip(to: CGRect(x: 0, y: 350, width: 800, height: 170))
                cg.drawLinearGradient(g, start: CGPoint(x: 0, y: 350), end: CGPoint(x: 0, y: 520), options: [])
                cg.restoreGState()
            }
        }
    }
}
