enum ExchangeType {
  exchange,
  borrow,
  giveaway,
  sell;

  String get displayName {
    switch (this) {
      case ExchangeType.exchange:
        return 'Exchange';
      case ExchangeType.borrow:
        return 'Borrow';
      case ExchangeType.giveaway:
        return 'Giveaway';
      case ExchangeType.sell:
        return 'Sell';
    }
  }

  String get description {
    switch (this) {
      case ExchangeType.exchange:
        return 'Trade with another book';
      case ExchangeType.borrow:
        return 'Temporarily borrow a book';
      case ExchangeType.giveaway:
        return 'Give book away for free';
      case ExchangeType.sell:
        return 'Sell the book';
    }
  }
}

enum BookCondition {
  likeNew,
  good,
  fair,
  poor;

  String get displayName {
    switch (this) {
      case BookCondition.likeNew:
        return 'Like New';
      case BookCondition.good:
        return 'Good';
      case BookCondition.fair:
        return 'Fair';
      case BookCondition.poor:
        return 'Poor';
    }
  }

  String get description {
    switch (this) {
      case BookCondition.likeNew:
        return 'Looks brand new';
      case BookCondition.good:
        return 'Minimal signs of wear';
      case BookCondition.fair:
        return 'Obviously used, still readable';
      case BookCondition.poor:
        return 'Heavy wear, still functional';
    }
  }
}

enum ReaderLevel {
  newbie,
  reader,
  avidReader,
  bookLover,
  legend;

  String get displayName {
    switch (this) {
      case ReaderLevel.newbie:
        return 'Newbie';
      case ReaderLevel.reader:
        return 'Reader';
      case ReaderLevel.avidReader:
        return 'Avid Reader';
      case ReaderLevel.bookLover:
        return 'Book Lover';
      case ReaderLevel.legend:
        return 'Legend';
    }
  }

  int get minExchanges {
    switch (this) {
      case ReaderLevel.newbie:
        return 0;
      case ReaderLevel.reader:
        return 5;
      case ReaderLevel.avidReader:
        return 15;
      case ReaderLevel.bookLover:
        return 50;
      case ReaderLevel.legend:
        return 100;
    }
  }
}

enum ExchangeStatus {
  pending,
  accepted,
  declined,
  completed,
  cancelled;

  String get displayName {
    switch (this) {
      case ExchangeStatus.pending:
        return 'Pending';
      case ExchangeStatus.accepted:
        return 'Accepted';
      case ExchangeStatus.declined:
        return 'Declined';
      case ExchangeStatus.completed:
        return 'Completed';
      case ExchangeStatus.cancelled:
        return 'Cancelled';
    }
  }
}

enum NotificationType {
  bookNearby,
  exchangeRequest,
  wishlistMatch,
  chatMessage,
  clubUpdate,
  aiRecommendation,
  systemAlert;

  String get displayName {
    switch (this) {
      case NotificationType.bookNearby:
        return 'Book Nearby';
      case NotificationType.exchangeRequest:
        return 'Exchange Request';
      case NotificationType.wishlistMatch:
        return 'Wishlist Match';
      case NotificationType.chatMessage:
        return 'New Message';
      case NotificationType.clubUpdate:
        return 'Club Update';
      case NotificationType.aiRecommendation:
        return 'Recommendation';
      case NotificationType.systemAlert:
        return 'System Alert';
    }
  }
}

enum UserRole {
  user,
  moderator,
  admin;

  String get displayName {
    switch (this) {
      case UserRole.user:
        return 'User';
      case UserRole.moderator:
        return 'Moderator';
      case UserRole.admin:
        return 'Admin';
    }
  }
}

enum MessageType {
  text,
  image,
  location,
  book,
  system;

  String get displayName {
    switch (this) {
      case MessageType.text:
        return 'Text';
      case MessageType.image:
        return 'Image';
      case MessageType.location:
        return 'Location';
      case MessageType.book:
        return 'Book';
      case MessageType.system:
        return 'System';
    }
  }
}

enum GenreCategory {
  fiction,
  nonFiction,
  romance,
  mystery,
  sciFi,
  fantasy,
  biography,
  history,
  selfHelp,
  education,
  children,
  poetry,
  drama,
  other;

  String get displayName {
    switch (this) {
      case GenreCategory.fiction:
        return 'Fiction';
      case GenreCategory.nonFiction:
        return 'Non-Fiction';
      case GenreCategory.romance:
        return 'Romance';
      case GenreCategory.mystery:
        return 'Mystery';
      case GenreCategory.sciFi:
        return 'Sci-Fi';
      case GenreCategory.fantasy:
        return 'Fantasy';
      case GenreCategory.biography:
        return 'Biography';
      case GenreCategory.history:
        return 'History';
      case GenreCategory.selfHelp:
        return 'Self Help';
      case GenreCategory.education:
        return 'Education';
      case GenreCategory.children:
        return 'Children';
      case GenreCategory.poetry:
        return 'Poetry';
      case GenreCategory.drama:
        return 'Drama';
      case GenreCategory.other:
        return 'Other';
    }
  }
}
