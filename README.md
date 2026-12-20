# CHROMA (iOS, SwiftUI)

Application de réglage des couleurs (saturation, contraste, luminosité, gamma, température, intensité) avec aperçu en direct et sauvegarde automatique.

**Limite iOS :** une application ne peut pas modifier les couleurs de tout l'écran. CHROMA agit sur son aperçu intégré. L'app l'indique clairement.

## Statut
Le code n'a PAS été compilé (pas de Mac/Xcode disponible lors de la création). Des erreurs de compilation sont possibles : voir ci-dessous pour les corriger.

## Compiler sans Mac (GitHub Actions)
1. Crée un dépôt GitHub (public, pour les minutes gratuites) et envoie-y ce dossier (`git init`, `git add .`, `git commit`, `git push`).
2. Onglet **Actions** du dépôt : le workflow « Build IPA » se lance (ou lance-le avec « Run workflow »).
3. En cas d'échec, ouvre le job, copie l'erreur de compilation et envoie-la pour correction.
4. En cas de succès, télécharge l'artefact **Chroma-ipa** (fichier `Chroma.ipa`).

## Installer sur l'iPhone
Avec Sideloadly ou AltStore (Windows) et ton identifiant Apple : l'app signée avec un compte gratuit expire après 7 jours.

## Avec un Mac
Installe XcodeGen (`brew install xcodegen`), lance `xcodegen generate`, ouvre `Chroma.xcodeproj` dans Xcode et lance sur ton iPhone.
