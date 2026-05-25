import 'package:flutter/material.dart';

import '../animations/entrance_curve.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_durations.dart';
import '../constants/hero_tags.dart';
import 'login_logo.dart';

class LoginScene extends StatelessWidget {
  final bool logoVisible;
  final bool formVisible;
  final bool isError;
  final Animation<double> shakeAnimation;
  final Widget panelContent;

  const LoginScene({
    super.key,
    required this.logoVisible,
    required this.formVisible,
    required this.isError,
    required this.shakeAnimation,
    required this.panelContent,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompactHeight =
            constraints.maxHeight < AppDimensions.compactHeightBreakpoint;
        final horizontalInset =
            constraints.maxWidth > AppDimensions.wideWidthBreakpoint
            ? AppDimensions.wideHorizontalInset
            : AppDimensions.compactHorizontalInset;
        final sideInset =
            constraints.maxWidth > AppDimensions.wideWidthBreakpoint
            ? (constraints.maxWidth - AppDimensions.maxPanelWidth) / 2
            : horizontalInset;
        final panelSideInset = sideInset < horizontalInset
            ? horizontalInset
            : sideInset;
        final logoTopInset = isCompactHeight
            ? AppDimensions.compactLogoTopInset
            : AppDimensions.defaultLogoTopInset;
        final logoSize = isCompactHeight
            ? AppDimensions.compactLogoSize
            : AppDimensions.defaultLogoSize;

        return Stack(
          fit: StackFit.expand,
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: EdgeInsets.only(top: logoTopInset),
                child: AnimatedOpacity(
                  opacity: logoVisible ? 1 : 0,
                  duration: AppDurations.logoFade,
                  curve: Curves.easeOut,
                  child: Hero(
                    tag: HeroTags.loginLogo,
                    child: LoginLogo(size: logoSize),
                  ),
                ),
              ),
            ),
            AnimatedPositioned(
              left: panelSideInset,
              right: panelSideInset,
              bottom: formVisible
                  ? AppDimensions.panelBottomInset
                  : AppDimensions.hiddenPanelBottomInset,
              duration: AppDurations.formSlide,
              curve: const EntranceCurve(),
              child: AnimatedBuilder(
                animation: shakeAnimation,
                child: AnimatedSize(
                  duration: AppDurations.panelSize,
                  curve: Curves.easeOut,
                  alignment: Alignment.bottomCenter,
                  child: AnimatedSwitcher(
                    duration: AppDurations.panelSwitcher,
                    switchInCurve: Curves.easeOut,
                    switchOutCurve: Curves.easeIn,
                    child: panelContent,
                  ),
                ),
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(isError ? shakeAnimation.value : 0, 0),
                    child: child,
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
