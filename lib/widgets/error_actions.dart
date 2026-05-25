import 'package:flutter/material.dart';

import '../constants/app_dimensions.dart';
import '../constants/app_strings.dart';

class ErrorActions extends StatelessWidget {
  final VoidCallback onRetry;

  const ErrorActions({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(AppDimensions.errorRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.errorPadding),
        child: Row(
          children: [
            Icon(Icons.error_outline, color: colorScheme.onErrorContainer),
            const SizedBox(width: AppDimensions.errorIconGap),
            Expanded(
              child: Text(
                AppStrings.tryAgain,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onErrorContainer,
                ),
              ),
            ),
            TextButton(
              onPressed: onRetry,
              child: const Text(AppStrings.retryButton),
            ),
          ],
        ),
      ),
    );
  }
}
