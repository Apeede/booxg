# BooXG Implementation Guide

This guide provides step-by-step instructions for continuing the BooXG development.

## ✅ Completed: Phase 1 Foundation

### What's Built

- Complete project architecture & planning
- Theme & design system (colors, typography, spacing)
- Flutter project structure with all necessary folders
- 9 core data models with serialization
- 20+ utility extensions and validators
- Complete enums for all app concepts
- Firebase security rules (Firestore & Storage)
- Authentication service with multiple providers
- Riverpod-based auth provider with state management

### Current Status

- **Files Created**: 30+
- **Lines of Code**: 2000+
- **Ready for**: Backend integration & UI development

---

## 🔄 Phase 2: Core Features (Next)

### A. Firestore Integration

#### 1. Create Remote Data Sources

```
lib/data/datasources/remote/
├── auth_datasource.dart
├── user_datasource.dart
├── book_datasource.dart
├── listing_datasource.dart
├── exchange_datasource.dart
├── chat_datasource.dart
└── club_datasource.dart
```

**Implementation Pattern**:

```dart
class UserDataSource {
  final FirebaseFirestore _firestore;

  Future<UserModel> getUserById(String userId) async {
    final doc = await _firestore
        .collection(FirebaseConstants.usersCollection)
        .doc(userId)
        .get();
    return UserModel.fromJson(doc.data()!);
  }

  Future<void> createUser(UserModel user) async {
    await _firestore
        .collection(FirebaseConstants.usersCollection)
        .doc(user.id)
        .set(user.toJson());
  }
}
```

#### 2. Create Repository Implementations

```
lib/data/repositories/
├── auth_repository_impl.dart
├── user_repository_impl.dart
├── book_repository_impl.dart
└── ...
```

**Implementation Pattern**:

```dart
class UserRepositoryImpl implements UserRepository {
  final UserDataSource _dataSource;

  @override
  Future<UserModel> getUserProfile(String userId) async {
    try {
      return await _dataSource.getUserById(userId);
    } catch (e) {
      throw RepositoryException(e.toString());
    }
  }
}
```

### B. Authentication Screens

#### 1. Login Screen (`lib/presentation/screens/auth/login_screen.dart`)

```dart
- Email input with validation
- Password input with visibility toggle
- Sign in button
- Forgot password link
- Social login buttons (Google, Phone)
- Sign up navigation
- Error display
```

#### 2. Signup Screen (`lib/presentation/screens/auth/signup_screen.dart`)

```dart
- Email input
- Password with strength indicator
- Confirm password
- Terms acceptance checkbox
- Sign up button
- Social signup options
- Already have account link
```

#### 3. Phone Auth Screen (`lib/presentation/screens/auth/phone_auth_screen.dart`)

```dart
- Phone number input with country selector
- Request OTP button
- OTP verification screen
- Resend code functionality
```

#### 4. Onboarding Screen (`lib/presentation/screens/auth/onboarding_screen.dart`)

```dart
- Genre selection (multi-select)
- Reading habits (hours per week)
- Preferred exchange types
- Location permission request
- Profile photo upload
- Bio/display name setup
```

### C. Home Feed Implementation

#### 1. Home Screen (`lib/presentation/screens/home/home_screen.dart`)

```dart
- Bottom navigation (Home, Map, Chat, Profile)
- Floating action button (Add Book)
- TabBar: Nearby, Trending, AI Recommended, Friends Activity
- Pull-to-refresh
- Loading skeletons
```

#### 2. Feed Widgets (`lib/presentation/widgets/feed/`)

```dart
- feed_card.dart: Book card with owner info, distance
- nearby_books_section.dart: Grid of nearby books
- trending_section.dart: Popular books carousel
- recommendation_section.dart: AI recommendations
- activity_feed.dart: Friends' activities
```

### D. Book Listing System

#### 1. Add Book Screen

```
- Book search/manual entry
- ISBN barcode scanner
- Cover image upload
- Title, Author, Genre
- Condition dropdown
- Exchange type selection (multi-select)
- Preferred genres to swap
- Submit button
```

#### 2. Book Detail Screen

```
- Large book cover
- Title, Author, Genres
- Description & AI Summary
- Owner card with rating
- Distance
- Exchange types available
- AI Discussion Questions
- Request/Chat button
- Similar books carousel
```

### E. Location Services

```dart
// lib/core/services/location_service.dart
- Get current location
- Geocoding (lat/lon to address)
- Distance calculation
- Nearby search with radius
- Location stream for real-time updates
```

---

## 🗺️ Phase 3: Social & Discovery

### A. Map Feature

- Google Maps integration
- Book markers with clustering
- Filter by genre, distance, condition
- Tap to view book details
- Heatmap of book density

### B. Chat System

- Real-time messaging with Firestore
- Typing indicators
- Image sharing
- Read receipts
- Message search

### C. Exchange Flow

- Exchange request creation
- Counter-offers
- Meeting location suggestions
- Date/time coordination
- Rating after completion

---

## 🎯 Phase 4: Advanced Features

### A. AI Recommendations

```dart
// lib/core/services/ai_service.dart
- Book recommendations based on mood
- Similar reader matching
- Discussion prompts generation
- AI summaries for books
```

### B. Book Clubs

- Create/join clubs
- Discussion scheduling
- Book voting
- Member management
- Progress tracking

### C. Gamification

- Badges system (Bookworm, Social, Community Leader)
- Reading streak counter
- Leaderboards
- Achievement notifications
- Profile levels

---

## 📊 Development Checklist

### Before Starting Phase 2:

- [ ] Install all dependencies: `flutter pub get`
- [ ] Run code generator: `flutter pub run build_runner build`
- [ ] Configure Firebase credentials in `firebase_options.dart`
- [ ] Set up Google Maps API key
- [ ] Configure Firebase rules
- [ ] Add Google Sign-In configuration (Android/iOS)

### During Phase 2:

- [ ] Create 7 remote data sources
- [ ] Create 7 repository implementations
- [ ] Build all auth screens
- [ ] Implement home feed UI
- [ ] Add book listing screens
- [ ] Integrate location services

### Testing During Development:

```bash
# Run tests
flutter test

# Run specific test file
flutter test test/unit/validators_test.dart

# Format code
flutter format .

# Analyze code
flutter analyze
```

---

## 🚀 Key Implementation Tips

### 1. State Management with Riverpod

```dart
// Create providers for each feature
final bookProvider = StateNotifierProvider<BookNotifier, List<BookModel>>((ref) {
  return BookNotifier(ref.watch(bookRepositoryProvider));
});

// Use in widgets
@override
Widget build(BuildContext context, WidgetRef ref) {
  final books = ref.watch(bookProvider);
  return books.when(
    data: (list) => ListView(...),
    loading: () => LoadingWidget(),
    error: (e, st) => ErrorWidget(e),
  );
}
```

### 2. Error Handling

```dart
// Custom exception classes
class RepositoryException implements Exception {
  final String message;
  RepositoryException(this.message);

  @override
  String toString() => message;
}

// Use in repositories
try {
  return await datasource.fetchData();
} catch (e) {
  throw RepositoryException(e.toString());
}
```

### 3. Asset Organization

```
assets/
├── images/
│   ├── splash.png
│   ├── onboarding/
│   └── illustrations/
├── icons/
│   ├── nav/
│   └── ui/
├── lottie/
│   ├── loading.json
│   └── empty_state.json
└── fonts/
    ├── Poppins-*.ttf
    └── Inter-*.ttf
```

### 4. Environment Configuration

```dart
// lib/config/env/env.dart
class Env {
  static const String geminiApiKey = String.fromEnvironment('GEMINI_API_KEY');
  static const String googleMapsKey = String.fromEnvironment('GOOGLE_MAPS_KEY');
  // ... other keys
}
```

### 5. Logging

```dart
import 'package:logger/logger.dart';

final logger = Logger();

// Usage
logger.d('Debug message');
logger.i('Info message');
logger.w('Warning');
logger.e('Error', error: e, stackTrace: st);
```

---

## 📚 Resource Files

### Already Created:

- ✅ `PROJECT_PLAN.md` - Full 50+ page architecture
- ✅ `README.md` - Setup & overview
- ✅ `lib/config/theme/app_theme.dart` - Complete theme
- ✅ `lib/core/enums/app_enums.dart` - All enums
- ✅ 9 Data models with full serialization
- ✅ `firebase/*.rules` - Security rules

### Next to Create:

- [ ] 7 Remote datasources
- [ ] 7 Repositories
- [ ] 10+ Screens
- [ ] 15+ Widgets
- [ ] 5+ Providers
- [ ] Unit tests
- [ ] Integration tests

---

## 🔗 Firebase Setup Checklist

1. **Create Firebase Project**
   - Go to Firebase Console
   - Create new project "booxg"
   - Enable authentication methods

2. **Enable Services**
   - [ ] Authentication (Email, Google, Phone)
   - [ ] Firestore Database
   - [ ] Cloud Storage
   - [ ] Cloud Messaging
   - [ ] Cloud Functions
   - [ ] Analytics

3. **Security Rules**
   - [ ] Deploy Firestore rules
   - [ ] Deploy Storage rules

4. **Credentials**
   - [ ] Download `google-services.json` (Android)
   - [ ] Download `GoogleService-Info.plist` (iOS)
   - [ ] Get Web config
   - [ ] Get Google Maps API key
   - [ ] Get Gemini API key

5. **Social Auth Setup**
   - [ ] Configure Google OAuth in Firebase
   - [ ] Set up Android signing key hash
   - [ ] Set up iOS URL schemes

---

## 🎓 Learning Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Flutter](https://firebase.flutter.dev)
- [Riverpod Documentation](https://riverpod.dev)
- [Go Router Guide](https://pub.dev/packages/go_router)
- [Clean Architecture](https://resocoder.com/flutter-clean-architecture)

---

## ⚡ Quick Commands

```bash
# Navigate to project
cd /Users/joel/Desktop/kazi

# Get dependencies
flutter pub get

# Run code generation
flutter pub run build_runner build --delete-conflicting-outputs

# Watch mode for code generation
flutter pub run build_runner watch

# Format code
flutter format lib/

# Analyze
flutter analyze

# Run app on web
flutter run -d chrome

# Run app on iOS
flutter run -d ios

# Build for production
flutter build ios
flutter build apk

# Clean build
flutter clean
flutter pub get
flutter pub run build_runner build
```

---

## 📝 Next Session Instructions

When you resume work:

1. Start with **Phase 2A**: Create remote data sources
2. Follow the datasource pattern provided above
3. Create repository implementations
4. Build auth screens using Riverpod providers
5. Implement home feed UI with feed cards
6. Add location service integration

Each phase should be completed before moving to the next.

Good luck! 🚀
