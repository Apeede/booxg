class ConversationModel {
  final String id;
  final List<String> participants;
  final Map<String, dynamic> participantDetails;
  final String lastMessage;
  final DateTime lastMessageTime;
  final String lastMessageSenderId;
  final String? exchangeId;
  final Map<String, int> unreadCounts;
  final DateTime createdAt;

  ConversationModel({
    required this.id,
    required this.participants,
    required this.participantDetails,
    required this.lastMessage,
    required this.lastMessageTime,
    required this.lastMessageSenderId,
    this.exchangeId,
    required this.unreadCounts,
    required this.createdAt,
  });

  /// Get unread count for a user
  int getUnreadCount(String userId) => unreadCounts[userId] ?? 0;

  /// Get participant info
  Map<String, dynamic>? getParticipantInfo(String userId) {
    return participantDetails[userId] as Map<String, dynamic>?;
  }

  /// Get other participant ID (for 1-on-1 chats)
  String? getOtherParticipant(String currentUserId) {
    final others = participants.where((p) => p != currentUserId).toList();
    return others.isNotEmpty ? others.first : null;
  }

  /// Create copy with modifications
  ConversationModel copyWith({
    String? id,
    List<String>? participants,
    Map<String, dynamic>? participantDetails,
    String? lastMessage,
    DateTime? lastMessageTime,
    String? lastMessageSenderId,
    String? exchangeId,
    Map<String, int>? unreadCounts,
    DateTime? createdAt,
  }) {
    return ConversationModel(
      id: id ?? this.id,
      participants: participants ?? this.participants,
      participantDetails: participantDetails ?? this.participantDetails,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      lastMessageSenderId: lastMessageSenderId ?? this.lastMessageSenderId,
      exchangeId: exchangeId ?? this.exchangeId,
      unreadCounts: unreadCounts ?? this.unreadCounts,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'participants': participants,
      'participantDetails': participantDetails,
      'lastMessage': lastMessage,
      'lastMessageTime': lastMessageTime.toIso8601String(),
      'lastMessageSenderId': lastMessageSenderId,
      'exchangeId': exchangeId,
      'unreadCounts': unreadCounts,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Create from JSON
  factory ConversationModel.fromJson(Map<String, dynamic> json) {
    return ConversationModel(
      id: json['id'] as String,
      participants: List<String>.from(json['participants'] as List),
      participantDetails:
          json['participantDetails'] as Map<String, dynamic>? ?? {},
      lastMessage: json['lastMessage'] as String,
      lastMessageTime: DateTime.parse(json['lastMessageTime'] as String),
      lastMessageSenderId: json['lastMessageSenderId'] as String,
      exchangeId: json['exchangeId'] as String?,
      unreadCounts: Map<String, int>.from(
        (json['unreadCounts'] as Map?)?.map(
              (k, v) => MapEntry(k as String, (v as num).toInt()),
            ) ??
            {},
      ),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ConversationModel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() =>
      'ConversationModel(id: $id, participants: $participants)';
}
