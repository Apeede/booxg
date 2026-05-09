class WishlistItemModel {
  final String id;
  final String userId;
  final String bookId;
  final String title;
  final String author;
  final String? coverImage;
  final DateTime addedAt;
  final List<Map<String, dynamic>> foundAt; // List of nearby listings
  final bool notifyMe;

  WishlistItemModel({
    required this.id,
    required this.userId,
    required this.bookId,
    required this.title,
    required this.author,
    this.coverImage,
    required this.addedAt,
    required this.foundAt,
    required this.notifyMe,
  });

  /// Check if book is found nearby
  bool get isFound => foundAt.isNotEmpty;

  /// Get closest listing distance
  double? get closestDistance {
    if (foundAt.isEmpty) return null;
    return (foundAt.first['distance'] as num?)?.toDouble();
  }

  /// Create copy with modifications
  WishlistItemModel copyWith({
    String? id,
    String? userId,
    String? bookId,
    String? title,
    String? author,
    String? coverImage,
    DateTime? addedAt,
    List<Map<String, dynamic>>? foundAt,
    bool? notifyMe,
  }) {
    return WishlistItemModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      bookId: bookId ?? this.bookId,
      title: title ?? this.title,
      author: author ?? this.author,
      coverImage: coverImage ?? this.coverImage,
      addedAt: addedAt ?? this.addedAt,
      foundAt: foundAt ?? this.foundAt,
      notifyMe: notifyMe ?? this.notifyMe,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'bookId': bookId,
      'title': title,
      'author': author,
      'coverImage': coverImage,
      'addedAt': addedAt.toIso8601String(),
      'foundAt': foundAt,
      'notifyMe': notifyMe,
    };
  }

  /// Create from JSON
  factory WishlistItemModel.fromJson(Map<String, dynamic> json) {
    return WishlistItemModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      bookId: json['bookId'] as String,
      title: json['title'] as String,
      author: json['author'] as String,
      coverImage: json['coverImage'] as String?,
      addedAt: DateTime.parse(json['addedAt'] as String),
      foundAt: List<Map<String, dynamic>>.from(
        (json['foundAt'] as List?)?.cast<Map<String, dynamic>>() ?? [],
      ),
      notifyMe: json['notifyMe'] as bool? ?? false,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WishlistItemModel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'WishlistItemModel(id: $id, title: $title)';
}
