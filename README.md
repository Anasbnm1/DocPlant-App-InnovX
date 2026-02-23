# 🌿 PlantVision

> Votre assistant intelligent pour la santé de vos plantes.

Un projet Flutter complet qui utilise l'intelligence artificielle pour diagnostiquer les maladies des plantes à partir d'une simple photo.

---

## ✨ Fonctionnalités

*   **📱 Interface Moderne** : Une interface utilisateur propre et intuitive conçue avec Flutter.
*   **🔐 Authentification** : Système d'inscription et de connexion sécurisé.
*   **🤖 Diagnostic par IA** : Prenez ou importez une photo d'une feuille pour obtenir un diagnostic instantané grâce à un modèle PyTorch.
*   **🚀 Backend Robuste** : Une architecture backend double :
    *   **Node.js/Express** pour la gestion des utilisateurs.
    *   **Python/FastAPI** pour servir le modèle d'intelligence artificielle.

## 🛠️ Tech Stack

*   **Frontend** : Flutter
*   **Backend (Serveur Principal)** : Node.js, Express.js
*   **Backend (Microservice IA)** : Python, FastAPI, Uvicorn
*   **Modèle IA** : PyTorch (MobileNetV2)
*   **Base de Données** : MongoDB
*   **Gestionnaire de Processus** : PM2 (recommandé)

---

## 🚀 Installation et Lancement

Suivez ces étapes pour lancer le projet complet en environnement de développement.

### Prérequis

*   [Flutter SDK](https://docs.flutter.dev/get-started/install)
*   [Node.js](https://nodejs.org/) (qui inclut npm)
*   [Python](https://www.python.org/downloads/) (version 3.8 ou supérieure)
*   [MongoDB](https://www.mongodb.com/try/download/community)
*   [PM2](https://pm2.keymetrics.io/docs/usage/quick-start/) (recommandé) : `npm install pm2 -g`

### 1. Configuration du Backend

Le backend est divisé en deux services qui doivent être lancés séparément.

#### A. Serveur d'Authentification (Node.js)

Ce service gère les utilisateurs et tourne sur le port `5000`.

```bash
# 1. Allez dans le dossier backend
cd backend

# 2. Installez les dépendances
npm install

# 3. Lancez le serveur avec PM2 (recommandé pour le laisser tourner en fond)
pm2 start server.js --name auth-server
```

#### B. Serveur d'Analyse AI (Python)

Ce service sert le modèle de deep learning sur le port `8000`.

```bash
# 1. Depuis le dossier backend, activez l'environnement virtuel
# Sous Windows
.\venv\Scripts\activate
# Sous macOS/Linux
# source venv/bin/activate

# 2. Installez les dépendances Python
pip install -r requirements.txt

# 3. Lancez le serveur AI
# L'option --host 0.0.0.0 est cruciale pour que l'émulateur y accède
uvicorn api:app --host 0.0.0.0 --port 8000
```
> **Astuce** : Vous pouvez aussi lancer ce serveur avec PM2 pour ne pas bloquer votre terminal :
> `pm2 start "uvicorn api:app --host 0.0.0.0 --port 8000" --name ai-server`

### 2. Configuration du Frontend (Flutter)

1.  **Ouvrez le projet Flutter** (`plantvision`) dans votre éditeur (Android Studio / VS Code).

2.  **Installez les dépendances Flutter** :
    ```bash
    flutter pub get
    ```
3.  **Configurez les adresses IP** :
    *   Dans `lib/login_page.dart` et `lib/register_page.dart`, vérifiez que l'URL pointe vers `http://10.0.2.2:5000`.
    *   Dans `lib/screens/diagnosis_page.dart`, vérifiez que l'URL pointe vers `http://10.0.2.2:8000`.

    > **Note** : `10.0.2.2` est l'adresse pour l'émulateur Android. Si vous utilisez un appareil physique, remplacez-la par l'adresse IP locale de votre ordinateur.

### 3. Lancer l'Application

1.  Assurez-vous que votre base de données **MongoDB** est démarrée.
2.  Vérifiez que vos **deux serveurs backend** (`auth-server` et `ai-server`) sont en cours d'exécution (`pm2 list`).
3.  Sélectionnez un émulateur ou un appareil physique.
4.  Lancez l'application Flutter depuis votre éditeur ou via le terminal :
    ```bash
    flutter run
    ```
---
