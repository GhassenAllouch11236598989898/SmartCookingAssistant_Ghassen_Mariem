# 🍳 Smart Cooking Assistant (tp111)

**An intelligent mobile cooking assistant built with Flutter & Dart**

> *"Scan ingredients, cook smarter!"*

## 📋 Overview

Smart Cooking Assistant is an academic mini-project (TP) that demonstrates the integration of Google ML Kit services in a Flutter mobile application. The app helps users scan food ingredients using their camera, extract text from food labels or recipe notes via OCR, and get recipe suggestions based on detected ingredients.

## ✨ Features

### ML Kit Integration
- **Image Labeling** — Detect food ingredients from camera photos
- **Text Recognition (OCR)** — Extract text from recipe notes, labels, and packaging
- **Language Identification** — Auto-detect text language
- **On-Device Translation** — Translate between French, English, and Arabic

### App Features
- 🏠 Modern home screen with quick access to all features
- 📷 Ingredient scanning via camera or gallery
- 📝 OCR text extraction with translation
- 🍽️ Recipe suggestions based on detected ingredients
- ❤️ Save favorite recipes
- 📜 Scan history with search and filters
- 🌙 Light / Dark / System theme modes
- 🌍 Multilingual UI (English, French, Arabic with RTL)
- 🔔 Local reminder notifications
- 🔊 Sound effects on scan
- 📳 Vibration feedback

## 🏗️ Architecture

```
lib/
├── main.dart                  # App entry point
├── app.dart                   # Root widget with routes & theme
├── core/                      # Constants, theme, utilities
├── models/                    # Data models
├── services/                  # ML Kit, storage, notifications, feedback
├── providers/                 # State management (Provider)
├── screens/                   # All app screens
├── widgets/                   # Reusable UI components
├── data/                      # Mock recipe dataset
└── l10n/                      # Localization files (EN, FR, AR)
```

## 📦 Dependencies

| Package | Purpose |
|---------|---------|
| `provider` | State management |
| `google_mlkit_image_labeling` | Ingredient detection |
| `google_mlkit_text_recognition` | OCR text extraction |
| `google_mlkit_language_id` | Language identification |
| `google_mlkit_translation` | On-device translation |
| `image_picker` | Camera & gallery access |
| `shared_preferences` | Local storage |
| `flutter_local_notifications` | Reminder notifications |
| `vibration` | Haptic feedback |
| `audioplayers` | Sound effects |

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.10+
- Android Studio or VS Code
- Android emulator or physical device

### Installation
```bash
cd tp111
flutter pub get
flutter run
```

### Run on Android
```bash
flutter run -d android
```

## 📱 Screens

1. **Splash Screen** — Animated logo and slogan
2. **Onboarding** — 3-page feature introduction
3. **Home** — Feature grid with quick actions
4. **Ingredient Scan** — Camera-based ingredient detection
5. **OCR Scan** — Text extraction with translation
6. **Results** — Interactive display of scan results
7. **Recipe Suggestions** — Filtered recipe cards with match %
8. **Recipe Detail** — Full recipe with translate & favorite
9. **Favorites** — Saved recipes
10. **History** — Past scans with search & filters
11. **Settings** — Theme, language, sound, vibration, notifications
12. **About** — Project info and ML Kit API descriptions

## 👨‍🎓 Academic Context

This project is developed as an academic mini-project to demonstrate:
- Integration of at least 2 ML Kit APIs in a Flutter app
- Clean modular architecture with Provider state management
- Multilingual support with RTL
- Modern mobile UI/UX design

## 📄 License

Academic project — For educational purposes only.
