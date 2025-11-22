# 📱 Equitâche — Application Flutter

Equitâche est une application mobile (iOS / Android) développée en **Flutter**, conçue pour organiser et répartir les tâches ménagères au sein d’un foyer de manière **équitable, intelligente et personnalisée**.

---

## 🎯 Objectif de l’application

L’application vise à :
- réduire la charge mentale,
- éviter les conflits liés à la répartition des tâches,
- simplifier l’organisation quotidienne d’un foyer,
- proposer un système de points ludique pour motiver chaque membre.

---

## 👨‍👩‍👧‍👦 Public cible

L’application s’adresse à :
- couples  
- familles  
- colocations  
- personnes désorganisées ou vivant seules  
- personnes avec TDAH  

Tous partagent le même besoin : **une meilleure gestion domestique**.

---

## 🧩 Fonctionnalités principales

### 1. **Création du foyer**
- Ajouter des membres
- Choisir un avatar pour chaque personne
- Définir disponibilités, horaires et préférences
- Indiquer tâches préférées / détestées
- Choisir un mode de répartition (équitable, personnalisé…)

### 2. **Gestion des tâches**
- Base de tâches prédéfinies (aspirateur, vaisselle, poussière…)
- Ajout de tâches personnalisées
- Définir fréquence, difficulté et durée estimée
- Historique des tâches effectuées

### 3. **Planning intelligent**
L’application génère un planning automatique en tenant compte des :
- disponibilités
- préférences
- aversions
- fréquences des tâches
- équilibre entre membres du foyer

Affichage possible :
- par jour
- par semaine
- par membre

### 4. **Messagerie interne**
- Discussions entre les membres du foyer
- Envoi de messages simples pour coordination

### 5. **Classement et gamification**
- Système de points basé sur les tâches effectuées
- Classement hebdomadaire
- Objectif : rendre l’application motivante et ludique

---

## 🏗 Architecture Flutter prévue

```
lib/
 ├─ main.dart
 ├─ screens/
 │   ├─ accueil/
 │   ├─ planning/
 │   ├─ tasks/
 │   ├─ foyer/
 │   ├─ messages/
 │   ├─ classement/
 │   └─ settings/
 ├─ components/
 ├─ models/
 ├─ services/
 └─ utils/
```

---

## 🚀 Installation & lancement

### 1. Cloner le projet
```
git clone https://github.com/<ton-compte>/equitache.git
cd equitache
```

### 2. Installer les dépendances
```
flutter pub get
```

### 3. Lancer l’application (Chrome, iOS ou Android)
```
flutter run
```

---

## 🛠 Technologies utilisées

- **Flutter 3**
- **Dart**
- **Material Design 3**
- Compatible **Android / iOS / Web**

---

## 📌 Roadmap

- [ ] Création complète du foyer  
- [ ] Gestion avancée des tâches  
- [ ] Génération du planning intelligent  
- [ ] Messagerie en temps réel  
- [ ] Notifications push  
- [ ] Backend (à définir : Firebase, Supabase, FastAPI, etc.)  

---

## ✨ Auteur

Projet développé par **Nicolas Collin**.

---

## 📝 Licence

À définir (MIT, Apache 2.0 ou autre).