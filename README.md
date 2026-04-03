# 🎬 Movies Feature App (Flutter + Native Integration)

## 📌 Overview

This project demonstrates a **Flutter module integrated with native Android and iOS applications**.
It fetches movie data from TMDB API and displays trailers on a native screen.

---

## 🚀 Features

### 📱 Flutter Module

* Fetch movies using **TMDB API**
* Display movies in **card UI**

  * Title
  * Poster
  * Description
* State management using **Bloc**
* On movie selection → sends data to native via **MethodChannel**

---

### 🤖 Android (Native)

* Button: **"Show List of Movies"**
* Launches Flutter module
* Receives selected movie via MethodChannel
* Displays trailer in **native screen (WebView with embedded video)**

---

### 🍎 iOS (Native)

* SwiftUI screen with button
* Opens Flutter module
* Receives selected movie
* Displays trailer using **WKWebView**

---

## 🔄 Flow

1. Native App → Click "Show List of Movies"
2. Flutter Module → Displays movie list
3. User selects a movie
4. Flutter → Sends data via MethodChannel
5. Native App → Opens trailer screen 🎬

---

## 🛠️ Tech Stack

* Flutter
* Dart
* Bloc (State Management)
* Kotlin (Android)
* Swift / SwiftUI (iOS)
* TMDB API

---

## 🔌 API Setup

1. Create account: https://www.themoviedb.org
2. Generate API key
3. Add key in:

```dart
lib/core/api_service.dart
```

---

## ▶️ Run Project

### Flutter

```bash
flutter pub get
flutter run
```

---

### Android

* Open `/android` in Android Studio
* Run on emulator/device

---

### iOS

```bash
cd ios
pod install
open Runner.xcworkspace
```

---

## 📂 Project Structure

```
movies_feature/
 ├── lib/
 │    ├── core/
 │    ├── features/
 │    └── presentation/
 ├── android/
 ├── ios/
```

---

## 🎯 Key Concepts Demonstrated

* Flutter Module Integration
* Platform Channels (Flutter ↔ Native)
* Native Navigation from Flutter
* API Integration
* Clean UI with Bloc

---

## ⭐ Bonus (Optional Enhancements)

* Real trailer using TMDB video API
* Unit & Widget testing
* CI/CD setup
* Error handling improvements

---

## 👩‍💻 Author

Dhanalakshmi

---

## 📎 GitHub Repository

https://github.com/Dhanam30/movies_feature
