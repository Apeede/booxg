import 'package:flutter/foundation.dart';

import '../../../core/enums/app_enums.dart';
import '../../../core/utils/serialization_utils.dart';

class UserModel {
  final String id;
  final String email;
  final String? phoneNumber;
  final String displayName;
  final String? profilePhoto;
  final String? bio;
  final List<String> favoriteGenres;
  final Map<String, dynamic> readingHabits;
  final Map<String, dynamic> exchangePreferences;
  final Map<String, dynamic> location;
  final Map<String, dynamic> stats;
  final List<String> badges;
  final int readingStreak;
  final ReaderLevel readerLevel;
  final List<String> wishlisted;
  final List<String> blockedUsers;
  final List<String> reportedUsers;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isVerified;
  final String verificationMethod;
  final bool isActive;
  final bool hasCompletedOnboarding;

  UserModel({
    required this.id,
    required this.email,
    this.phoneNumber,
    required this.displayName,
    this.profilePhoto,
    this.bio,
    required this.favoriteGenres,
    required this.readingHabits,
    required this.exchangePreferences,
    required this.location,
    required this.stats,
    required this.badges,
    required this.readingStreak,
    required this.readerLevel,
    required this.wishlisted,
    required this.blockedUsers,
    required this.reportedUsers,
    required this.createdAt,
    required this.updatedAt,
    required this.isVerified,
    required this.verificationMethod,
    required this.isActive,
    required this.hasCompletedOnboarding,
  });

  /// Create copy with modifications
  UserModel copyWith({
    String? id,
    String? email,
    String? phoneNumber,
    String? displayName,
    String? profilePhoto,
    String? bio,
    List<String>? favoriteGenres,
    Map<String, dynamic>? readingHabits,
    Map<String, dynamic>? exchangePreferences,
    Map<String, dynamic>? location,
    Map<String, dynamic>? stats,
    List<String>? badges,
    int? readingStreak,
    ReaderLevel? readerLevel,
    List<String>? wishlisted,
    List<String>? blockedUsers,
    List<String>? reportedUsers,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isVerified,
    String? verificationMethod,
    bool? isActive,
    bool? hasCompletedOnboarding,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      displayName: displayName ?? this.displayName,
      profilePhoto: profilePhoto ?? this.profilePhoto,
      bio: bio ?? this.bio,
      favoriteGenres: favoriteGenres ?? this.favoriteGenres,
      readingHabits: readingHabits ?? this.readingHabits,
      exchangePreferences: exchangePreferences ?? this.exchangePreferences,
      location: location ?? this.location,
      stats: stats ?? this.stats,
      badges: badges ?? this.badges,
      readingStreak: readingStreak ?? this.readingStreak,
      readerLevel: readerLevel ?? this.readerLevel,
      wishlisted: wishlisted ?? this.wishlisted,
      blockedUsers: blockedUsers ?? this.blockedUsers,
      reportedUsers: reportedUsers ?? this.reportedUsers,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isVerified: isVerified ?? this.isVerified,
      verificationMethod: verificationMethod ?? this.verificationMethod,
      isActive: isActive ?? this.isActive,
      hasCompletedOnboarding:
          hasCompletedOnboarding ?? this.hasCompletedOnboarding,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'phoneNumber': phoneNumber,
      'displayName': displayName,
      'profilePhoto': profilePhoto,
      'bio': bio,
      'favoriteGenres': favoriteGenres,
      'readingHabits': readingHabits,
      'exchangePreferences': exchangePreferences,
      'location': location,
      'stats': stats,
      'badges': badges,
      'readingStreak': readingStreak,
      'readerLevel': readerLevel.name,
      'wishlisted': wishlisted,
      'blockedUsers': blockedUsers,
      'reportedUsers': reportedUsers,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'isVerified': isVerified,
      'verificationMethod': verificationMethod,
      'isActive': isActive,
      'hasCompletedOnboarding': hasCompletedOnboarding,
    };
  }

  /// Create from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      phoneNumber: json['phoneNumber'] as String?,
      displayName: json['displayName'] as String,
      profilePhoto: json['profilePhoto'] as String?,
      bio: json['bio'] as String?,
      favoriteGenres: SerializationUtils.stringListFromJson(
        json['favoriteGenres'],
      ),
      readingHabits: SerializationUtils.mapFromJson(json['readingHabits']),
      exchangePreferences: SerializationUtils.mapFromJson(
        json['exchangePreferences'],
      ),
      location: SerializationUtils.mapFromJson(json['location']),
      stats: SerializationUtils.mapFromJson(json['stats']),
      badges: SerializationUtils.stringListFromJson(json['badges']),
      readingStreak: SerializationUtils.intFromJson(json['readingStreak']),
      readerLevel: ReaderLevel.values.byName(
        json['readerLevel'] as String? ?? 'newbie',
      ),
      wishlisted: SerializationUtils.stringListFromJson(json['wishlisted']),
      blockedUsers: SerializationUtils.stringListFromJson(
        json['blockedUsers'],
      ),
      reportedUsers: SerializationUtils.stringListFromJson(
        json['reportedUsers'],
      ),
      createdAt: SerializationUtils.dateTimeFromJson(json['createdAt']),
      updatedAt: SerializationUtils.dateTimeFromJson(json['updatedAt']),
      isVerified: json['isVerified'] as bool? ?? false,
      verificationMethod: json['verificationMethod'] as String? ?? 'email',
      isActive: json['isActive'] as bool? ?? true,
      hasCompletedOnboarding:
          json['hasCompletedOnboarding'] as bool? ?? false,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          email == other.email;

  @override
  int get hashCode => id.hashCode ^ email.hashCode;

  @override
  String toString() => 'UserModel(id: $id, displayName: $displayName)';
}
