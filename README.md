```
██╗    ██╗███████╗██╗      ██████╗ ██████╗ ███╗   ███╗███████╗
██║    ██║██╔════╝██║     ██╔════╝██╔═══██╗████╗ ████║██╔════╝
██║ █╗ ██║█████╗  ██║     ██║     ██║   ██║██╔████╔██║█████╗  
██║███╗██║██╔══╝  ██║     ██║     ██║   ██║██║╚██╔╝██║██╔══╝  
╚███╔███╔╝███████╗███████╗╚██████╗╚██████╔╝██║ ╚═╝ ██║███████╗
 ╚══╝╚══╝ ╚══════╝╚══════╝ ╚═════╝ ╚═════╝ ╚═╝     ╚═╝╚══════╝
# Pet Sitter App

Application Flutter pour réserver des pet sitters.

---

## 🔐 Identifiants de connexion

**Email :** `user@example.com`  
**Mot de passe :** `password123`

---

## 📋 Ce qui a été fait

### Architecture
J'ai organisé le projet de manière modulaire avec une séparation claire : models, services, providers, screens, widgets. Le code est structuré pour être facilement maintenable et évolutif.

### Thème global
Thème Material 3 configuré avec une palette bleue personnalisée. Tous les composants utilisent automatiquement les couleurs et styles définis globalement.

### State Management
Riverpod pour gérer l'état de l'application. J'ai créé des providers pour l'authentification, les pet sitters, l'utilisateur, la langue et la navigation.

### Configuration API
Service API centralisé avec le package `http`. L'app récupère les pet sitters depuis une API Apiary mock, avec fallback automatique sur des données mock si l'API échoue.

### Internationalisation
Support FR/EN avec Flutter l10n. Détection automatique de la langue du device, changement manuel possible depuis le profil, préférence sauvegardée.

### Cache sécurisé
Utilisation de `flutter_secure_storage` pour stocker les tokens d'authentification de manière chiffrée. Les tokens sont persistants et restaurés automatiquement au redémarrage.

### Login/Home
Flow d'authentification complet : onboarding → bottom sheet de login → vérification → sauvegarde du token → redirection vers Home. L'écran Home affiche la liste des pet sitters en grille avec pull-to-refresh.

### Gestion des tokens
Les tokens sont stockés de manière sécurisée (chiffrés), vérifiés au démarrage pour restaurer la session, et supprimés complètement lors de la déconnexion.

---

## 🚀 Installation

```bash
flutter pub get
flutter gen-l10n
flutter run
```

---

## 🛠️ Technologies

- **State Management** : Riverpod
- **Navigation** : GoRouter
- **Stockage** : flutter_secure_storage
- **I18N** : Flutter l10n (FR/EN)
- **Thème** : Material 3

---

## 📁 Structure

```
lib/
├── models/      # Modèles de données
├── services/    # API et cache
├── providers/   # Gestion d'état
├── screens/     # Écrans
├── widgets/     # Composants
└── theme/       # Thème
```

---

## ✨ Fonctionnalités

- Authentification avec tokens sécurisés
- Liste des pet sitters
- Réservation
- Profil utilisateur
- Multilingue (FR/EN)
