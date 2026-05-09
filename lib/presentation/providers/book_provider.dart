import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import 'package:geolocator/geolocator.dart';

import '../../core/enums/app_enums.dart';
import '../../core/services/storage_service.dart';
import '../../core/utils/serialization_utils.dart';
import '../../data/datasources/remote/book_remote_datasource.dart';
import '../../data/models/book/book_listing_model.dart';
import '../../data/models/book/book_model.dart';
import '../../data/repositories/book_repository.dart';
import 'auth_provider.dart';
import 'user_provider.dart';

final firebaseStorageProvider = Provider<FirebaseStorage>((ref) {
  return FirebaseStorage.instance;
});

final storageServiceProvider = Provider<StorageService>((ref) {
  return StorageService(storage: ref.watch(firebaseStorageProvider));
});

final bookRemoteDataSourceProvider = Provider<BookRemoteDataSource>((ref) {
  return BookRemoteDataSource(ref.watch(firestoreProvider));
});

final bookRepositoryProvider = Provider<BookRepository>((ref) {
  return BookRepository(ref.watch(bookRemoteDataSourceProvider));
});

final discoverableListingsProvider = StreamProvider<List<BookListingModel>>((
  ref,
) {
  return ref.watch(bookRepositoryProvider).watchDiscoverableListings(limit: 48);
});

final discoveryFeedProvider = StreamProvider<DiscoveryFeed>((ref) {
  final user = ref.watch(currentAppUserProvider).asData?.value;
  return ref.watch(bookRepositoryProvider).watchDiscoverableListings(
    limit: 48,
  ).map((listings) => DiscoveryFeed.fromListings(listings, user: user));
});

final listingDetailsProvider =
    StreamProvider.family<BookListingModel?, String>((ref, listingId) {
      return ref.watch(bookRepositoryProvider).watchListing(listingId);
    });

final userListingsProvider = StreamProvider<List<BookListingModel>>((ref) {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) {
    return Stream.value(const []);
  }

  return ref.watch(bookRepositoryProvider).watchUserListings(userId);
});

final addBookControllerProvider =
    StateNotifierProvider<AddBookController, AddBookState>((ref) {
      return AddBookController(ref);
    });

class DiscoveryFeed {
  final List<BookListingModel> nearby;
  final List<BookListingModel> trending;
  final List<BookListingModel> recommended;
  final List<BookListingModel> fresh;

  const DiscoveryFeed({
    required this.nearby,
    required this.trending,
    required this.recommended,
    required this.fresh,
  });

  factory DiscoveryFeed.fromListings(
    List<BookListingModel> listings, {
    required dynamic user,
  }) {
    final sortedByDistance = [...listings]
      ..sort(
        (a, b) => _distanceForListing(a, user).compareTo(
          _distanceForListing(b, user),
        ),
      );

    final trending = [...listings]
      ..sort((a, b) => _trendingScore(b).compareTo(_trendingScore(a)));

    final recommended = [...listings]
      ..sort(
        (a, b) => _recommendationScore(
          b,
          user?.favoriteGenres ?? const <String>[],
        ).compareTo(
          _recommendationScore(a, user?.favoriteGenres ?? const <String>[]),
        ),
      );

    return DiscoveryFeed(
      nearby: sortedByDistance.take(8).toList(),
      trending: trending.take(8).toList(),
      recommended: recommended.take(8).toList(),
      fresh: listings.take(8).toList(),
    );
  }

  static double _distanceForListing(BookListingModel listing, dynamic user) {
    final location = user?.location as Map<String, dynamic>? ?? const {};
    final userLatitude = SerializationUtils.doubleFromJson(
      location['latitude'],
      fallback: double.nan,
    );
    final userLongitude = SerializationUtils.doubleFromJson(
      location['longitude'],
      fallback: double.nan,
    );
    final listingLatitude = SerializationUtils.doubleFromJson(
      listing.location['latitude'],
      fallback: double.nan,
    );
    final listingLongitude = SerializationUtils.doubleFromJson(
      listing.location['longitude'],
      fallback: double.nan,
    );

    if (userLatitude.isNaN ||
        userLongitude.isNaN ||
        listingLatitude.isNaN ||
        listingLongitude.isNaN) {
      return listing.distance == 0 ? 999 : listing.distance;
    }

    return Geolocator.distanceBetween(
          userLatitude,
          userLongitude,
          listingLatitude,
          listingLongitude,
        ) /
        1000;
  }

  static double _trendingScore(BookListingModel listing) {
    return (listing.ownerRating * 1.5) +
        listing.exchangeTypes.length +
        (listing.createdAt.isAfter(
              DateTime.now().subtract(const Duration(days: 7)),
            )
            ? 1.5
            : 0);
  }

  static double _recommendationScore(
    BookListingModel listing,
    List<String> favoriteGenres,
  ) {
    final normalizedFavorites = favoriteGenres
        .map((genre) => genre.toLowerCase())
        .toSet();
    final sharedGenres = listing.genres
        .where((genre) => normalizedFavorites.contains(genre.toLowerCase()))
        .length;

    return sharedGenres * 3 + listing.ownerRating;
  }
}

class AddBookState {
  final XFile? coverImage;
  final bool isSubmitting;
  final String? error;

  const AddBookState({
    this.coverImage,
    this.isSubmitting = false,
    this.error,
  });

  AddBookState copyWith({
    XFile? coverImage,
    bool clearCover = false,
    bool? isSubmitting,
    String? error,
    bool clearError = false,
  }) {
    return AddBookState(
      coverImage: clearCover ? null : (coverImage ?? this.coverImage),
      isSubmitting: isSubmitting ?? this.isSubmitting,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class AddBookController extends StateNotifier<AddBookState> {
  final Ref _ref;
  final ImagePicker _imagePicker = ImagePicker();
  final Uuid _uuid = const Uuid();

  AddBookController(this._ref) : super(const AddBookState());

  Future<void> pickCoverImage() async {
    final file = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 86,
      maxWidth: 1600,
    );

    if (file != null) {
      state = state.copyWith(
        coverImage: file,
        clearError: true,
      );
    }
  }

  void removeCoverImage() {
    state = state.copyWith(clearCover: true);
  }

  Future<String?> submitListing({
    required String title,
    required String author,
    required String description,
    required String? isbn,
    required List<String> genres,
    required String language,
    required BookCondition condition,
    required List<ExchangeType> exchangeTypes,
    required String preferredSwap,
    required String? priceText,
  }) async {
    final authUser = _ref.read(currentUserProvider).asData?.value;
    final appUser = _ref.read(currentAppUserProvider).asData?.value;

    if (authUser == null || appUser == null) {
      state = state.copyWith(
        error: 'Sign in and complete onboarding before listing books.',
      );
      return null;
    }

    if (state.coverImage == null) {
      state = state.copyWith(error: 'Add a cover image to continue.');
      return null;
    }

    state = state.copyWith(isSubmitting: true, clearError: true);

    try {
      final listingId = _uuid.v4();
      final bookId = _uuid.v4();
      final now = DateTime.now();
      final coverUrl = await _ref.read(storageServiceProvider).uploadListingImage(
        ownerId: authUser.uid,
        listingId: listingId,
        file: state.coverImage!,
      );

      final book = BookModel(
        id: bookId,
        title: title.trim(),
        author: author.trim(),
        isbn: isbn?.trim().isEmpty ?? true ? null : isbn?.trim(),
        description: description.trim().isEmpty ? null : description.trim(),
        coverImage: coverUrl,
        genres: genres,
        language: language.trim().isEmpty ? null : language.trim(),
        pageCount: null,
        publishedYear: null,
        publisher: null,
        aiSummary: null,
        averageRating: 0,
        totalReviews: 0,
        popularityScore: 0,
        isTrending: false,
        createdAt: now,
      );

      final listing = BookListingModel(
        id: listingId,
        bookId: bookId,
        ownerId: authUser.uid,
        title: title.trim(),
        author: author.trim(),
        genres: genres,
        language: language.trim().isEmpty ? null : language.trim(),
        isbn: isbn?.trim().isEmpty ?? true ? null : isbn?.trim(),
        condition: condition,
        exchangeTypes: exchangeTypes,
        preferredSwap: _splitCsv(preferredSwap),
        price: exchangeTypes.contains(ExchangeType.sell)
            ? double.tryParse(priceText ?? '')
            : null,
        description: description.trim().isEmpty ? null : description.trim(),
        coverImage: coverUrl,
        location: appUser.location,
        distance: 0,
        ownerRating: SerializationUtils.doubleFromJson(
          appUser.stats['averageRating'],
          fallback: 5,
        ),
        ownerName: appUser.displayName,
        ownerPhoto: appUser.profilePhoto,
        availability: 'available',
        images: [coverUrl],
        createdAt: now,
        updatedAt: now,
        expiresAt: null,
      );

      await _ref.read(bookRepositoryProvider).createBookAndListing(
        book: book,
        listing: listing,
      );

      state = const AddBookState();
      return listingId;
    } catch (error) {
      state = state.copyWith(
        isSubmitting: false,
        error: error.toString(),
      );
      return null;
    }
  }

  List<String> _splitCsv(String value) {
    return value
        .split(',')
        .map((entry) => entry.trim())
        .where((entry) => entry.isNotEmpty)
        .toList();
  }
}
