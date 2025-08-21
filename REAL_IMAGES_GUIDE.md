# 🎮 Guide d'Intégration des Vraies Images de Jeux

## 📋 **Images Requises**

Pour que l'application affiche correctement les images des jeux, vous devez ajouter les fichiers suivants :

### **Dossier : `assets/images/real_games/`**

1. **`blackjack.jpg`** - Image du jeu Blackjack
2. **`roulette.jpg`** - Image du jeu Roulette  
3. **`baccarat.jpg`** - Image du jeu Baccarat
4. **`poker.jpg`** - Image du jeu Poker

## 🖼️ **Spécifications Techniques**

### **Format Recommandé**
- **Type** : JPG ou PNG
- **Dimensions** : 400x300 pixels (ratio 4:3)
- **Taille** : Maximum 500KB par image
- **Qualité** : Haute qualité pour une belle présentation

### **Style Visuel**
- **Thème** : Casino moderne et élégant
- **Couleurs** : Vibrantes et attrayantes
- **Composition** : Centrée sur l'élément principal du jeu
- **Lumière** : Éclairage dramatique de casino

## 🔄 **Activation des Vraies Images**

### **Étape 1 : Ajouter les Images**
Placez vos images dans le dossier `assets/images/real_games/`

### **Étape 2 : Modifier le Code**
Dans `lib/services/image_service.dart`, changez :

```dart
// AVANT (images SVG par défaut)
static const Map<String, String> gameImages = {
  'Blackjack': 'assets/images/games/blackjack.svg',
  'Roulette': 'assets/images/games/roulette.svg',
  'Baccarat': 'assets/images/games/baccarat.svg',
  'Poker': 'assets/images/games/poker.svg',
};

// APRÈS (vraies images)
static const Map<String, String> gameImages = {
  'Blackjack': 'assets/images/real_games/blackjack.jpg',
  'Roulette': 'assets/images/real_games/roulette.jpg',
  'Baccarat': 'assets/images/real_games/baccarat.jpg',
  'Poker': 'assets/images/real_games/poker.jpg',
};
```

### **Étape 3 : Mettre à Jour main_hub.dart**
Dans `lib/screens/main_hub.dart`, changez :

```dart
// AVANT
imageUrl: 'assets/images/games/blackjack.svg',

// APRÈS  
imageUrl: 'assets/images/real_games/blackjack.jpg',
```

## 📱 **Test et Vérification**

1. **Redémarrez l'application** : `flutter run`
2. **Vérifiez l'affichage** : Les cartes de jeux doivent montrer vos vraies images
3. **Testez la navigation** : Cliquez sur chaque jeu pour vérifier l'image

## 🎯 **Exemples d'Images Idéales**

### **Blackjack**
- Table de jeu 3D avec cartes
- Jetons de paris colorés
- Ambiance casino professionnelle

### **Roulette**
- Roue européenne élégante
- Table de paris avec mise en page claire
- Effet de lumière sur la roue

### **Baccarat**
- Cartes de jeu en 3D
- Table de paris avec zones Player/Banker
- Design moderne et sophistiqué

### **Poker**
- Table de poker avec 6 sièges
- Cartes et jetons visibles
- Ambiance de tournoi

## ⚠️ **Dépannage**

### **Image Ne S'affiche Pas**
- Vérifiez le chemin du fichier
- Assurez-vous que l'image est dans le bon dossier
- Redémarrez l'application

### **Image Déformée**
- Ajustez les dimensions à 400x300px
- Utilisez un ratio 4:3
- Évitez les images trop larges ou hautes

### **Performance Lente**
- Compressez les images si elles sont trop lourdes
- Utilisez le format JPG pour de meilleures performances
- Gardez la taille sous 500KB

## 🚀 **Prochaines Étapes**

Une fois les vraies images intégrées :
1. **Testez l'application** complètement
2. **Vérifiez la navigation** entre les jeux
3. **Optimisez les performances** si nécessaire
4. **Partagez avec votre équipe** ! 🎉

---

**Note** : Les images SVG actuelles servent de fallback et s'affichent correctement. Remplacez-les par vos vraies images pour une expérience optimale !
