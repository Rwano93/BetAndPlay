# 🎰 BET & PLAY - Casino 3D Flutter App

Une application de casino moderne et élégante développée avec Flutter, offrant une expérience de jeu immersive avec des graphiques 3D et une interface utilisateur intuitive.

## ✨ **Fonctionnalités Principales**

### 🎮 **Jeux Disponibles**
- **Blackjack** : Table 3D avec paris latéraux et croupier en direct
- **Roulette** : Roue européenne avec animations fluides
- **Baccarat** : Punto Banco avec règles automatiques
- **Poker** : Texas Hold'em multi-joueurs

### 🎯 **Système de Matchmaking**
- **En Ligne** : Parties contre de vrais joueurs
- **Hors Ligne** : Parties contre des IA intelligentes
- **Mode Pratique** : Apprentissage sans paris

### 👤 **Profils Personnalisés**
- 8 avatars uniques avec symboles de casino
- Système de niveaux et d'XP
- Badges et achievements
- Historique des parties

### 💰 **Gestion des Crédits**
- Système de crédits et gemmes
- Bonus quotidien (limité à 24h)
- Historique des transactions
- Statistiques de jeu

## 🚀 **Installation et Configuration**

### **Prérequis**
- Flutter SDK 3.6.0+
- Dart SDK 3.6.0+
- iOS 12.0+ / Android 6.0+
- Xcode 14+ (pour iOS)
- Android Studio (pour Android)

### **Installation**
```bash
# Cloner le projet
git clone [URL_DU_REPO]
cd BetAndPlay

# Installer les dépendances
flutter pub get

# Lancer l'application
flutter run
```

### **Configuration des Assets**
1. Créer le dossier `assets/images/real_games/`
2. Ajouter les images des jeux :
   - `blackjack.jpg`
   - `roulette.jpg`
   - `baccarat.jpg`
   - `poker.jpg`
3. Redémarrer l'application

## 📱 **Structure du Projet**

```
lib/
├── main.dart                 # Point d'entrée de l'application
├── theme.dart               # Configuration des thèmes
├── models/                  # Modèles de données
│   ├── user_model.dart     # Gestion des utilisateurs
│   ├── transaction_manager.dart # Gestion des transactions
│   └── blackjack_game.dart # Logique du jeu Blackjack
├── screens/                 # Écrans de l'application
│   ├── main_hub.dart       # Écran principal
│   ├── game_selection_screen.dart # Sélection des jeux
│   ├── blackjack_screen.dart # Écran de jeu Blackjack
│   ├── profile_screen.dart # Profil utilisateur
│   └── onboarding_screen.dart # Onboarding
├── services/                # Services
│   ├── storage_service.dart # Stockage local
│   ├── image_service.dart  # Gestion des images
│   └── matchmaking_service.dart # Matchmaking
└── widgets/                 # Widgets personnalisés
    ├── game_card.dart      # Cartes de jeux
    ├── animated_balance.dart # Affichage des soldes
    ├── betting_chips.dart  # Jetons de paris
    └── blackjack_table.dart # Table de Blackjack
```

## 🎨 **Personnalisation**

### **Thèmes**
- Mode sombre par défaut (thème casino)
- Gradients personnalisés pour chaque jeu
- Couleurs cohérentes avec l'identité visuelle

### **Images**
- Support des formats SVG et JPG/PNG
- Images vectorielles pour les avatars
- Photos réalistes pour les jeux

### **Animations**
- Transitions fluides entre écrans
- Animations des cartes et jetons
- Effets visuels pour l'immersion

## 🔧 **Développement**

### **Commandes Utiles**
```bash
# Nettoyer le projet
flutter clean

# Installer les dépendances
flutter pub get

# Analyser le code
flutter analyze

# Tests
flutter test

# Build pour production
flutter build apk --release
flutter build ios --release
```

### **Dépendances Principales**
- `provider` : Gestion d'état
- `shared_preferences` : Stockage local
- `flutter_staggered_animations` : Animations
- `flutter_svg` : Support SVG

## 📋 **Fonctionnalités à Venir**

- [ ] Plus de jeux de casino
- [ ] Mode multijoueur en temps réel
- [ ] Système de tournois
- [ ] Intégration blockchain
- [ ] Chat en jeu
- [ ] Streaming des parties

## 🤝 **Contribution**

1. Fork le projet
2. Créer une branche feature (`git checkout -b feature/AmazingFeature`)
3. Commit les changements (`git commit -m 'Add AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📄 **Licence**

Ce projet est sous licence MIT. Voir le fichier `LICENSE` pour plus de détails.

## 📞 **Support**

Pour toute question ou problème :
- Ouvrir une issue sur GitHub
- Contacter l'équipe de développement
- Consulter la documentation

## 🎉 **Remerciements**

- Flutter Team pour l'excellent framework
- Communauté Flutter pour le support
- Tous les contributeurs du projet

---

**BET & PLAY** - L'avenir du casino mobile est ici ! 🎰✨
# BetAndPlay
