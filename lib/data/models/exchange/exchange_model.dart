import '../../../core/enums/app_enums.dart';

class ExchangeModel {
  final String id;
  final String requesterId;
  final String responderId;
  final String requesterBookId;
  final String responderBookId;
  final ExchangeStatus status;
  final ExchangeType exchangeType;
  final Map<String, dynamic> meetupLocation;
  final DateTime? suggestedDate;
  final DateTime? confirmedDate;
  final String? notes;
  final Map<String, dynamic>? rating;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? completedAt;

  ExchangeModel({
    required this.id,
    required this.requesterId,
    required this.responderId,
    required this.requesterBookId,
    required this.responderBookId,
    required this.status,
    required this.exchangeType,
    required this.meetupLocation,
    this.suggestedDate,
    this.confirmedDate,
    this.notes,
    this.rating,
    required this.createdAt,
    required this.updatedAt,
    this.completedAt,
  });

  /// Check if exchange is pending
  bool get isPending => status == ExchangeStatus.pending;

  /// Check if exchange is completed
  bool get isCompleted => status == ExchangeStatus.completed;

  /// Create copy with modifications
  ExchangeModel copyWith({
    String? id,
    String? requesterId,
    String? responderId,
    String? requesterBookId,
    String? responderBookId,
    ExchangeStatus? status,
    ExchangeType? exchangeType,
    Map<String, dynamic>? meetupLocation,
    DateTime? suggestedDate,
    DateTime? confirmedDate,
    String? notes,
    Map<String, dynamic>? rating,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? completedAt,
  }) {
    return ExchangeModel(
      id: id ?? this.id,
      requesterId: requesterId ?? this.requesterId,
      responderId: responderId ?? this.responderId,
      requesterBookId: requesterBookId ?? this.requesterBookId,
      responderBookId: responderBookId ?? this.responderBookId,
      status: status ?? this.status,
      exchangeType: exchangeType ?? this.exchangeType,
      meetupLocation: meetupLocation ?? this.meetupLocation,
      suggestedDate: suggestedDate ?? this.suggestedDate,
      confirmedDate: confirmedDate ?? this.confirmedDate,
      notes: notes ?? this.notes,
      rating: rating ?? this.rating,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'requesterId': requesterId,
      'responderId': responderId,
      'requesterBookId': requesterBookId,
      'responderBookId': responderBookId,
      'status': status.name,
      'exchangeType': exchangeType.name,
      'meetupLocation': meetupLocation,
      'suggestedDate': suggestedDate?.toIso8601String(),
      'confirmedDate': confirmedDate?.toIso8601String(),
      'notes': notes,
      'rating': rating,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
    };
  }

  /// Create from JSON
  factory ExchangeModel.fromJson(Map<String, dynamic> json) {
    return ExchangeModel(
      id: json['id'] as String,
      requesterId: json['requesterId'] as String,
      responderId: json['responderId'] as String,
      requesterBookId: json['requesterBookId'] as String,
      responderBookId: json['responderBookId'] as String,
      status: ExchangeStatus.values.byName(json['status'] as String),
      exchangeType: ExchangeType.values.byName(json['exchangeType'] as String),
      meetupLocation: json['meetupLocation'] as Map<String, dynamic>? ?? {},
      suggestedDate: json['suggestedDate'] != null
          ? DateTime.parse(json['suggestedDate'] as String)
          : null,
      confirmedDate: json['confirmedDate'] != null
          ? DateTime.parse(json['confirmedDate'] as String)
          : null,
      notes: json['notes'] as String?,
      rating: json['rating'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'] as String)
          : null,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ExchangeModel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'ExchangeModel(id: $id, status: ${status.displayName})';
}
