import 'package:flutter/material.dart';

import '../constants/app_dimensions.dart';

class PanelShell extends StatelessWidget {
  final Widget child;

  const PanelShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      elevation: AppDimensions.panelElevation,
      color: colorScheme.surface,
      borderRadius: BorderRadius.circular(AppDimensions.panelRadius),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.panelPadding),
        child: child,
      ),
    );
  }
}
