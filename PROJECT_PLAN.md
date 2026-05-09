# BOOXG — AI Powered Book Exchange Platform

## Master Project Plan & Architecture

---

## 🎯 PROJECT OVERVIEW

**BOOXG** is a hyperlocal physical book exchange platform built with Flutter and Firebase. It enables users to discover, borrow, exchange, lend, giveaway, or sell books nearby while building a strong reading community.

### Target Audience

- Young readers (18-35)
- University students
- Book clubs
- Urban readers
- Reading communities
- **Primary Market**: African markets (scalable globally)

### Success Metrics

- User acquisition and retention
- Book exchanges per user
- Community engagement (ratings, reviews, clubs)
- AI recommendation accuracy
- Platform safety and trust scores

---

## 🛠 TECH STACK

### Frontend

- **Framework**: Flutter 3.x+
- **State Management**: Riverpod (modern, flexible)
- **Navigation**: Go Router for type-safe routing
- **Packages**:
  - `firebase_core`, `firebase_auth`, `cloud_firestore`, `firebase_storage`, `firebase_messaging`
  - `google_maps_flutter`
  - `image_picker`, `camera`
  - `google_generative_ai` or `langchain_dart`
  - `intl` for localization
  - `flutter_animate` for animations
  - `freezed` for data models
  - `json_serializable` for serialization

### Backend

- **Database**: Firestore (NoSQL, real-time)
- **Authentication**: Firebase Auth (Email/Google/Phone)
- **Storage**: Firebase Storage (book covers, profile images)
- **Functions**: Cloud Functions (AI calls, notifications)
- **Messaging**: Firebase Cloud Messaging (FCM)
- **Analytics**: Firebase Analytics

### AI/ML

- **Recommendations**: Google Gemini API or OpenAI GPT-4
- **Vision**: Google Vision API (ISBN scanning)
- **Natural Language**: For discussion prompts, summaries

### Third-Party APIs

- **Google Maps API**: Location, distance, clustering
- **Firebase Extensions**: For extended functionality

---

## 📁 FOLDER STRUCTURE

```
booxg/
├── lib/
│   ├── main.dart                          # App entry point
│   ├── config/
│   │   ├── theme/
│   │   │   ├── app_colors.dart
│   │   │   ├── app_text_styles.dart
│   │   │   └── app_theme.dart
│   │   ├── constants/
│   │   │   ├── app_constants.dart
│   │   │   ├── routes.dart
│   │   │   └── assets.dart
│   │   └── env/
│   │       └── env.dart
│   ├── core/
│   │   ├── enums/
│   │   │   ├── exchange_type.dart
│   │   │   ├── book_condition.dart
│   │   │   └── user_role.dart
│   │   ├── errors/
│   │   │   ├── exceptions.dart
│   │   │   └── failure.dart
│   │   ├── extensions/
│   │   │   ├── context_extensions.dart
│   │   │   ├── string_extensions.dart
│   │   │   └── datetime_extensions.dart
│   │   ├── utils/
│   │   │   ├── location_utils.dart
│   │   │   ├── validators.dart
│   │   │   └── formatters.dart
│   │   └── services/
│   │       ├── firebase_service.dart
│   │       ├── storage_service.dart
│   │       ├── location_service.dart
│   │       └── ai_service.dart
│   ├── data/
│   │   ├── datasources/
│   │   │   ├── remote/
│   │   │   │   ├── auth_datasource.dart
│   │   │   │   ├── book_datasource.dart
│   │   │   │   ├── user_datasource.dart
│   │   │   │   ├── chat_datasource.dart
│   │   │   │   ├── exchange_datasource.dart
│   │   │   │   └── club_datasource.dart
│   │   │   └── local/
│   │   │       ├── shared_preferences_helper.dart
│   │   │       └── local_cache.dart
│   │   ├── models/
│   │   │   ├── user/
│   │   │   │   ├── user_model.dart
│   │   │   │   └── user_profile_model.dart
│   │   │   ├── book/
│   │   │   │   ├── book_model.dart
│   │   │   │   ├── book_listing_model.dart
│   │   │   │   └── book_review_model.dart
│   │   │   ├── exchange/
│   │   │   │   ├── exchange_model.dart
│   │   │   │   └── exchange_request_model.dart
│   │   │   ├── chat/
│   │   │   │   ├── message_model.dart
│   │   │   │   └── conversation_model.dart
│   │   │   ├── club/
│   │   │   │   ├── club_model.dart
│   │   │   │   └── club_event_model.dart
│   │   │   ├── wishlist/
│   │   │   │   └── wishlist_item_model.dart
│   │   │   ├── notification/
│   │   │   │   └── notification_model.dart
│   │   │   └── common/
│   │   │       ├── location_model.dart
│   │   │       └── rating_model.dart
│   │   └── repositories/
│   │       ├── auth_repository.dart
│   │       ├── book_repository.dart
│   │       ├── user_repository.dart
│   │       ├── exchange_repository.dart
│   │       ├── chat_repository.dart
│   │       ├── club_repository.dart
│   │       └── wishlist_repository.dart
│   ├── domain/
│   │   ├── entities/
│   │   │   └── (entity definitions)
│   │   ├── repositories/
│   │   │   └── (abstract repositories)
│   │   └── usecases/
│   │       ├── auth/
│   │       ├── book/
│   │       ├── user/
│   │       └── ...
│   ├── presentation/
│   │   ├── providers/
│   │   │   ├── auth_provider.dart
│   │   │   ├── book_provider.dart
│   │   │   ├── user_provider.dart
│   │   │   ├── location_provider.dart
│   │   │   └── ...
│   │   ├── screens/
│   │   │   ├── auth/
│   │   │   │   ├── login_screen.dart
│   │   │   │   ├── signup_screen.dart
│   │   │   │   ├── onboarding_screen.dart
│   │   │   │   └── phone_auth_screen.dart
│   │   │   ├── home/
│   │   │   │   ├── home_screen.dart
│   │   │   │   └── discovery_feed_screen.dart
│   │   │   ├── map/
│   │   │   │   └── map_discovery_screen.dart
│   │   │   ├── book/
│   │   │   │   ├── book_detail_screen.dart
│   │   │   │   ├── add_book_screen.dart
│   │   │   │   ├── edit_book_screen.dart
│   │   │   │   └── book_search_screen.dart
│   │   │   ├── exchange/
│   │   │   │   ├── exchange_request_screen.dart
│   │   │   │   └── exchange_history_screen.dart
│   │   │   ├── chat/
│   │   │   │   ├── chat_list_screen.dart
│   │   │   │   └── chat_detail_screen.dart
│   │   │   ├── profile/
│   │   │   │   ├── profile_screen.dart
│   │   │   │   ├── edit_profile_screen.dart
│   │   │   │   ├── settings_screen.dart
│   │   │   │   └── wishlist_screen.dart
│   │   │   ├── club/
│   │   │   │   ├── clubs_screen.dart
│   │   │   │   ├── club_detail_screen.dart
│   │   │   │   ├── create_club_screen.dart
│   │   │   │   └── club_discussion_screen.dart
│   │   │   └── admin/
│   │   │       ├── admin_dashboard_screen.dart
│   │   │       ├── user_management_screen.dart
│   │   │       └── reports_screen.dart
│   │   ├── widgets/
│   │   │   ├── common/
│   │   │   │   ├── app_bar.dart
│   │   │   │   ├── bottom_nav.dart
│   │   │   │   ├── loading_skeleton.dart
│   │   │   │   ├── error_widget.dart
│   │   │   │   ├── empty_state.dart
│   │   │   │   └── gradient_button.dart
│   │   │   ├── book/
│   │   │   │   ├── book_card.dart
│   │   │   │   ├── book_cover_image.dart
│   │   │   │   ├── book_grid.dart
│   │   │   │   └── book_shelf_animation.dart
│   │   │   ├── feed/
│   │   │   │   ├── feed_card.dart
│   │   │   │   ├── nearby_books_section.dart
│   │   │   │   └── trending_section.dart
│   │   │   ├── map/
│   │   │   │   ├── map_widget.dart
│   │   │   │   ├── book_marker.dart
│   │   │   │   └── cluster_marker.dart
│   │   │   ├── profile/
│   │   │   │   ├── profile_header.dart
│   │   │   │   ├── stats_card.dart
│   │   │   │   ├── badge_display.dart
│   │   │   │   └── reading_streak.dart
│   │   │   └── chat/
│   │   │       ├── message_bubble.dart
│   │   │       ├── message_input.dart
│   │   │       └── conversation_tile.dart
│   │   └── navigation/
│   │       └── app_router.dart
│   └── utils/
│       ├── logger.dart
│       └── debugger.dart
├── firebase/
│   ├── firestore.rules
│   ├── storage.rules
│   └── functions/
│       ├── package.json
│       ├── index.js
│       └── functions/
├── assets/
│   ├── images/
│   ├── icons/
│   ├── lottie/
│   └── fonts/
├── test/
│   ├── unit/
│   ├── widget/
│   └── integration/
├── pubspec.yaml
├── README.md
└── docs/
    ├── ARCHITECTURE.md
    ├── DATABASE_SCHEMA.md
    ├── API_INTEGRATION.md
    └── DEPLOYMENT.md
```

---

## 🗄️ FIRESTORE DATABASE SCHEMA

### Collections Structure

#### 1. **users**

```
users/{userId}
├── email: string
├── phoneNumber: string
├── displayName: string
├── profilePhoto: string (storage URL)
├── bio: string
├── favoriteGenres: array<string>
├── readingHabits: map
│   ├── averageHoursPerWeek: number
│   └── preferredLanguages: array<string>
├── exchangePreferences: map
│   ├── preferredExchangeTypes: array<string> [exchange, borrow, giveaway, sell]
│   └── acceptedRadius: number (km)
├── location: map
│   ├── geopoint: geopoint
│   ├── address: string
│   └── city: string
├── stats: map
│   ├── totalBooksExchanged: number
│   ├── totalBooksRead: number
│   ├── totalBooksOwned: number
│   ├── averageRating: number
│   └── ratingCount: number
├── badges: array<string> [bookworm, socialite, community_leader, etc]
├── readingStreak: number (days)
├── readerLevel: string [newbie, reader, avid_reader, book_lover, legend]
├── wishlisted: array<string> (book IDs)
├── blockedUsers: array<string>
├── reportedUsers: array<string>
├── createdAt: timestamp
├── updatedAt: timestamp
├── isVerified: boolean
├── verificationMethod: string [email, phone, manual]
└── isActive: boolean
```

#### 2. **books**

```
books/{bookId}
├── title: string
├── author: string
├── isbn: string
├── description: string
├── coverImage: string (storage URL)
├── genres: array<string>
├── language: string
├── pageCount: number
├── publishedYear: number
├── publisher: string
├── aiSummary: string
├── averageRating: number
├── totalReviews: number
├── popularityScore: number
├── trending: boolean
└── createdAt: timestamp
```

#### 3. **bookListings**

```
bookListings/{listingId}
├── bookId: string (reference)
├── ownerId: string (reference to users)
├── title: string (duplicate for indexing)
├── author: string
├── condition: string [like_new, good, fair, poor]
├── exchangeType: array<string>
├── preferredSwap: array<string> (genres/books user wants)
├── price: number (if selling)
├── description: string (condition notes)
├── coverImage: string
├── location: map
│   ├── geopoint: geopoint
│   └── address: string
├── distance: number (calculated from user)
├── ownerRating: number
├── ownerName: string
├── availability: string [available, pending, exchanged]
├── images: array<string> (additional photos)
├── createdAt: timestamp
├── updatedAt: timestamp
└── expiresAt: timestamp
```

#### 4. **exchanges**

```
exchanges/{exchangeId}
├── requesterId: string
├── responderId: string
├── requesterBookId: string
├── responderBookId: string
├── status: string [pending, accepted, declined, completed, cancelled]
├── exchangeType: string
├── meetupLocation: map
│   ├── geopoint: geopoint
│   └── address: string
├── suggestedDate: timestamp
├── confirmedDate: timestamp
├── notes: string
├── rating: map
│   ├── requesterRating: number (1-5)
│   ├── requesterReview: string
│   ├── responderRating: number
│   └── responderReview: string
├── createdAt: timestamp
├── updatedAt: timestamp
└── completedAt: timestamp
```

#### 5. **chats**

```
chats/{chatId}
├── participants: array<string> (user IDs)
├── participantDetails: map
│   ├── {userId}: {name, photo, lastRead: timestamp}
├── lastMessage: string
├── lastMessageTime: timestamp
├── lastMessageSenderId: string
├── exchangeId: string (related exchange, optional)
├── unreadCounts: map
│   ├── {userId}: number
└── createdAt: timestamp
```

#### 6. **messages**

```
chats/{chatId}/messages/{messageId}
├── senderId: string
├── text: string
├── imageUrl: string (optional)
├── messageType: string [text, image, location, book]
├── readBy: array<string>
├── createdAt: timestamp
└── updatedAt: timestamp
```

#### 7. **clubs**

```
clubs/{clubId}
├── name: string
├── description: string
├── coverImage: string
├── creatorId: string
├── adminIds: array<string>
├── members: array<string>
├── memberCount: number
├── genre: string (primary focus)
├── membershipType: string [public, private]
├── currentBook: map
│   ├── bookId: string
│   ├── title: string
│   └── author: string
├── discussionSchedule: array<map>
│   ├── startDate: timestamp
│   └── topic: string
├── about: string
├── rules: string
├── createdAt: timestamp
└── updatedAt: timestamp
```

#### 8. **wishlist**

```
wishlist/{userId}/items/{itemId}
├── bookId: string
├── title: string
├── author: string
├── coverImage: string
├── addedAt: timestamp
├── foundAt: array<map>
│   ├── listingId: string
│   ├── distance: number
│   └── timestamp: timestamp
└── notifyMe: boolean
```

#### 9. **notifications**

```
notifications/{userId}/items/{notificationId}
├── type: string [book_nearby, exchange_request, wishlist_match, chat_message, club_update, ai_recommendation]
├── title: string
├── body: string
├── data: map (contextual data)
├── relatedId: string (book, exchange, etc)
├── read: boolean
├── createdAt: timestamp
└── expiresAt: timestamp
```

#### 10. **reviews**

```
reviews/{reviewId}
├── authorId: string
├── targetUserId: string
├── exchangeId: string (context)
├── rating: number (1-5)
├── comment: string
├── aspects: map
│   ├── responsiveness: number
│   ├── honesty: number
│   └── reliability: number
├── createdAt: timestamp
└── updatedAt: timestamp
```

#### 11. **aiRecommendations**

```
aiRecommendations/{userId}/recommendations/{recId}
├── bookId: string
├── title: string
├── author: string
├── reason: string (why recommended)
├── relevanceScore: number
├── generatedAt: timestamp
└── expiresAt: timestamp
```

---

## 🔐 SECURITY RULES (Firestore)

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can read/write their own profile
    match /users/{userId} {
      allow read: if request.auth.uid == userId || isPublicView();
      allow write: if request.auth.uid == userId;
      allow update: if request.auth.uid == userId;
      allow delete: if request.auth.uid == userId;
    }

    // Books are readable by all, writable by book owner
    match /bookListings/{listingId} {
      allow read: if true;
      allow create: if request.auth.uid != null;
      allow update, delete: if request.auth.uid == resource.data.ownerId;
    }

    // Exchanges
    match /exchanges/{exchangeId} {
      allow read: if request.auth.uid in resource.data.participants;
      allow create: if request.auth.uid != null;
      allow update: if request.auth.uid in resource.data.participants;
    }

    // Chats
    match /chats/{chatId} {
      allow read: if request.auth.uid in resource.data.participants;
      match /messages/{messageId} {
        allow read: if request.auth.uid in resource.data.participants;
        allow create: if request.auth.uid == request.resource.data.senderId;
      }
    }

    // Clubs
    match /clubs/{clubId} {
      allow read: if true;
      allow create: if request.auth.uid != null;
      allow update: if request.auth.uid in resource.data.adminIds;
    }

    // Notifications
    match /notifications/{userId}/items/{notificationId} {
      allow read, write: if request.auth.uid == userId;
    }
  }
}
```

---

## 🎨 DESIGN TOKENS

### Colors

```
primary: #5C3D2E (Deep Brown)
accent: #C97B63 (Warm Coral)
secondary: #8B5E3C (Medium Brown)
background: #F8F5F0 (Off-white)
surface: #FFFFFF (White)
text: #1E1E1E (Dark)
textMuted: #7A7A7A (Gray)
success: #4CAF50
error: #F44336
warning: #FF9800
```

### Typography

```
Headings: Poppins Bold (24, 20, 16)
Body: Inter Regular (16, 14)
Captions: Inter Regular (12)
```

### Spacing Scale

```
xs: 4px
sm: 8px
md: 16px
lg: 24px
xl: 32px
xxl: 48px
```

---

## 🚀 IMPLEMENTATION PHASES

### Phase 1: Foundation (Weeks 1-2)

- ✅ Project setup & Flutter scaffolding
- ✅ Theme & design system
- ✅ Authentication (Email/Google)
- ✅ Navigation structure
- ✅ Basic user profile

### Phase 2: Core Features (Weeks 3-4)

- ✅ Book listing system
- ✅ Home feed UI
- ✅ Firestore integration
- ✅ Location services
- ✅ Book detail screen

### Phase 3: Social & Discovery (Weeks 5-6)

- ✅ Map discovery
- ✅ Chat system
- ✅ Exchange requests
- ✅ Wishlist functionality

### Phase 4: Advanced Features (Weeks 7-8)

- ✅ AI recommendations
- ✅ Book clubs
- ✅ Analytics & gamification
- ✅ Notifications

### Phase 5: Polish & Launch (Weeks 9-10)

- ✅ Testing & QA
- ✅ Performance optimization
- ✅ Admin dashboard
- ✅ Deployment

---

## 📝 NEXT STEPS

1. Initialize Flutter project
2. Configure Firebase
3. Set up theme system
4. Implement authentication
5. Build home feed UI
6. Integrate Firestore
7. Continue with features...
