import 'package:flutter/material.dart';

import '../constants/app_dimensions.dart';
import '../constants/app_strings.dart';
import '../constants/hero_tags.dart';
import '../widgets/login_logo.dart';

class SuccessScreen extends StatelessWidget {
  final String email;

  const SuccessScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.successScreenTitle),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.successScreenPadding),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Hero(
                  tag: HeroTags.loginLogo,
                  child: const LoginLogo(
                    size: AppDimensions.successLogoSize,
                    icon: Icons.lock_open_rounded,
                  ),
                ),
                const SizedBox(height: AppDimensions.successLogoGap),
                Text(
                  AppStrings.loginCompleted,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppDimensions.successEmailGap),
                Text(
                  email,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppDimensions.successButtonGap),
                FilledButton.icon(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text(AppStrings.backToLoginButton),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
