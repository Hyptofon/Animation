import 'validation_constants.dart';

abstract final class AppStrings {
  static const String appTitle = 'LR12 Animated Login';
  static const String loginScreenTitle = 'Animated Login';
  static const String successScreenTitle = 'Success';

  static const String emailLabel = 'Email';
  static const String passwordLabel = 'Password';
  static const String loginButton = 'Login';
  static const String retryButton = 'Retry';
  static const String backToLoginButton = 'Back to Login';

  static const String loading = 'Loading...';
  static const String success = 'Success!';
  static const String loginCompleted = 'Login completed';
  static const String tryAgain = 'You can try again';

  static const String invalidCredentials = 'Invalid credentials';
  static const String invalidLoginForm =
      'Please enter a valid email and password';
  static const String invalidEmail = 'Enter a valid email';
  static const String minPasswordLength =
      'Password must contain at least ${ValidationConstants.minPasswordLength} characters';

  static String requiredField(String fieldName) => '$fieldName is required';
}
