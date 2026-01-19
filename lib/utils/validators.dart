// lib/utils/validators.dart
class Validators {
  static String? validateCode(String value) {
    List<String> errors = [];

    if (value.isEmpty) {
      errors.add("Code is required");
    } else {
      if (!RegExp(r'^\d{6}$').hasMatch(value)) {
        errors.add("Enter 6 digits sent to your email");
      }
    }
    return errors.isEmpty ? null : errors.join(", ");
  }

  static String? validateUserName(String value) {
    List<String> errors = [];

    if (value.isEmpty) {
      errors.add("Username is required");
    } else {
      if (value.length < 3) {
        errors.add("At least 3 characters required");
      }
      if (!RegExp(r'^[a-zA-Z_]+$').hasMatch(value)) {
        errors.add("Only letters (A-Z, a-z) and underscores (_) allowed");
      }
      if (value.startsWith('_')) {
        errors.add("Cannot start with an underscore");
      }
      if (value.endsWith('_')) {
        errors.add("Cannot end with an underscore");
      }
    }
    return errors.isEmpty ? null : errors.join(", ");
  }


  static String? validateEmail(String value) {
    List<String> errors = [];

    if (value.isEmpty) {
      errors.add("Email is required");
    } else {
      if ('@'.allMatches(value).length != 1) {
        errors.add("Must contain exactly one '@'");
      } else {
        final parts = value.split('@');
        final localPart = parts[0];
        final domainPart = parts[1];

        if (localPart.isEmpty) {
          errors.add("Missing local part before '@'");
        } else if (!RegExp(r'^[\w.-]+$').hasMatch(localPart)) {
          errors.add("Local part contains invalid characters");
        }
        if (domainPart.isEmpty) {
          errors.add("Missing domain after '@'");
        } else if (!domainPart.contains('.')) {
          errors.add("Domain must contain a '.'");
        } else {
          final domainSections = domainPart.split('.');
          for (final section in domainSections) {
            if (!RegExp(r'[a-zA-Z]').hasMatch(section)) {
              errors.add("Domain sections must contain at least one letter");
              break;
            }
          }
        }
      }
    }
    return errors.isEmpty ? null : errors.join(", ");
  }


  static String? validatePassword(String value) {
    List<String> errors = [];

    if (value.isEmpty) {
      errors.add("Password is required");
    } else {
      if (value.length < 8) errors.add("At least 8 characters");
      if (!RegExp(r'[A-Z]').hasMatch(value)) errors.add("1 uppercase letter");
      if (!RegExp(r'[a-z]').hasMatch(value)) errors.add("1 lowercase letter");
      if (!RegExp(r'\d').hasMatch(value)) errors.add("1 digit");
      if (!RegExp(r'[\W_]').hasMatch(value)) errors.add("1 symbol");
    }
    return errors.isEmpty ? null : errors.join(", ");
  }

  static String? validateConfirmPassword(String value, String originalPassword) {
    if (value.isEmpty) {
      return "Confirm password is required";
    } else if (value != originalPassword) {
      return "Passwords do not match";
    }
    return null;
  }
}
