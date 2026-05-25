import '../constants/app_strings.dart';
import '../constants/validation_constants.dart';

abstract final class Validators {
  static final RegExp _emailPattern = RegExp(ValidationConstants.emailPattern);

  static String? requiredField(String? value, {required String fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.requiredField(fieldName);
    }

    return null;
  }

  static String? email(String? value) {
    final requiredError = requiredField(
      value,
      fieldName: AppStrings.emailLabel,
    );
    if (requiredError != null) return requiredError;

    final email = value?.trim() ?? '';
    if (!_emailPattern.hasMatch(email)) {
      return AppStrings.invalidEmail;
    }

    return null;
  }

  static String? password(String? value) {
    final requiredError = requiredField(
      value,
      fieldName: AppStrings.passwordLabel,
    );
    if (requiredError != null) return requiredError;

    final password = value ?? '';
    if (password.length < ValidationConstants.minPasswordLength) {
      return AppStrings.minPasswordLength;
    }

    return null;
  }
}
