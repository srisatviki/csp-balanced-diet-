# 🥗 Food Habits - Eat Smart. Live Healthy.

A comprehensive Flutter mobile application for tracking food habits, calories, water intake, and maintaining a healthy lifestyle. This app helps users monitor their daily nutrition, set health goals, and develop better eating habits.

## ✨ Features

### 🎯 Core Features
- **User Registration & Login** - Create personalized profiles with health metrics
- **Calorie Tracking** - Log meals for breakfast, lunch, dinner, and snacks
- **Water Intake Monitoring** - Track daily water consumption with visual glass indicators
- **Meal History** - View 7-day calorie charts and complete meal timeline
- **BMI Calculator** - Automatic BMI calculation and category display
- **Health Categories** - Access to specialized content (Weight Loss, Diabetes, BP, Thyroid, etc.)

### 📱 App Screens

1. **Get Started Screen** - Welcome splash with app features preview
2. **Auth Screen** - Login and registration with comprehensive health profile setup
3. **Dashboard** - Home screen with BMI card, quick actions, and health categories
4. **Calorie Tracker** - Tab-based meal logging with food database (40+ items)
5. **Water Tracker** - Interactive 8-glass tracker with motivational quotes
6. **Meal History** - 7-day chart, search, filter, and timeline view
7. **Profile** - User stats, BMI display, health info, and account management

## 🎨 Design

- **Color Scheme:** Green (#4CAF50, #2E7D32) - representing health and freshness
- **Typography:** Poppins font family for modern, clean look
- **UI Style:** Material 3 design with rounded corners, gradients, and smooth shadows
- **Responsive:** Optimized for mobile devices

## 🏗️ Project Structure

```
food_habits_app/
├── lib/
│   ├── main.dart                      # App entry point with navigation
│   ├── screens/                       # All app screens
│   │   ├── get_started_screen.dart    # Welcome/splash screen
│   │   ├── auth_screen.dart           # Login & registration
│   │   ├── dashboard_screen.dart      # Main home screen
│   │   ├── calorie_tracker_screen.dart # Meal logging
│   │   ├── water_tracker_screen.dart  # Water intake tracking
│   │   ├── meal_history_screen.dart   # History with charts
│   │   └── profile_screen.dart        # User profile
│   ├── widgets/                       # Reusable UI components
│   │   ├── gradient_button.dart       # Custom gradient buttons
│   │   └── custom_card.dart           # Styled card widgets
│   ├── models/                        # Data models
│   │   ├── user_model.dart            # User data model
│   │   └── meal_model.dart            # Meal data model
│   ├── services/                      # Business logic & data
│   │   ├── app_state.dart             # State management (Provider)
│   │   ├── storage_service.dart       # Local storage (SharedPreferences)
│   │   └── food_database.dart         # Food calorie database
│   └── theme/
│       └── app_theme.dart             # App theme & styling
├── pubspec.yaml                       # Dependencies configuration
├── analysis_options.yaml              # Linter rules
└── README.md                          # This file
```

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.6
  google_fonts: ^6.1.0         # Poppins font
  fl_chart: ^0.66.0            # Charts for meal history
  provider: ^6.1.1             # State management
  shared_preferences: ^2.2.2   # Local storage
  intl: ^0.19.0                # Date formatting

dev_dependencies:
  flutter_lints: ^3.0.1        # Code quality
```

## 🚀 Setup & Installation

### Prerequisites

Before you begin, ensure you have the following installed:

- **Flutter SDK** (3.0.0 or higher)
  - Download from: https://flutter.dev/docs/get-started/install
  - Verify: `flutter --version`

- **VS Code** or **Android Studio**
  - VS Code Flutter extension (recommended)
  - Android Studio with Flutter plugin

- **Git** (for version control)
  - Download from: https://git-scm.com/downloads

- **Device or Emulator**
  - Android Emulator (via Android Studio)
  - iOS Simulator (macOS only, via Xcode)
  - Physical device connected via USB

### Step-by-Step Installation

#### 1. Clone or Download the Project

```bash
# If using Git
git clone <your-repository-url>
cd food_habits_app

# Or simply navigate to the project folder
cd /path/to/food_habits_app
```

#### 2. Install Dependencies

```bash
flutter pub get
```

This will download all required packages listed in `pubspec.yaml`.

#### 3. Verify Flutter Setup

```bash
flutter doctor
```

Fix any issues reported (Android SDK, iOS setup, etc.)

#### 4. Check Connected Devices

```bash
flutter devices
```

You should see at least one device (emulator or physical device).

## 🎮 Running the App

### Option 1: Using VS Code

1. **Open the project** in VS Code
2. **Select a device** from the bottom-right corner (click on "No Device" and choose from list)
3. **Press F5** or click the "Run" button (▶️)
4. **Or use Command Palette:**
   - Press `Ctrl+Shift+P` (Windows/Linux) or `Cmd+Shift+P` (macOS)
   - Type "Flutter: Select Device" and choose your device
   - Type "Flutter: Run Flutter App"

### Option 2: Using Terminal

```bash
# Run on default device
flutter run

# Run on specific device
flutter devices                    # List available devices
flutter run -d <device-id>        # Run on specific device

# Run on Android emulator
flutter run -d emulator-5554

# Run on iOS simulator (macOS only)
flutter run -d ios

# Run in release mode (optimized)
flutter run --release
```

### Option 3: Using Android Studio

1. **Open the project** in Android Studio
2. **Wait for Gradle sync** to complete
3. **Select a device** from the device dropdown
4. **Click the Run button** (green play icon)

## 🔨 Building for Production

### Android APK

```bash
# Build APK (debug)
flutter build apk

# Build APK (release)
flutter build apk --release

# Build App Bundle (for Google Play Store)
flutter build appbundle --release
```

APK location: `build/app/outputs/flutter-apk/app-release.apk`

### iOS (macOS only)

```bash
# Build iOS app
flutter build ios --release
```

Then open `ios/Runner.xcworkspace` in Xcode to archive and upload to App Store.

## 🧪 Testing & Development

### Run in Debug Mode

```bash
flutter run
```

Debug mode includes:
- Hot reload (press `r` in terminal)
- Hot restart (press `R` in terminal)
- DevTools for debugging
- Performance overlay (press `P`)

### Hot Reload

While app is running:
- **VS Code:** Save any file (`Ctrl+S`)
- **Terminal:** Press `r`
- Changes appear instantly without losing app state

### Useful Commands

```bash
# Clean build files
flutter clean

# Reinstall dependencies
flutter pub get

# Update dependencies
flutter pub upgrade

# Analyze code
flutter analyze

# Format code
flutter format lib/

# Run with specific flavor
flutter run --flavor development
```

## 📱 App Usage

### First Time Setup

1. **Launch the app** - You'll see the Get Started screen
2. **Tap "Get Started"** - Navigate to authentication
3. **Register** - Fill out the registration form:
   - Name, email, password
   - Weight, height, goal weight
   - Age, gender
   - Activity level
   - Allergies (optional, comma-separated)
   - Medical conditions (optional, comma-separated)
4. **Complete registration** - Your profile is created

### Daily Usage

#### Track Calories
1. Go to **Track** tab (bottom navigation)
2. Select meal type tab (Breakfast, Lunch, Dinner, Snacks)
3. Tap the **+** button
4. Choose food from dropdown
5. Tap **Add Meal**
6. View your daily calorie total at the top

#### Monitor Water Intake
1. Tap **Water Tracker** from dashboard
2. Tap on glass icons to mark as consumed
3. Track your progress towards 8 glasses/day
4. Read motivational quotes for hydration

#### View History
1. Go to **History** tab
2. See your 7-day calorie chart
3. Use search bar to find specific meals
4. Filter by meal type (All, Breakfast, Lunch, Dinner, Snacks)
5. View timeline of all logged meals

#### Manage Profile
1. Go to **Profile** tab
2. View your BMI and health stats
3. Tap **Edit Profile** to update weight/goal weight
4. View allergies and medical conditions
5. Tap **Logout** to sign out

## 🗂️ Data Storage

All data is stored locally using `SharedPreferences`:

- **User profile** - Name, email, health metrics
- **Meal history** - All logged meals with timestamps
- **Water count** - Daily water intake (resets each day)

No data is sent to external servers. Everything stays on your device.

## 🎨 Customization

### Change Theme Colors

Edit `lib/theme/app_theme.dart`:

```dart
class AppColors {
  static const Color primaryGreen = Color(0xFF4CAF50);  // Change here
  static const Color darkGreen = Color(0xFF2E7D32);     // Change here
  // ... other colors
}
```

### Add More Foods

Edit `lib/services/food_database.dart`:

```dart
static const Map<String, int> foods = {
  'Your Food Name': 250,  // Add new food with calories
  // ... existing foods
};
```

### Modify Water Goal

Edit `lib/services/app_state.dart`:

```dart
int get waterGoal => 8;  // Change to your goal (e.g., 10)
```

## 🐛 Troubleshooting

### Common Issues

**Issue:** `flutter: command not found`
- **Solution:** Add Flutter to your PATH. Follow: https://flutter.dev/docs/get-started/install

**Issue:** `Gradle sync failed`
- **Solution:**
  ```bash
  cd android
  ./gradlew clean
  cd ..
  flutter clean
  flutter pub get
  ```

**Issue:** `Pod install failed` (iOS)
- **Solution:**
  ```bash
  cd ios
  pod deintegrate
  pod install
  cd ..
  flutter clean
  flutter pub get
  ```

**Issue:** App crashes on startup
- **Solution:** Clear app data and rebuild:
  ```bash
  flutter clean
  flutter pub get
  flutter run
  ```

**Issue:** White screen after building
- **Solution:** Make sure you're running in debug mode first. Release builds need proper signing.

## 📄 License

This project is created for educational and personal use.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit issues and pull requests.

## 📞 Support

For issues and questions:
- Open an issue on GitHub
- Check Flutter documentation: https://flutter.dev/docs

## 🙏 Acknowledgments

- Original web app design inspiration
- Flutter & Dart teams
- Open source package contributors

---

**Made with ❤️ using Flutter**

**Happy Coding! 🚀**
