# Flutter Firebase Authentication App

A Flutter application with Firebase Authentication integration, built with modern Flutter architecture using Riverpod for state management.

## Features

- 🔐 User authentication (Login & Signup)
- 🔥 Firebase Authentication integration
- 📱 Cross-platform support (iOS, Android, Web, macOS, Windows, Linux)
- 🎨 Modern UI with Material Design
- 📦 State management with Riverpod
- ☁️ Cloud Firestore for data storage

## Prerequisites

Before you begin, ensure you have the following installed:

- **Flutter SDK** (3.10.1 or higher)
- **Dart SDK** (3.10.1 or higher)
- **Firebase Account** - Create a project at [Firebase Console](https://console.firebase.google.com/)
- **Xcode** (for iOS development on macOS)
- **Android Studio** (for Android development)
- **CocoaPods** (for iOS dependencies)

## Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/Deeneawal/flutter_auth.git
   cd flutter_auth
   ```

2. **Install Flutter dependencies**
   ```bash
   flutter pub get
   ```

3. **Install iOS dependencies** (macOS only)
   ```bash
   cd ios
   pod install
   cd ..
   ```

## Firebase Setup

### 1. Create a Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project" and follow the setup wizard
3. Enable **Authentication** and **Cloud Firestore** in your Firebase project

### 2. Configure Firebase for Your Platforms

#### Option A: Using FlutterFire CLI (Recommended)

1. Install FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   ```

2. Configure Firebase:
   ```bash
   flutterfire configure
   ```
   
   Select your Firebase project and the platforms you want to support (Android, iOS, Web, macOS, Windows).

#### Option B: Manual Configuration

**Android:**
- Download `google-services.json` from Firebase Console
- Place it in `android/app/google-services.json`

**iOS:**
- Download `GoogleService-Info.plist` from Firebase Console
- Place it in `ios/Runner/GoogleService-Info.plist`
- Open Xcode and add the file to the Runner target

**Web:**
- Add Firebase configuration to `web/index.html`

**macOS:**
- Download `GoogleService-Info.plist` from Firebase Console
- Place it in `macos/Runner/GoogleService-Info.plist`

### 3. Enable Authentication Methods

In Firebase Console, go to **Authentication > Sign-in method** and enable:
- Email/Password
- Any other authentication methods you want to use

## Running the App

### Development

```bash
# Run on connected device/emulator
flutter run

# Run on specific platform
flutter run -d chrome          # Web
flutter run -d macos            # macOS
flutter run -d ios              # iOS
flutter run -d android          # Android
```

### Build for Production

**Android:**
```bash
flutter build apk --release
# or
flutter build appbundle --release
```

**iOS:**
```bash
flutter build ios --release
```

**Web:**
```bash
flutter build web --release
```

**macOS:**
```bash
flutter build macos --release
```

## Project Structure

```
lib/
├── core/
│   └── common/
│       └── widget/
│           └── my_button.dart          # Reusable button widget
├── user/
│   ├── auth/
│   │   ├── screen/
│   │   │   ├── user_login_screen.dart  # Login screen
│   │   │   └── signup_screen.dart      # Signup screen
│   │   └── service/
│   │       ├── auth_service.dart       # Authentication service
│   │       └── auth_provider.dart      # Riverpod providers
│   └── model/
│       └── auth_model.dart             # User data models
├── firebase_options.dart                # Firebase configuration
└── main.dart                           # App entry point
```

## Dependencies

### Main Dependencies

- **firebase_core** (^4.2.1) - Firebase core functionality
- **firebase_auth** (^6.1.2) - Firebase Authentication
- **cloud_firestore** (^6.1.0) - Cloud Firestore database
- **flutter_riverpod** (^3.0.3) - State management

### Dev Dependencies

- **flutter_test** - Testing framework
- **flutter_lints** (^6.0.0) - Linting rules

## Platform-Specific Notes

### iOS

- **Minimum Deployment Target:** iOS 15.0 (required by `cloud_firestore`)
- The Podfile is configured with proper Flutter plugin integration
- Ensure CocoaPods is up to date: `pod repo update`

**Troubleshooting iOS Build Issues:**

If you encounter "Module 'cloud_firestore' not found" error:

1. Clean the project:
   ```bash
   flutter clean
   cd ios
   rm -rf Pods Podfile.lock
   pod install
   cd ..
   ```

2. Ensure iOS deployment target is set to 15.0 in:
   - `ios/Podfile` (platform :ios, '15.0')
   - Xcode project settings

### Android

- Minimum SDK version is set automatically by Flutter
- Google Services plugin is configured in `android/app/build.gradle.kts`

### Web

- Firebase configuration is included in `web/index.html`
- Ensure you've enabled Web platform in Firebase Console

## Configuration Files

- `firebase_options.dart` - Auto-generated Firebase configuration
- `firebase.json` - FlutterFire CLI configuration
- `pubspec.yaml` - Flutter dependencies and project metadata
- `analysis_options.yaml` - Dart/Flutter linting rules

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## Security Notes

⚠️ **Important:** The Firebase configuration files (`firebase_options.dart`, `google-services.json`, `GoogleService-Info.plist`) contain API keys that are meant to be public-facing in client applications. However, you should:

- Set up proper Firebase Security Rules for Firestore
- Configure API key restrictions in Google Cloud Console if needed
- Never commit service account keys or other server-side credentials

## Troubleshooting

### Common Issues

**Issue: CocoaPods dependency errors on iOS**
```bash
cd ios
pod deintegrate
pod install
cd ..
flutter clean
flutter pub get
```

**Issue: Firebase not initializing**
- Verify Firebase configuration files are in the correct locations
- Check that Firebase services are enabled in Firebase Console
- Ensure `flutterfire configure` was run successfully

**Issue: Build errors after pulling changes**
```bash
flutter clean
flutter pub get
cd ios && pod install && cd ..  # iOS only
```

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For issues and questions:
- Open an issue on [GitHub](https://github.com/Deeneawal/flutter_auth/issues)
- Check [Flutter Documentation](https://flutter.dev/docs)
- Check [Firebase Documentation](https://firebase.google.com/docs)

## Acknowledgments

- Flutter team for the amazing framework
- Firebase team for backend services
- Riverpod for state management solution

---

Made with ❤️ using Flutter
