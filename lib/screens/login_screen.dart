import 'package:flutter/material.dart';

import '../animations/shake_animation.dart';
import '../constants/app_durations.dart';
import '../constants/app_keys.dart';
import '../constants/app_strings.dart';
import '../controllers/login_controller.dart';
import '../controllers/login_entrance_controller.dart';
import '../models/login_submission_result.dart';
import '../widgets/loading_panel.dart';
import '../widgets/login_form_panel.dart';
import '../widgets/login_scene.dart';
import '../widgets/success_panel.dart';
import 'success_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  late final LoginController _loginController;
  late final LoginEntranceController _entranceController;
  late final AnimationController _shakeController;
  late final Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();

    _loginController = LoginController();
    _entranceController = LoginEntranceController()..start();
    _shakeController = AnimationController(
      vsync: this,
      duration: AppDurations.shake,
    );
    _shakeAnimation = createShakeAnimation(_shakeController);
  }

  @override
  void dispose() {
    _loginController.dispose();
    _entranceController.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final errorColor = Theme.of(context).colorScheme.error;

    FocusScope.of(context).unfocus();

    final result = await _loginController.submit();
    if (!mounted) return;

    switch (result) {
      case LoginSubmissionSuccess(:final email):
        await _navigateAfterSuccess(navigator: navigator, email: email);
      case LoginSubmissionError(:final message):
        _shake();
        _showErrorSnackBar(
          messenger: messenger,
          errorColor: errorColor,
          message: message,
        );
      case LoginSubmissionIgnored():
        break;
    }
  }

  Future<void> _navigateAfterSuccess({
    required NavigatorState navigator,
    required String email,
  }) async {
    await Future<void>.delayed(AppDurations.successNavigationDelay);
    if (!mounted) return;

    await navigator.push(
      MaterialPageRoute<void>(builder: (_) => SuccessScreen(email: email)),
    );
    if (!mounted) return;

    _loginController.resetForRetry(clearFields: true);
  }

  void _showErrorSnackBar({
    required ScaffoldMessengerState messenger,
    required Color errorColor,
    required String message,
  }) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: errorColor,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _shake() {
    _shakeController
      ..reset()
      ..forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.loginScreenTitle),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _entranceController,
          builder: (context, _) {
            return ListenableBuilder(
              listenable: _loginController,
              builder: (context, _) {
                return LoginScene(
                  logoVisible: _entranceController.logoVisible,
                  formVisible: _entranceController.formVisible,
                  isError: _loginController.isError,
                  shakeAnimation: _shakeAnimation,
                  panelContent: _buildPanelContent(),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildPanelContent() {
    if (_loginController.isLoading) {
      return const LoadingPanel(key: ValueKey<String>(AppKeys.loadingPanel));
    }

    if (_loginController.isSuccess) {
      return SuccessPanel(
        key: const ValueKey<String>(AppKeys.successPanel),
        scale: _loginController.checkmarkScale,
      );
    }

    return LoginFormPanel(
      key: const ValueKey<String>(AppKeys.formPanel),
      formKey: _loginController.formKey,
      emailController: _loginController.emailController,
      passwordController: _loginController.passwordController,
      emailVisible: _entranceController.emailVisible,
      passwordVisible: _entranceController.passwordVisible,
      buttonVisible: _entranceController.buttonVisible,
      isError: _loginController.isError,
      buttonScale: _loginController.buttonScale,
      onLogin: _login,
      onRetry: () => _loginController.resetForRetry(),
      onButtonPressedChanged: _loginController.setButtonPressed,
    );
  }
}
