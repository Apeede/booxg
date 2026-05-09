extension StringExtensions on String {
  /// Capitalize first letter
  String get capitalize {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }

  /// Capitalize each word
  String get capitalizeWords {
    if (isEmpty) return this;
    return split(' ')
        .map(
          (word) =>
              word.isEmpty ? word : word[0].toUpperCase() + word.substring(1),
        )
        .join(' ');
  }

  /// Remove all whitespace
  String removeWhitespace() => replaceAll(RegExp(r'\s+'), '');

  /// Check if string is numeric
  bool get isNumeric => double.tryParse(this) != null;

  /// Check if string is email
  bool get isEmail {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(this);
  }

  /// Check if string is URL
  bool get isUrl {
    try {
      Uri.parse(this);
      return this.startsWith('http://') || this.startsWith('https://');
    } catch (e) {
      return false;
    }
  }

  /// Truncate string
  String truncate(int length, {String ellipsis = '...'}) {
    if (this.length <= length) return this;
    return substring(0, length - ellipsis.length) + ellipsis;
  }

  /// Get initials from string
  String getInitials({int limit = 2}) {
    final words = split(' ').where((word) => word.isNotEmpty).toList();
    final initials = words
        .take(limit)
        .map((word) => word[0].toUpperCase())
        .join();
    return initials;
  }

  /// Check if contains only letters
  bool get isOnlyLetters => RegExp(r'^[a-zA-Z\s]+$').hasMatch(this);

  /// Check if contains only numbers
  bool get isOnlyNumbers => RegExp(r'^[0-9]+$').hasMatch(this);

  /// Reverse string
  String reverse() => split('').reversed.join('');

  /// Check if is strong password
  bool get isStrongPassword {
    // At least 8 characters, 1 uppercase, 1 lowercase, 1 number, 1 special char
    final strongRegex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
    );
    return strongRegex.hasMatch(this);
  }

  /// Convert to bool
  bool toBool() {
    return this.toLowerCase() == 'true' || this == '1';
  }

  /// Convert snake_case to camelCase
  String toCamelCase() {
    List<String> parts = split('_');
    String result = parts[0];
    for (int i = 1; i < parts.length; i++) {
      result += parts[i].capitalize;
    }
    return result;
  }

  /// Convert camelCase to snake_case
  String toSnakeCase() {
    return replaceAllMapped(
      RegExp(r'[A-Z]'),
      (match) => '_${match.group(0)!.toLowerCase()}',
    ).replaceFirst('_', '');
  }

  /// Count occurrences of substring
  int countOccurrences(String substring) {
    if (substring.isEmpty) return 0;
    return split(substring).length - 1;
  }

  /// Remove special characters
  String removeSpecialCharacters() {
    return replaceAll(RegExp(r'[^a-zA-Z0-9\s]'), '');
  }

  /// Add quotes around string
  String addQuotes({String quote = '"'}) => '$quote$this$quote';

  /// Remove quotes from string
  String removeQuotes() {
    if ((startsWith('"') && endsWith('"')) ||
        (startsWith("'") && endsWith("'"))) {
      return substring(1, length - 1);
    }
    return this;
  }
}
