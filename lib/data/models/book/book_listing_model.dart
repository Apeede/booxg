import '../../../core/utils/serialization_utils.dart';
import '../../../core/enums/app_enums.dart';

class BookListingModel {
  final String id;
  final String bookId;
  final String ownerId;
  final String title;
  final String author;
  final List<String> genres;
  final String? language;
  final String? isbn;
  final BookCondition condition;
  final List<ExchangeType> exchangeTypes;
  final List<String> preferredSwap;
  final double? price;
  final String? description;
  final String coverImage;
  final Map<String, dynamic> location;
  final double distance;
  final double ownerRating;
  final String ownerName;
  final String? ownerPhoto;
  final String availability;
  final List<String> images;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? expiresAt;

  BookListingModel({
    required this.id,
    required this.bookId,
    required this.ownerId,
    required this.title,
    required this.author,
    required this.genres,
    this.language,
    this.isbn,
    required this.condition,
    required this.exchangeTypes,
    required this.preferredSwap,
    this.price,
    this.description,
    required this.coverImage,
    required this.location,
    required this.distance,
    required this.ownerRating,
    required this.ownerName,
    this.ownerPhoto,
    required this.availability,
    required this.images,
    required this.createdAt,
    required this.updatedAt,
    this.expiresAt,
  });

  /// Check if listing is available
  bool get isAvailable => availability == 'available';

  /// Check if listing is expired
  bool get isExpired => expiresAt != null && DateTime.now().isAfter(expiresAt!);

  /// Create copy with modifications
  BookListingModel copyWith({
    String? id,
    String? bookId,
    String? ownerId,
    String? title,
    String? author,
    List<String>? genres,
    String? language,
    String? isbn,
    BookCondition? condition,
    List<ExchangeType>? exchangeTypes,
    List<String>? preferredSwap,
    double? price,
    String? description,
    String? coverImage,
    Map<String, dynamic>? location,
    double? distance,
    double? ownerRating,
    String? ownerName,
    String? ownerPhoto,
    String? availability,
    List<String>? images,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? expiresAt,
  }) {
    return BookListingModel(
      id: id ?? this.id,
      bookId: bookId ?? this.bookId,
      ownerId: ownerId ?? this.ownerId,
      title: title ?? this.title,
      author: author ?? this.author,
      genres: genres ?? this.genres,
      language: language ?? this.language,
      isbn: isbn ?? this.isbn,
      condition: condition ?? this.condition,
      exchangeTypes: exchangeTypes ?? this.exchangeTypes,
      preferredSwap: preferredSwap ?? this.preferredSwap,
      price: price ?? this.price,
      description: description ?? this.description,
      coverImage: coverImage ?? this.coverImage,
      location: location ?? this.location,
      distance: distance ?? this.distance,
      ownerRating: ownerRating ?? this.ownerRating,
      ownerName: ownerName ?? this.ownerName,
      ownerPhoto: ownerPhoto ?? this.ownerPhoto,
      availability: availability ?? this.availability,
      images: images ?? this.images,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bookId': bookId,
      'ownerId': ownerId,
      'title': title,
      'author': author,
      'genres': genres,
      'language': language,
      'isbn': isbn,
      'condition': condition.name,
      'exchangeTypes': exchangeTypes.map((e) => e.name).toList(),
      'preferredSwap': preferredSwap,
      'price': price,
      'description': description,
      'coverImage': coverImage,
      'location': location,
      'distance': distance,
      'ownerRating': ownerRating,
      'ownerName': ownerName,
      'ownerPhoto': ownerPhoto,
      'availability': availability,
      'images': images,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'expiresAt': expiresAt,
    };
  }

  /// Create from JSON
  factory BookListingModel.fromJson(Map<String, dynamic> json) {
    return BookListingModel(
      id: json['id'] as String,
      bookId: json['bookId'] as String,
      ownerId: json['ownerId'] as String,
      title: json['title'] as String,
      author: json['author'] as String,
      genres: SerializationUtils.stringListFromJson(json['genres']),
      language: json['language'] as String?,
      isbn: json['isbn'] as String?,
      condition: BookCondition.values.byName(json['condition'] as String),
      exchangeTypes:
          (json['exchangeTypes'] as List?)
              ?.map((e) => ExchangeType.values.byName(e as String))
              .toList() ??
          [],
      preferredSwap: SerializationUtils.stringListFromJson(
        json['preferredSwap'],
      ),
      price: SerializationUtils.doubleFromJson(
        json['price'],
        fallback: double.nan,
      ).isNaN
          ? null
          : SerializationUtils.doubleFromJson(json['price']),
      description: json['description'] as String?,
      coverImage: json['coverImage'] as String,
      location: SerializationUtils.mapFromJson(json['location']),
      distance: SerializationUtils.doubleFromJson(json['distance']),
      ownerRating: SerializationUtils.doubleFromJson(json['ownerRating']),
      ownerName: json['ownerName'] as String,
      ownerPhoto: json['ownerPhoto'] as String?,
      availability: json['availability'] as String? ?? 'available',
      images: SerializationUtils.stringListFromJson(json['images']),
      createdAt: SerializationUtils.dateTimeFromJson(json['createdAt']),
      updatedAt: SerializationUtils.dateTimeFromJson(json['updatedAt']),
      expiresAt: json['expiresAt'] == null
          ? null
          : SerializationUtils.dateTimeFromJson(json['expiresAt']),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BookListingModel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() =>
      'BookListingModel(id: $id, title: $title, distance: $distance km)';
}
