# 🌦️ Application Météo — Test technique ARCH MC2

Application Flutter affichant :
- la **météo actuelle** (température + condition),
- des **métriques** (humidité, indice UV, qualité de l’air, vent),
- les **prévisions horaires sur 72 h**,
- UI “glassmorphism”, **FR/EN** avec fallback en **anglais**,
- **2 sources de données** au choix : **CSV local** ou **API mock Shelf** (via *flavor*).

> **Note design** — Je n’ai pas eu le temps de réaliser une maquette Figma dédiée.  
> Je me suis inspiré de cette ressource :  
> https://www.figma.com/community/file/1177627357046864157

---

## ✅ Versions (environnement)

Sortie de `flutter --version` :

- **Flutter** : `3.35.4` (channel *stable*, 2025-09-16)
- **Dart** : `3.9.2`
- **DevTools** : `2.48.0`

> Projet testé sur Android (téléphone physique). iOS prêt (instructions ci-dessous).

---

## 📦 Dépendances principales

Runtime :
- `flutter_riverpod` — gestion d’état (controller + provider)
- `dio` — client HTTP
- `csv` — lecture CSV (mode offline)
- `intl` — formats de date et i18n
- `flutter_localizations` — délégations i18n Flutter

Dev / outil :
- `integration_test` — test end-to-end (E2E)
- `shelf` — **backend mock** (Dart) pour le *flavor* API

---


### Diagramme (simplifié)

```mermaid
flowchart LR
  subgraph Presentation
    WeatherScreen --> WeatherBody --> Widgets[NowAndMetrics / HourlyTile]
    WeatherBody -->|watch| WeatherController
  end

  subgraph State[State]
    WeatherController -->|uses| Repository
    WeatherController --> WeatherState
  end

  subgraph Data
    Repository[(WeatherRepository)]
    RepositoryImpl[WeatherRepositoryImpl]
    RepositoryImpl -->|CSV| CSVReader
    RepositoryImpl -->|API| DioClient
  end

  WeatherScreen -->|injects| RepositoryImpl
  RepositoryImpl -->|returns| WeatherBundle
```

---

## 🌍 Internationalisation (FR/EN)

- Fichiers ARB dans **`lib/l10n/`** (ex. `app_en.arb`, `app_fr.arb`)
- Génération :
  ```bash
  flutter gen-l10n
  ```
- Import côté app :
  ```dart
  import 'package:flutter_gen/gen_l10n/app_localizations.dart';
  ```
- **Fallback** : anglais si la locale n’est pas gérée.

---

## 🖼️ Assets

Dans `pubspec.yaml` :
```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/data/current.csv
    - assets/data/forecast.csv
    - assets/images/sunny.png
    - assets/images/cloudy.png
    - assets/images/rainy.png
    - assets/images/windy.png
    - assets/images/default.png
```

> Le **fond d’écran** change automatiquement selon la condition (`sunny/cloudy/rainy/windy`, sinon `default`).

---

## 🚀 Lancer le projet

### 0) Dépendances
```bash
flutter pub get
```

### 1) Lancer le backend mock (Shelf) — *flavor API*
Fichier : `tool/shelf_backend.dart`

```bash
dart run tool/shelf_backend.dart
# Affiche : "Mock API running on http://0.0.0.0:8080/"
```

### 2) Démarrer l’app

#### Android — téléphone physique

**Option A (recommandée)** : câble USB + reverse ADB
```bash
adb reverse tcp:8080 tcp:8080
flutter run -t lib/main_api.dart --dart-define=BASE_URL=http://localhost:8080
```

**Option B** : même Wi-Fi
```bash
flutter run -t lib/main_api.dart --dart-define=BASE_URL=http://<IP_MACHINE>:8080
# Ex. http://192.168.1.23:8080
```

> Si vous utilisez `http://` sur Android 9+, assurez-vous d’avoir  
> `android:usesCleartextTraffic="true"` dans `AndroidManifest.xml`
> et la permission internet :
> ```xml
> <uses-permission android:name="android.permission.INTERNET"/>
> ```

#### iOS — simulateur / iPhone (même Wi-Fi)
```bash
flutter run -t lib/main_api.dart --dart-define=BASE_URL=http://<IP_MACHINE>:8080
```

#### Mode CSV (offline, sans serveur)
```bash
flutter run -t lib/main_csv.dart
```

> **BASE_URL** n’est pas utilisé en mode CSV.

---

## 🧪 Test E2E

Un test simple vérifie la présence d’une température attendue dans la liste horaire.

Exécution :
```bash
flutter test integration_test
```

> Assurez-vous que `assets/data/forecast.csv` contient une valeur déterministe
> (ex. `18.5`) si le test en dépend.

---

## 🧰 Notes techniques

- **Lazy list** : `SliverFixedExtentList` + `SliverChildBuilderDelegate`
    + **pagination d’affichage** (24 items → 48 → 72) via `WeatherController`.
- **UI** : composants “glass” (flou + opacité), design moderne lisible.
- **withOpacity → withValues** : le code utilise `Color.withValues(alpha: …)`  
  (Flutter 3.22+) pour éviter la dépréciation de `withOpacity`.
- **Flavors** :
    - `lib/main_csv.dart` → données CSV intégrées
    - `lib/main_api.dart` → Backend Shelf, `--dart-define=BASE_URL=...`

---

## 🔧 Dépannage (FAQ)

- **`DioException: Connection refused`**  
  → Le serveur Shelf n’est pas lancé / mauvaise URL.  
  Vérifiez :
    - Shelf en cours (`dart run tool/shelf_backend.dart`)
    - `BASE_URL` exact (`http://localhost:8080` avec `adb reverse`, sinon `http://<IP_MACHINE>:8080`)
    - Sur Android : `usesCleartextTraffic="true"` si HTTP clair.

- **`SocketException: Failed host lookup`**  
  → IP ou DNS incorrect. Utilisez l’IP locale de la machine (ex. `192.168.x.x`).
