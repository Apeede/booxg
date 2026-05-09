# BooXG - AI Powered Book Exchange Platform

A modern, full-stack cross-platform book exchange application built with Flutter and Firebase.

## 🎯 Quick Start

### Prerequisites

- Flutter SDK (3.0+)
- Dart SDK (3.0+)
- Firebase CLI
- Xcode (for iOS)
- Android Studio (for Android)

### Setup Instructions

#### 1. Clone & Navigate

```bash
cd kazi
```

#### 2. Install Dependencies

```bash
flutter pub get
```

#### 3. Configure Firebase

Update `lib/firebase_options.dart` with your Firebase configuration:

```dart
static const FirebaseOptions web = FirebaseOptions(
  apiKey: 'YOUR_WEB_API_KEY',
  appId: 'YOUR_WEB_APP_ID',
  messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
  projectId: 'YOUR_PROJECT_ID',
  authDomain: 'YOUR_AUTH_DOMAIN',
  storageBucket: 'YOUR_STORAGE_BUCKET',
  measurementId: 'YOUR_MEASUREMENT_ID',
);
// ... repeat for android, ios, macos
```

#### 4. Generate Code

```bash
flutter pub run build_runner build
```

#### 5. Run the App

```bash
# For Web
flutter run -d chrome

# For iOS
flutter run -d ios

# For Android
flutter run -d android
```

## 📁 Project Structure

```
booxg/
├── lib/
│   ├── config/              # App configuration, theme, constants
│   ├── core/                # Core utilities, extensions, enums
│   ├── data/                # Data layer (models, repositories, datasources)
│   ├── domain/              # Business logic (entities, usecases)
│   ├── presentation/        # UI layer (screens, widgets, providers)
│   └── main.dart            # App entry point
├── firebase/                # Firebase configuration
├── assets/                  # Images, icons, fonts
├── pubspec.yaml             # Dependencies
└── README.md
```

## 🛠 Tech Stack

- **Frontend**: Flutter + Riverpod (state management)
- **Backend**: Firebase (Auth, Firestore, Storage, Cloud Functions)
- **Maps**: Google Maps API
- **AI**: Google Gemini API / OpenAI
- **Database**: Firestore with real-time sync

## 📚 Documentation

- [PROJECT_PLAN.md](./PROJECT_PLAN.md) - Complete project architecture and planning
- [Architecture](./docs/ARCHITECTURE.md) - Detailed architecture decisions
- [Database Schema](./docs/DATABASE_SCHEMA.md) - Firestore structure
- [API Integration](./docs/API_INTEGRATION.md) - Third-party API setup

## 🎨 Design System

### Color Palette

- **Primary**: #5C3D2E (Deep Brown)
- **Accent**: #C97B63 (Warm Coral)
- **Secondary**: #8B5E3C (Medium Brown)
- **Background**: #F8F5F0 (Off-white)
- **Surface**: #FFFFFF (White)
- **Text**: #1E1E1E (Dark)

### Typography

- **Headings**: Poppins (Bold)
- **Body**: Inter (Regular)

## 🚀 Development Workflow

### Code Generation

```bash
# Run code generator for models, providers, etc.
flutter pub run build_runner build --delete-conflicting-outputs
```

### Formatting & Linting

```bash
# Format code
flutter format .

# Run analyzer
flutter analyze
```

### Testing

```bash
# Run unit tests
flutter test test/unit/

# Run widget tests
flutter test test/widget/

# Run integration tests
flutter test integration_test/
```

## 📋 Features Implemented

### Phase 1: Foundation ✅

- [x] Project setup & Flutter scaffolding
- [x] Theme & design system
- [x] Navigation structure (Go Router)
- [x] Authentication groundwork
- [x] Core utilities & extensions

### Phase 2: Core Features 🔄

- [ ] Authentication (Email/Google/Phone)
- [ ] Firestore integration
- [ ] User profile system
- [ ] Book listing system
- [ ] Home feed UI

### Phase 3: Social & Discovery 📅

- [ ] Map discovery
- [ ] Chat system
- [ ] Exchange requests
- [ ] Wishlist functionality

### Phase 4: Advanced Features 🔮

- [ ] AI recommendations
- [ ] Book clubs
- [ ] Gamification (badges, streaks)
- [ ] Notifications

### Phase 5: Polish & Launch 🚀

- [ ] Testing & QA
- [ ] Performance optimization
- [ ] Admin dashboard
- [ ] App store deployment

## 🔐 Security

- Firebase Authentication with multiple providers
- Firestore security rules (see `firebase/firestore.rules`)
- Role-based access control
- User blocking & reporting system

## 📊 Analytics

- Firebase Analytics integration
- User behavior tracking
- App performance monitoring
- Crash reporting

## 🌍 Localization

Currently supports English. Localization framework ready for expansion using `intl` package.

## 📝 Contributing

1. Follow the project structure
2. Use meaningful commit messages
3. Test your changes
4. Submit PR for review

## 📄 License

This project is proprietary and confidential.

## 🤝 Support

For issues, questions, or feature requests, please open an issue on the repository.

---

**Built with ❤️ for book lovers worldwide**
