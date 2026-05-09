import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../config/constants/app_constants.dart';
import '../../core/enums/app_enums.dart';
import '../../core/services/location_service.dart';
import '../../data/datasources/remote/user_remote_datasource.dart';
import '../../data/models/common/location_model.dart';
import '../../data/models/user/user_model.dart';
import '../../data/repositories/user_repository.dart';
import 'auth_provider.dart';

final firestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

final locationServiceProvider = Provider<LocationService>((ref) {
  return LocationService();
});

final userRemoteDataSourceProvider = Provider<UserRemoteDataSource>((ref) {
  return UserRemoteDataSource(ref.watch(firestoreProvider));
});

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository(ref.watch(userRemoteDataSourceProvider));
});

final currentAppUserProvider = StreamProvider<UserModel?>((ref) {
  final authUser = ref.watch(currentUserProvider).asData?.value;
  if (authUser == null) {
    return Stream.value(null);
  }

  return ref.watch(userRepositoryProvider).watchUser(authUser.uid);
});

final userProfileControllerProvider =
    StateNotifierProvider<UserProfileController, UserProfileState>((ref) {
      return UserProfileController(ref);
    });

class UserProfileState {
  final bool isSaving;
  final String? error;

  const UserProfileState({
    this.isSaving = false,
    this.error,
  });

  UserProfileState copyWith({
    bool? isSaving,
    String? error,
    bool clearError = false,
  }) {
    return UserProfileState(
      isSaving: isSaving ?? this.isSaving,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class UserProfileController extends StateNotifier<UserProfileState> {
  final Ref _ref;

  UserProfileController(this._ref) : super(const UserProfileState());

  Future<LocationModel?> captureCurrentLocation() {
    return _ref.read(locationServiceProvider).requestCurrentLocation();
  }

  Future<void> completeOnboarding({
    required String displayName,
    required String bio,
    required List<String> favoriteGenres,
    required int readingHoursPerWeek,
    required List<ExchangeType> exchangeTypes,
    required String city,
    LocationModel? currentLocation,
  }) async {
    final authUser = _ref.read(currentUserProvider).asData?.value;
    if (authUser == null) {
      state = state.copyWith(error: 'You need to be signed in first.');
      return;
    }

    state = state.copyWith(isSaving: true, clearError: true);

    try {
      final repository = _ref.read(userRepositoryProvider);
      final existingUser = await repository.getUser(authUser.uid);
      final now = DateTime.now();
      final normalizedName = displayName.trim().isEmpty
          ? _fallbackDisplayName(authUser)
          : displayName.trim();

      final profile = (existingUser ?? _seedUserFromAuth(authUser)).copyWith(
        displayName: normalizedName,
        bio: bio.trim().isEmpty ? null : bio.trim(),
        favoriteGenres: favoriteGenres,
        readingHabits: {
          'hoursPerWeek': readingHoursPerWeek,
        },
        exchangePreferences: {
          'types': exchangeTypes.map((type) => type.name).toList(),
          'radiusKm': AppLimits.defaultListingDistance,
        },
        location: _buildLocationMap(city: city, currentLocation: currentLocation),
        stats: existingUser?.stats ?? const {
          'booksShared': 0,
          'exchangesCompleted': 0,
          'wishlistCount': 0,
          'averageRating': 5.0,
        },
        badges: existingUser?.badges ?? const ['Early Reader'],
        readingStreak: existingUser?.readingStreak ?? 0,
        readerLevel: existingUser?.readerLevel ?? ReaderLevel.newbie,
        wishlisted: existingUser?.wishlisted ?? const [],
        blockedUsers: existingUser?.blockedUsers ?? const [],
        reportedUsers: existingUser?.reportedUsers ?? const [],
        createdAt: existingUser?.createdAt ?? now,
        updatedAt: now,
        isVerified: authUser.emailVerified || authUser.phoneNumber != null,
        verificationMethod: authUser.phoneNumber != null ? 'phone' : 'email',
        isActive: true,
        hasCompletedOnboarding: true,
      );

      await repository.saveUser(profile);
      await _ref.read(authStateNotifierProvider.notifier).completeOnboarding();
      state = state.copyWith(isSaving: false, clearError: true);
    } catch (error) {
      state = state.copyWith(
        isSaving: false,
        error: error.toString(),
      );
    }
  }

  UserModel _seedUserFromAuth(User authUser) {
    final now = DateTime.now();
    return UserModel(
      id: authUser.uid,
      email: authUser.email ?? '',
      phoneNumber: authUser.phoneNumber,
      displayName: _fallbackDisplayName(authUser),
      profilePhoto: authUser.photoURL,
      bio: null,
      favoriteGenres: const [],
      readingHabits: const {},
      exchangePreferences: const {},
      location: const {},
      stats: const {},
      badges: const [],
      readingStreak: 0,
      readerLevel: ReaderLevel.newbie,
      wishlisted: const [],
      blockedUsers: const [],
      reportedUsers: const [],
      createdAt: now,
      updatedAt: now,
      isVerified: authUser.emailVerified || authUser.phoneNumber != null,
      verificationMethod: authUser.phoneNumber != null ? 'phone' : 'email',
      isActive: true,
      hasCompletedOnboarding: false,
    );
  }

  Map<String, dynamic> _buildLocationMap({
    required String city,
    LocationModel? currentLocation,
  }) {
    return {
      'address': currentLocation?.address ?? city.trim(),
      'city': city.trim(),
      'state': currentLocation?.state,
      'country': currentLocation?.country,
      'postalCode': currentLocation?.postalCode,
      'latitude': currentLocation?.latitude,
      'longitude': currentLocation?.longitude,
    };
  }

  String _fallbackDisplayName(User authUser) {
    if (authUser.displayName != null && authUser.displayName!.trim().isNotEmpty) {
      return authUser.displayName!.trim();
    }
    if (authUser.email != null && authUser.email!.contains('@')) {
      return authUser.email!.split('@').first;
    }
    return 'Book Neighbor';
  }
}
