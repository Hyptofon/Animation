import 'package:flutter/material.dart';

import '../constants/app_dimensions.dart';

class LoginLogo extends StatelessWidget {
  final double size;
  final IconData icon;

  const LoginLogo({
    super.key,
    required this.size,
    this.icon = Icons.lock_rounded,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      type: MaterialType.transparency,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: colorScheme.primaryContainer,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: size * AppDimensions.logoIconScale,
          color: colorScheme.onPrimaryContainer,
        ),
      ),
    );
  }
}
