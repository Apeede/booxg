import '../../../core/utils/serialization_utils.dart';

class BookModel {
  final String id;
  final String title;
  final String author;
  final String? isbn;
  final String? description;
  final String? coverImage;
  final List<String> genres;
  final String? language;
  final int? pageCount;
  final int? publishedYear;
  final String? publisher;
  final String? aiSummary;
  final double averageRating;
  final int totalReviews;
  final double popularityScore;
  final bool isTrending;
  final DateTime createdAt;

  BookModel({
    required this.id,
    required this.title,
    required this.author,
    this.isbn,
    this.description,
    this.coverImage,
    required this.genres,
    this.language,
    this.pageCount,
    this.publishedYear,
    this.publisher,
    this.aiSummary,
    required this.averageRating,
    required this.totalReviews,
    required this.popularityScore,
    required this.isTrending,
    required this.createdAt,
  });

  /// Create copy with modifications
  BookModel copyWith({
    String? id,
    String? title,
    String? author,
    String? isbn,
    String? description,
    String? coverImage,
    List<String>? genres,
    String? language,
    int? pageCount,
    int? publishedYear,
    String? publisher,
    String? aiSummary,
    double? averageRating,
    int? totalReviews,
    double? popularityScore,
    bool? isTrending,
    DateTime? createdAt,
  }) {
    return BookModel(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      isbn: isbn ?? this.isbn,
      description: description ?? this.description,
      coverImage: coverImage ?? this.coverImage,
      genres: genres ?? this.genres,
      language: language ?? this.language,
      pageCount: pageCount ?? this.pageCount,
      publishedYear: publishedYear ?? this.publishedYear,
      publisher: publisher ?? this.publisher,
      aiSummary: aiSummary ?? this.aiSummary,
      averageRating: averageRating ?? this.averageRating,
      totalReviews: totalReviews ?? this.totalReviews,
      popularityScore: popularityScore ?? this.popularityScore,
      isTrending: isTrending ?? this.isTrending,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'isbn': isbn,
      'description': description,
      'coverImage': coverImage,
      'genres': genres,
      'language': language,
      'pageCount': pageCount,
      'publishedYear': publishedYear,
      'publisher': publisher,
      'aiSummary': aiSummary,
      'averageRating': averageRating,
      'totalReviews': totalReviews,
      'popularityScore': popularityScore,
      'isTrending': isTrending,
      'createdAt': createdAt,
    };
  }

  /// Create from JSON
  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: json['id'] as String,
      title: json['title'] as String,
      author: json['author'] as String,
      isbn: json['isbn'] as String?,
      description: json['description'] as String?,
      coverImage: json['coverImage'] as String?,
      genres: SerializationUtils.stringListFromJson(json['genres']),
      language: json['language'] as String?,
      pageCount: json['pageCount'] as int?,
      publishedYear: json['publishedYear'] as int?,
      publisher: json['publisher'] as String?,
      aiSummary: json['aiSummary'] as String?,
      averageRating: SerializationUtils.doubleFromJson(json['averageRating']),
      totalReviews: SerializationUtils.intFromJson(json['totalReviews']),
      popularityScore: SerializationUtils.doubleFromJson(
        json['popularityScore'],
      ),
      isTrending: json['isTrending'] as bool? ?? false,
      createdAt: SerializationUtils.dateTimeFromJson(json['createdAt']),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BookModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          title == other.title;

  @override
  int get hashCode => id.hashCode ^ title.hashCode;

  @override
  String toString() => 'BookModel(id: $id, title: $title, author: $author)';
}
