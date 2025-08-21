# Guide d'Intégration des Vraies Images de Jeux

## 📁 **Structure des Dossiers**

```
assets/
├── images/
│   ├── games/          # Images SVG personnalisées (anciennes)
│   ├── avatars/        # Avatars SVG personnalisés
│   └── real_games/     # Vraies images de jeux (nouvelles)
```

## 🖼️ **Images Requises**

Pour que l'application fonctionne correctement, vous devez ajouter ces images dans `assets/images/real_games/` :

### **1. Blackjack**
- **Fichier** : `blackjack.jpg`
- **Description** : Image de table de blackjack avec cartes et jetons
- **Taille recommandée** : 400x300 pixels minimum
- **Format** : JPG ou PNG

### **2. Roulette**
- **Fichier** : `roulette.jpg`
- **Description** : Image de roue de roulette avec jetons
- **Taille recommandée** : 400x300 pixels minimum
- **Format** : JPG ou PNG

### **3. Baccarat**
- **Fichier** : `baccarat.jpg`
- **Description** : Image de table de baccarat avec cartes
- **Taille recommandée** : 400x300 pixels minimum
- **Format** : JPG ou PNG

### **4. Poker**
- **Fichier** : `poker.jpg`
- **Description** : Image de table de poker avec cartes et jetons
- **Taille recommandée** : 400x300 pixels minimum
- **Format** : JPG ou PNG

## 🔧 **Comment Ajouter les Images**

### **Étape 1 : Préparer les Images**
1. Téléchargez ou créez les images des jeux
2. Redimensionnez-les à une taille appropriée (400x300 pixels minimum)
3. Convertissez-les en format JPG ou PNG
4. Nommez-les exactement comme indiqué ci-dessus

### **Étape 2 : Placer les Images**
1. Créez le dossier `assets/images/real_games/` s'il n'existe pas
2. Copiez toutes les images dans ce dossier
3. Vérifiez que les noms de fichiers correspondent exactement

### **Étape 3 : Vérifier le pubspec.yaml**
Assurez-vous que cette ligne est présente :
```yaml
  assets:
    - assets/images/real_games/
```

### **Étape 4 : Redémarrer l'Application**
```bash
flutter clean
flutter pub get
flutter run
```

## 📱 **Fonctionnalités Activées**

Une fois les images ajoutées, vous aurez :

✅ **Images réalistes** des jeux dans le carousel principal  
✅ **Navigation fluide** vers les écrans de jeux  
✅ **Interface professionnelle** avec vraies photos  
✅ **Meilleure expérience utilisateur**  

## 🎯 **Exemples d'Images**

### **Blackjack**
- Table verte avec cartes et jetons
- Dés et cartes à jouer
- Ambiance casino professionnelle

### **Roulette**
- Roue de roulette européenne
- Jetons colorés sur la table
- Croupier ou table vide

### **Baccarat**
- Table de baccarat avec cartes
- Jetons de paris
- Interface casino élégante

### **Poker**
- Table de poker avec cartes
- Jetons empilés
- Ambiance de tournoi

## ⚠️ **Notes Importantes**

1. **Noms de fichiers** : Doivent correspondre exactement aux noms dans le code
2. **Formats supportés** : JPG, PNG (évitez les fichiers trop lourds)
3. **Tailles** : Minimum 400x300 pixels pour une bonne qualité
4. **Droits d'auteur** : Assurez-vous d'avoir les droits sur les images utilisées

## 🚀 **Prochaines Étapes**

Après avoir ajouté les images :
1. Testez l'application
2. Vérifiez que toutes les images s'affichent
3. Testez la navigation vers les jeux
4. Ajustez les tailles si nécessaire

## 📞 **Support**

Si vous rencontrez des problèmes :
1. Vérifiez les noms de fichiers
2. Vérifiez le pubspec.yaml
3. Exécutez `flutter clean` et `flutter pub get`
4. Redémarrez l'application
