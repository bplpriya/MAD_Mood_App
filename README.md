# 🎭 Mood Tracker App

## 📌 Project Overview
This project is an **In-Class Activity #7** for the Mobile Application Development (MAD) course.  
It demonstrates **state management in Flutter** using the `provider` package.

The app allows users to:
- Select and change their current mood (Happy, Sad, Excited).
- Generate a random mood with one button.
- Display the current mood visually.
- Keep track of the history of moods.
- Show a counter of how many times moods were changed.

---

## 🚀 Features
- ✅ State management with **Provider**
- ✅ Multiple widgets (`HomePage`, `MoodButtons`, `MoodDisplay`, `MoodHistory`, `MoodCounter`)
- ✅ Bonus: Random mood generation feature
- ✅ Works on both **Android** and **Web (Chrome)**

---

## 📂 Project Structure
```
lib/
 ├── main.dart        # Main application code
 ├── mood_model.dart  # (Optional) State management logic
```

---

## ⚙️ How to Run

### 1. Install Dependencies
Add this to your `pubspec.yaml`:
```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.2
```

Then run:
```sh
flutter pub get
```

### 2. Run on Chrome (Web)
```sh
flutter run -d chrome
```

### 3. Run on Android Device
Make sure USB debugging is enabled on your phone and run:
```sh
flutter run -d <your-device-id>
```



## 👨‍💻 Contributor
- **Priya Koppuravuri**

---

## 📝 Notes
This project demonstrates **basic and advanced state management** using the Provider package in Flutter.
It was built as part of coursework for hands-on learning in mobile app development.
