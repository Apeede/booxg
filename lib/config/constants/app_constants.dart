// Spacing constants
class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}

// Border radius constants
class AppRadius {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double full = 999.0; // Large radius for pills
}

// Animation durations
class AppDuration {
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration slower = Duration(milliseconds: 800);
}

// App limits
class AppLimits {
  static const int maxBioLength = 150;
  static const int maxBookTitleLength = 200;
  static const int maxDescriptionLength = 1000;
  static const int maxListingDistance = 100; // km
  static const int defaultListingDistance = 50; // km
  static const int maxChatMessageLength = 5000;
  static const int maxClubMemberCount = 1000;
}

// API endpoints
class AppApiConstants {
  static const String baseUrl = 'https://api.booxg.com';
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}

// Firebase constants
class FirebaseConstants {
  static const String usersCollection = 'users';
  static const String booksCollection = 'books';
  static const String bookListingsCollection = 'bookListings';
  static const String exchangesCollection = 'exchanges';
  static const String chatsCollection = 'chats';
  static const String messagesSubcollection = 'messages';
  static const String clubsCollection = 'clubs';
  static const String wishlistSubcollection = 'wishlist';
  static const String notificationsSubcollection = 'notifications';
  static const String reviewsCollection = 'reviews';
  static const String aiRecommendationsSubcollection = 'recommendations';
}

// Asset paths
class AppAssets {
  static const String iconsPath = 'assets/icons/';
  static const String imagesPath = 'assets/images/';
  static const String lottiePath = 'assets/lottie/';

  // Icons
  static const String icHome = '${iconsPath}ic_home.svg';
  static const String icMap = '${iconsPath}ic_map.svg';
  static const String icChat = '${iconsPath}ic_chat.svg';
  static const String icProfile = '${iconsPath}ic_profile.svg';
  static const String icSearch = '${iconsPath}ic_search.svg';
  static const String icFilter = '${iconsPath}ic_filter.svg';
  static const String icBook = '${iconsPath}ic_book.svg';
  static const String icStar = '${iconsPath}ic_star.svg';
  static const String icHeart = '${iconsPath}ic_heart.svg';
  static const String icShare = '${iconsPath}ic_share.svg';

  // Images
  static const String imgPlaceholder = '${imagesPath}img_placeholder.png';
  static const String imgBookCover = '${imagesPath}img_book_cover.png';

  // Lottie
  static const String lotLoadingBooks = '${lottiePath}loading_books.json';
  static const String lotEmptyState = '${lottiePath}empty_state.json';
}

// Validation patterns
class ValidationPatterns {
  static const String emailPattern = r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+';
  static const String phonePattern =
      r'^[+]?[(]?[0-9]{3}[)]?[-\s.]?[0-9]{3}[-\s.]?[0-9]{4,6}';
  static const String isbnPattern =
      r'^(?:ISBN(?:-1[03])?:? )?(?=[0-9X]{10}$|(?=(?:[0-9]+[- ]){3})[- 0-9X]{13}$|97[89][0-9]{10}$|(?=(?:[0-9]+[- ]){4})[- 0-9]{17}$)(?:97[89][- ]?)?[0-9]{1,5}[- ]?[0-9]+[- ]?[0-9]+[- ]?[0-9X]';
}

// Platform info
class PlatformConstants {
  static const String appName = 'BooXG';
  static const String appVersion = '1.0.0';
  static const String packageName = 'com.booxg.app';
  static const int buildNumber = 1;
}
