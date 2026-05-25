import 'package:flutter/material.dart';

import '../constants/app_dimensions.dart';
import '../constants/app_durations.dart';
import '../constants/app_keys.dart';
import '../constants/app_strings.dart';
import '../utils/validators.dart';
import 'animated_form_item.dart';
import 'error_actions.dart';
import 'panel_shell.dart';

class LoginFormPanel extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool emailVisible;
  final bool passwordVisible;
  final bool buttonVisible;
  final bool isError;
  final double buttonScale;
  final VoidCallback onLogin;
  final VoidCallback onRetry;
  final ValueChanged<bool> onButtonPressedChanged;

  const LoginFormPanel({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.emailVisible,
    required this.passwordVisible,
    required this.buttonVisible,
    required this.isError,
    required this.buttonScale,
    required this.onLogin,
    required this.onRetry,
    required this.onButtonPressedChanged,
  });

  @override
  Widget build(BuildContext context) {
    return PanelShell(
      child: Form(
        key: formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AnimatedFormItem(
              isVisible: emailVisible,
              child: TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: Validators.email,
                decoration: const InputDecoration(
                  labelText: AppStrings.emailLabel,
                  prefixIcon: Icon(Icons.email_outlined),
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.formFieldGap),
            AnimatedFormItem(
              isVisible: passwordVisible,
              child: TextFormField(
                controller: passwordController,
                obscureText: true,
                textInputAction: TextInputAction.done,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: Validators.password,
                onFieldSubmitted: (_) => onLogin(),
                decoration: const InputDecoration(
                  labelText: AppStrings.passwordLabel,
                  prefixIcon: Icon(Icons.lock_outline),
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.loginButtonTopGap),
            AnimatedFormItem(
              isVisible: buttonVisible,
              child: Listener(
                onPointerDown: (_) => onButtonPressedChanged(true),
                onPointerUp: (_) => onButtonPressedChanged(false),
                onPointerCancel: (_) => onButtonPressedChanged(false),
                child: AnimatedScale(
                  scale: buttonScale,
                  duration: AppDurations.buttonPress,
                  curve: Curves.easeOut,
                  child: SizedBox(
                    height: AppDimensions.loginButtonHeight,
                    child: ElevatedButton.icon(
                      onPressed: onLogin,
                      icon: const Icon(Icons.login),
                      label: const Text(AppStrings.loginButton),
                    ),
                  ),
                ),
              ),
            ),
            AnimatedSwitcher(
              duration: AppDurations.errorSwitcher,
              child: isError
                  ? Padding(
                      key: const ValueKey<String>(AppKeys.errorActions),
                      padding: const EdgeInsets.only(
                        top: AppDimensions.errorTopGap,
                      ),
                      child: ErrorActions(onRetry: onRetry),
                    )
                  : const SizedBox.shrink(
                      key: ValueKey<String>(AppKeys.emptyErrorActions),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
