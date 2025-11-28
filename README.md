# 📱 **Streaker – Daily Habit & Streak Tracker App**

A clean, gamified **habit tracking** app built with **Flutter, Riverpod, MVVM, Local Notifications, SQLite, and Calendar animations**.
Streaker motivates you to build strong habits using **streaks, XP, levels, rewards, and reminders**.

---

## 🚀 **Features**

### ✅ **Core Features**

* Track unlimited daily habits
* Beautiful **calendar UI** showing streak progress
* Mark habits as complete with smooth animations
* Auto-track streak consistency
* XP & leveling system
* Reward milestones
* Fully offline (all data saved locally)

### 🔔 **Notifications**

* Schedule daily reminders
* Custom notification times
* Powered by `flutter_local_notifications`

### 👤 **Profile**

* View XP, level, username
* Displays your avatar character
* XP increases based on streaks
* Persistent storage

### 🛠 **Settings**

* Change theme (dark/light)
* Reset user data
* Update avatar
* Change notification preferences

### 🎁 **Rewards**

* Unlock badges when streak milestones are reached (5 days, 10 days, 30 days, 100 days)
* XP boosts included

---

## 🧠 **Architecture**

The project follows clean, scalable architecture:

```
lib/
│
├── data/
│   ├── models/        # Habit, User, Reward, CalendarDay models
│   ├── repositories/  # Local storage, database operations
│   └── services/      # NotificationHelper, Local DB, AppPrefs
│
├── presentation/
│   ├── pages/         # UI screens (home, profile, settings, rewards)
│   ├── widgets/       # Reusable widgets (calendar, streak tile)
│   └── viewmodels/    # Providers + controllers for each page
│
└── main.dart          # Entry point
```

### 🏛 **Pattern Used**

* **MVVM (Model-View-ViewModel)**
* **Riverpod** for all state management
* **Repository pattern** for data isolation
* **Service layer** for notifications + storage
* **Separation of Concerns** ensured throughout

---

## 📸 **Screenshots (Add yours here)**

```md
![Home Screen](screenshots/home.png)
![Calendar](screenshots/calendar.png)
![Profile](screenshots/profile.png)
![Rewards](screenshots/rewards.png)
```

Create a folder:

```
/screenshots
```

And upload your images.

---

## 🏗 **Tech Stack**

| Technology                  | Usage                |
| --------------------------- | -------------------- |
| Flutter                     | Main framework       |
| Riverpod                    | State management     |
| MVVM                        | Architecture         |
| SharedPrefs / SQLite        | Local persistence    |
| Flutter Local Notifications | Reminders            |
| Custom Widgets              | Calendar, streak UI  |
| Dart                        | Programming language |

---

## 🔧 **Installation**

Clone the repository:

```
git clone https://github.com/Huzaifa1601/streaker.git
cd streaker
```

Install packages:

```
flutter pub get
```

Run the app:

```
flutter run
```

---

## 📦 **Build Releases**

Android APK:

```
flutter build apk --release
```

iOS:

```
flutter build ios --release
```

---

## 🧪 **Testing**

Run all tests:

```
flutter test
```

---

## 📂 **Folder Structure Overview**

```
lib/
├── data/
│   ├── models/
│   ├── repositories/
│   └── services/
├── presentation/
│   ├── pages/
│   ├── widgets/
│   └── viewmodels/
└── utils/
```

---

## 🧑‍💻 **Developer Notes**

* Uses latest Notification APIs (`DarwinInitializationSettings`, `AndroidNotificationDetails`)
* Updated to Flutter 3.22+ Android Gradle 8+
* Core library desugaring enabled
* Minimum SDK meets local notifications requirement
* Riverpod autoDispose used for reactive flows

---

## 📝 **Roadmap**

* [ ] Cloud sync with Firebase
* [ ] Achievements page with animations
* [ ] Premium themes
* [ ] Monthly progress analytics
* [ ] Export / import habits

---

## 📄 **License**

MIT License – free to use and modify.
