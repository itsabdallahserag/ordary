import 'package:easy_localization/easy_localization.dart';

/// Reusable form field validators shared across features.
abstract class Validators {
  Validators._();

  /// Value must not be null, empty or whitespace only.
  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'validation_required'.tr();
    }
    return null;
  }

  /// Required and must contain at least two words.
  static String? fullName(String? value) {
    final requiredError = required(value);
    if (requiredError != null) return requiredError;

    final words = value!
        .trim()
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty);
    if (words.length < 2) {
      return 'validation_full_name'.tr();
    }
    return null;
  }

  /// Required and must be a valid Egyptian mobile number:
  /// 11 digits starting with 010, 011, 012 or 015.
  static String? phone(String? value) {
    final requiredError = required(value);
    if (requiredError != null) return requiredError;

    final phone = value!.trim();
    final egyptianMobileRegex = RegExp(r'^01[0125]\d{8}$');
    if (!egyptianMobileRegex.hasMatch(phone)) {
      return 'validation_phone'.tr();
    }
    return null;
  }

  /// Required and at least 6 characters long.
  static String? password(String? value) {
    final requiredError = required(value);
    if (requiredError != null) return requiredError;

    if (value!.length < 6) {
      return 'validation_password_min'.tr();
    }
    return null;
  }

  /// Required and must match [password].
  static String? confirmPassword(String? value, String? password) {
    final requiredError = required(value);
    if (requiredError != null) return requiredError;

    if (value != password) {
      return 'validation_password_match'.tr();
    }
    return null;
  }
}
