import 'package:flutter/foundation.dart';

import '../constants/app_durations.dart';

class LoginEntranceController extends ChangeNotifier {
  bool _logoVisible = false;
  bool _formVisible = false;
  bool _emailVisible = false;
  bool _passwordVisible = false;
  bool _buttonVisible = false;
  bool _isDisposed = false;

  bool get logoVisible => _logoVisible;
  bool get formVisible => _formVisible;
  bool get emailVisible => _emailVisible;
  bool get passwordVisible => _passwordVisible;
  bool get buttonVisible => _buttonVisible;

  void start() {
    _schedule(delay: AppDurations.logoDelay, update: () => _logoVisible = true);
    _schedule(delay: AppDurations.formDelay, update: () => _formVisible = true);
    _schedule(
      delay: AppDurations.emailDelay,
      update: () => _emailVisible = true,
    );
    _schedule(
      delay: AppDurations.passwordDelay,
      update: () => _passwordVisible = true,
    );
    _schedule(
      delay: AppDurations.buttonDelay,
      update: () => _buttonVisible = true,
    );
  }

  void _schedule({required Duration delay, required VoidCallback update}) {
    Future<void>.delayed(delay, () {
      if (_isDisposed) return;

      update();
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}
