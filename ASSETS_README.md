# Assets d'Images - BET & PLAY Casino

## Vue d'ensemble

Ce projet utilise maintenant des images SVG locales au lieu d'URLs externes pour une meilleure performance et fiabilité.

## Structure des Assets

```
assets/
├── images/
│   ├── games/          # Images des jeux de casino
│   │   ├── blackjack.svg
│   │   ├── roulette.svg
│   │   ├── baccarat.svg
│   │   └── poker.svg
│   └── avatars/        # Avatars personnalisés
│       ├── avatar_1.svg
│       ├── avatar_2.svg
│       ├── avatar_3.svg
│       ├── avatar_4.svg
│       ├── avatar_5.svg
│       ├── avatar_6.svg
│       ├── avatar_7.svg
│       └── avatar_8.svg
```

## Images des Jeux

### Blackjack
- **Fichier**: `assets/images/games/blackjack.svg`
- **Design**: Cartes, jetons et gradient rose
- **Utilisation**: Écran principal et sélection des jeux

### Roulette
- **Fichier**: `assets/images/games/roulette.svg`
- **Design**: Roue de roulette avec jetons colorés
- **Utilisation**: Écran principal et sélection des jeux

### Baccarat
- **Fichier**: `assets/images/games/baccarat.svg`
- **Design**: Cartes joueur/banquier avec scores
- **Utilisation**: Écran principal et sélection des jeux

### Poker
- **Fichier**: `assets/images/games/poker.svg`
- **Design**: Cartes hole et community avec main
- **Utilisation**: Écran principal et sélection des jeux

## Avatars

### Caractéristiques
- **Format**: SVG vectoriel (redimensionnable sans perte de qualité)
- **Taille**: 80x80 pixels (optimisé pour l'affichage mobile)
- **Design**: Personnages avec symboles de casino uniques
- **Couleurs**: Gradients modernes et palette casino

### Avatars Disponibles
1. **Avatar 1** (♠): Design classique avec gradient rose/bleu
2. **Avatar 2** (♥): Style élégant avec gradient doré/rose
3. **Avatar 3** (♦): Design robotique avec gradient bleu/rose
4. **Avatar 4** (♣): Style féminin avec gradient rose/doré
5. **Avatar 5** (★): Design sportif avec gradient vert/rose
6. **Avatar 6** (☠): Style mystérieux avec gradient violet/doré
7. **Avatar 7** (⚡): Design oriental avec gradient rouge/bleu
8. **Avatar 8** (🔮): Style futuriste avec gradient cyan/doré

## Utilisation dans le Code

### Service d'Images
```dart
import 'package:vegasverse/services/image_service.dart';

// Obtenir l'image d'un jeu
String gameImage = ImageService.getGameImage('Blackjack');

// Obtenir l'image d'un avatar
String avatarImage = ImageService.getAvatarImage(0);

// Widgets prêts à l'emploi
Widget gameWidget = ImageService.buildGameImage('Roulette');
Widget avatarWidget = ImageService.buildAvatarImage(1);
```

### Affichage des Images
```dart
import 'package:flutter_svg/flutter_svg.dart';

// Image de jeu
SvgPicture.asset(
  'assets/images/games/blackjack.svg',
  fit: BoxFit.cover,
)

// Avatar
SvgPicture.asset(
  'assets/images/avatars/avatar_1.svg',
  width: 80,
  height: 80,
)
```

## Avantages des Images SVG

1. **Qualité**: Vectorielles, redimensionnables sans perte
2. **Performance**: Plus légères que les images bitmap
3. **Fiabilité**: Pas de dépendance aux URLs externes
4. **Personnalisation**: Faciles à modifier et adapter
5. **Accessibilité**: Support des thèmes sombres/clairs

## Maintenance

### Ajouter un Nouveau Jeu
1. Créer le fichier SVG dans `assets/images/games/`
2. Ajouter l'entrée dans `ImageService.gameImages`
3. Mettre à jour la liste des jeux dans `MainHub`

### Ajouter un Nouvel Avatar
1. Créer le fichier SVG dans `assets/images/avatars/`
2. Ajouter l'entrée dans `ImageService.avatarImages`
3. Mettre à jour le nombre d'avatars disponibles

### Modifier un Design
- Éditer directement les fichiers SVG
- Utiliser un éditeur SVG comme Inkscape ou Figma
- Maintenir les dimensions et proportions

## Dépannage

### Images qui ne s'affichent pas
1. Vérifier que `flutter_svg` est dans les dépendances
2. S'assurer que les assets sont déclarés dans `pubspec.yaml`
3. Exécuter `flutter clean` et `flutter pub get`
4. Vérifier les chemins des fichiers

### Problèmes de performance
- Les SVG sont optimisés pour le mobile
- Utiliser `fit: BoxFit.contain` pour éviter les déformations
- Éviter les SVG trop complexes (>1000 éléments)

## Licence

Toutes les images SVG sont créées spécifiquement pour ce projet et sont libres de droits.
