# VDemo - Flutter Project

A Flutter application demonstrating user management and video calling using **Agora** with Bloc state management.

---

## **Project Structure**

```
lib/
├── core/
│   └── constants/
│       └── app_configs/   # App configuration constants (Login, Email, Password, Agora App ID, Agora Token)
├── data/
│   ├── api/               # API constants and endpoints
│   ├── models/            # Data models (e.g., UserModel)
│   └── repositories/      # API service and data providers
├── features/
│   ├── auth/              # Authentication feature (Bloc, UI)
│   ├── users/             # User list feature (Bloc, UI)
│   └── video_call/        # Video call feature (Bloc, UI)
└── main.dart              # App entry point
```

---

## **Getting Started**

### **1. Prerequisites**
- Flutter >= 3.0
- Dart SDK
- Android Studio / Xcode (for iOS)

### **2. Clone the repository**
```bash
git clone https://github.com/your-username/VDemo.git
cd VDemo
```

### **3. Install dependencies**
```bash
flutter pub get
```

### **4. App Configuration**
Configure sensitive credentials in:

```text
lib/core/constants/app_configs/
```

Create a Dart file (e.g., `app_config.dart`) with your:

```dart
const String LOGIN_EMAIL = "example@email.com";
const String LOGIN_PASSWORD = "your_password";
const String AGORA_APP_ID = "your_agora_app_id";
const String AGORA_TOKEN = "your_agora_token"; // Can be static for demo
```

> ⚠️ **Important:** Never commit this file with real credentials. Add it to `.gitignore`.

---

## **Features**

- **Authentication**: Bloc-based login.
- **User List**: Fetch users from API, supports offline caching.
- **Video Call**: One-to-one video calling using **Agora** with screen share support.
- **Bloc State Management**: All features use Bloc for state handling.

---

## **Running the App**
```bash
flutter run
```

- Android: Ensure emulator/device connected.
- iOS: Make sure to run on a real device or simulator.

---

## **Folder Best Practices**

- Keep all **configuration constants** in `lib/core/constants/app_configs/`.
- Bloc logic resides in `features/*/bloc/`.
- UI screens reside in `features/*/ui/`.
- API services in `data/repositories/`.

---

## **.gitignore Recommendation**

```text
# Flutter
build/
.idea/
*.iml
*.lock
*.log

# Sensitive configs
lib/core/constants/app_configs/*.dart
.env
```

> Ensures credentials and environment files are not pushed to GitHub.

