import 'package:flutter/material.dart';

import '../constants/app_dimensions.dart';
import '../constants/app_strings.dart';
import 'panel_shell.dart';

class LoadingPanel extends StatelessWidget {
  const LoadingPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return PanelShell(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            width: AppDimensions.loadingIndicatorSize,
            height: AppDimensions.loadingIndicatorSize,
            child: CircularProgressIndicator(),
          ),
          const SizedBox(height: AppDimensions.loadingTextGap),
          Text(AppStrings.loading, style: textTheme.titleMedium),
        ],
      ),
    );
  }
}
