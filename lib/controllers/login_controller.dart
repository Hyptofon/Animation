import 'package:flutter/widgets.dart';

import '../constants/app_durations.dart';
import '../constants/app_strings.dart';
import '../models/login_result.dart';
import '../models/login_submission_result.dart';
import '../services/auth_service.dart';
import '../services/mock_auth_service.dart';

class LoginController extends ChangeNotifier {
  final AuthService _authService;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _isLoading = false;
  bool _isSuccess = false;
  bool _isError = false;
  bool _isDisposed = false;
  double _buttonScale = 1.0;
  double _checkmarkScale = 0.0;
  int _errorEpoch = 0;

  LoginController({AuthService authService = const MockAuthService()})
    : _authService = authService;

  bool get isLoading => _isLoading;
  bool get isSuccess => _isSuccess;
  bool get isError => _isError;
  double get buttonScale => _buttonScale;
  double get checkmarkScale => _checkmarkScale;

  ({String email, String password}) get _credentials =>
      (email: emailController.text.trim(), password: passwordController.text);

  Future<LoginSubmissionResult> submit() async {
    if (_isLoading) return const LoginSubmissionIgnored();

    _resetTransientState(notify: false);

    final isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) {
      _showError();
      return const LoginSubmissionError(message: AppStrings.invalidLoginForm);
    }

    final credentials = _credentials;
    _isLoading = true;
    _notify();

    final result = await _authService.authenticate(
      email: credentials.email,
      password: credentials.password,
    );
    if (_isDisposed) return const LoginSubmissionIgnored();

    _isLoading = false;

    switch (result) {
      case LoginSuccess():
        return _completeSuccess(email: credentials.email);
      case LoginFailure(:final message):
        return _completeFailure(message: message);
    }
  }

  void setButtonPressed(bool isPressed) {
    if (_isLoading || _isSuccess) return;

    _buttonScale = isPressed ? 0.95 : 1.0;
    _notify();
  }

  void resetForRetry({bool clearFields = false}) {
    _errorEpoch++;

    if (clearFields) {
      emailController.clear();
      passwordController.clear();
    }

    formKey.currentState?.reset();
    _resetTransientState();
  }

  Future<LoginSubmissionResult> _completeSuccess({
    required String email,
  }) async {
    _isSuccess = true;
    _checkmarkScale = 0.0;
    _notify();

    await Future<void>.delayed(AppDurations.successScaleDelay);
    if (_isDisposed) return const LoginSubmissionIgnored();

    _checkmarkScale = 1.0;
    _notify();

    return LoginSubmissionSuccess(email: email);
  }

  LoginSubmissionResult _completeFailure({required String message}) {
    _showError();
    return LoginSubmissionError(message: message);
  }

  void _showError() {
    final errorEpoch = ++_errorEpoch;

    _isError = true;
    _notify();

    Future<void>.delayed(AppDurations.errorVisibility, () {
      if (_isDisposed || _errorEpoch != errorEpoch) return;

      _isError = false;
      _notify();
    });
  }

  void _resetTransientState({bool notify = true}) {
    _errorEpoch++;
    _isError = false;
    _isSuccess = false;
    _isLoading = false;
    _checkmarkScale = 0.0;
    _buttonScale = 1.0;

    if (notify) _notify();
  }

  void _notify() {
    if (_isDisposed) return;
    notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
