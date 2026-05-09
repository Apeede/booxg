class Validators {
  /// Validate email
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email';
    }

    return null;
  }

  /// Validate password
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }

    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return 'Password must contain lowercase letters';
    }

    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Password must contain uppercase letters';
    }

    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Password must contain numbers';
    }

    return null;
  }

  /// Validate confirm password
  static String? validateConfirmPassword(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }

    if (value != password) {
      return 'Passwords do not match';
    }

    return null;
  }

  /// Validate phone number
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }

    final phoneRegex = RegExp(
      r'^[+]?[(]?[0-9]{3}[)]?[-\s.]?[0-9]{3}[-\s.]?[0-9]{4,6}$',
    );

    if (!phoneRegex.hasMatch(value)) {
      return 'Please enter a valid phone number';
    }

    return null;
  }

  /// Validate full name
  static String? validateFullName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Full name is required';
    }

    if (value.length < 2) {
      return 'Name must be at least 2 characters';
    }

    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
      return 'Name can only contain letters and spaces';
    }

    return null;
  }

  /// Validate username
  static String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return 'Username is required';
    }

    if (value.length < 3) {
      return 'Username must be at least 3 characters';
    }

    if (value.length > 20) {
      return 'Username must be at most 20 characters';
    }

    if (!RegExp(r'^[a-zA-Z0-9_-]+$').hasMatch(value)) {
      return 'Username can only contain letters, numbers, underscore and hyphen';
    }

    return null;
  }

  /// Validate URL
  static String? validateUrl(String? value) {
    if (value == null || value.isEmpty) {
      return 'URL is required';
    }

    try {
      Uri.parse(value);
      if (!value.startsWith('http://') && !value.startsWith('https://')) {
        return 'Please enter a valid URL (http:// or https://)';
      }
      return null;
    } catch (e) {
      return 'Please enter a valid URL';
    }
  }

  /// Validate ISBN
  static String? validateISBN(String? value) {
    if (value == null || value.isEmpty) {
      return 'ISBN is required';
    }

    final cleanValue = value.replaceAll('-', '').replaceAll(' ', '');

    // ISBN-10 or ISBN-13
    if (cleanValue.length != 10 && cleanValue.length != 13) {
      return 'ISBN must be 10 or 13 digits';
    }

    if (!RegExp(r'^[0-9]+$').hasMatch(cleanValue)) {
      return 'ISBN must contain only numbers';
    }

    return null;
  }

  /// Validate required field
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }

    return null;
  }

  /// Validate number
  static String? validateNumber(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }

    if (double.tryParse(value) == null) {
      return '$fieldName must be a valid number';
    }

    return null;
  }

  /// Validate minimum value
  static String? validateMinValue(String? value, double minValue) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }

    final numValue = double.tryParse(value);
    if (numValue == null) {
      return 'Please enter a valid number';
    }

    if (numValue < minValue) {
      return 'Value must be at least $minValue';
    }

    return null;
  }

  /// Validate maximum value
  static String? validateMaxValue(String? value, double maxValue) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }

    final numValue = double.tryParse(value);
    if (numValue == null) {
      return 'Please enter a valid number';
    }

    if (numValue > maxValue) {
      return 'Value must be at most $maxValue';
    }

    return null;
  }

  /// Validate minimum length
  static String? validateMinLength(
    String? value,
    int minLength,
    String fieldName,
  ) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }

    if (value.length < minLength) {
      return '$fieldName must be at least $minLength characters';
    }

    return null;
  }

  /// Validate maximum length
  static String? validateMaxLength(
    String? value,
    int maxLength,
    String fieldName,
  ) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }

    if (value.length > maxLength) {
      return '$fieldName must be at most $maxLength characters';
    }

    return null;
  }

  /// Validate bio
  static String? validateBio(String? value) {
    if (value != null && value.isNotEmpty && value.length > 150) {
      return 'Bio must be at most 150 characters';
    }

    return null;
  }

  /// Validate book title
  static String? validateBookTitle(String? value) {
    if (value == null || value.isEmpty) {
      return 'Book title is required';
    }

    if (value.length < 2) {
      return 'Book title must be at least 2 characters';
    }

    if (value.length > 200) {
      return 'Book title must be at most 200 characters';
    }

    return null;
  }

  /// Validate author name
  static String? validateAuthorName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Author name is required';
    }

    if (value.length < 2) {
      return 'Author name must be at least 2 characters';
    }

    return null;
  }

  /// Validate rating
  static String? validateRating(double? value) {
    if (value == null) {
      return 'Please select a rating';
    }

    if (value < 1 || value > 5) {
      return 'Rating must be between 1 and 5';
    }

    return null;
  }
}
