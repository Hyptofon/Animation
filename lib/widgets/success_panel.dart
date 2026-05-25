import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../constants/app_assets.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_durations.dart';
import '../constants/app_strings.dart';
import 'panel_shell.dart';

class SuccessPanel extends StatelessWidget {
  final double scale;

  const SuccessPanel({super.key, required this.scale});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return PanelShell(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedOpacity(
            opacity: scale > 0 ? 1 : 0,
            duration: AppDurations.successFade,
            curve: Curves.easeOut,
            child: AnimatedScale(
              scale: scale,
              duration: AppDurations.successScale,
              curve: Curves.elasticOut,
              child: SizedBox(
                width: AppDimensions.successAnimationSize,
                height: AppDimensions.successAnimationSize,
                child: Lottie.asset(
                  AppAssets.successCheckAnimation,
                  repeat: false,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.successTextGap),
          Text(
            AppStrings.success,
            style: theme.textTheme.titleLarge?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
