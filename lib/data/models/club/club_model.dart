class ClubModel {
  final String id;
  final String name;
  final String description;
  final String? coverImage;
  final String creatorId;
  final List<String> adminIds;
  final List<String> members;
  final int memberCount;
  final String genre;
  final String membershipType; // 'public' or 'private'
  final Map<String, dynamic>? currentBook;
  final List<Map<String, dynamic>> discussionSchedule;
  final String? rules;
  final String? about;
  final DateTime createdAt;
  final DateTime updatedAt;

  ClubModel({
    required this.id,
    required this.name,
    required this.description,
    this.coverImage,
    required this.creatorId,
    required this.adminIds,
    required this.members,
    required this.memberCount,
    required this.genre,
    required this.membershipType,
    this.currentBook,
    required this.discussionSchedule,
    this.rules,
    this.about,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Check if user is member
  bool isMember(String userId) => members.contains(userId);

  /// Check if user is admin
  bool isAdmin(String userId) => adminIds.contains(userId);

  /// Check if user is creator
  bool isCreator(String userId) => creatorId == userId;

  /// Check if club is public
  bool get isPublic => membershipType == 'public';

  /// Create copy with modifications
  ClubModel copyWith({
    String? id,
    String? name,
    String? description,
    String? coverImage,
    String? creatorId,
    List<String>? adminIds,
    List<String>? members,
    int? memberCount,
    String? genre,
    String? membershipType,
    Map<String, dynamic>? currentBook,
    List<Map<String, dynamic>>? discussionSchedule,
    String? rules,
    String? about,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ClubModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      coverImage: coverImage ?? this.coverImage,
      creatorId: creatorId ?? this.creatorId,
      adminIds: adminIds ?? this.adminIds,
      members: members ?? this.members,
      memberCount: memberCount ?? this.memberCount,
      genre: genre ?? this.genre,
      membershipType: membershipType ?? this.membershipType,
      currentBook: currentBook ?? this.currentBook,
      discussionSchedule: discussionSchedule ?? this.discussionSchedule,
      rules: rules ?? this.rules,
      about: about ?? this.about,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'coverImage': coverImage,
      'creatorId': creatorId,
      'adminIds': adminIds,
      'members': members,
      'memberCount': memberCount,
      'genre': genre,
      'membershipType': membershipType,
      'currentBook': currentBook,
      'discussionSchedule': discussionSchedule,
      'rules': rules,
      'about': about,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  /// Create from JSON
  factory ClubModel.fromJson(Map<String, dynamic> json) {
    return ClubModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      coverImage: json['coverImage'] as String?,
      creatorId: json['creatorId'] as String,
      adminIds: List<String>.from(json['adminIds'] as List? ?? []),
      members: List<String>.from(json['members'] as List? ?? []),
      memberCount: json['memberCount'] as int? ?? 0,
      genre: json['genre'] as String,
      membershipType: json['membershipType'] as String? ?? 'public',
      currentBook: json['currentBook'] as Map<String, dynamic>?,
      discussionSchedule: List<Map<String, dynamic>>.from(
        (json['discussionSchedule'] as List?)?.cast<Map<String, dynamic>>() ??
            [],
      ),
      rules: json['rules'] as String?,
      about: json['about'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ClubModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name;

  @override
  int get hashCode => id.hashCode ^ name.hashCode;

  @override
  String toString() => 'ClubModel(id: $id, name: $name, members: $memberCount)';
}
