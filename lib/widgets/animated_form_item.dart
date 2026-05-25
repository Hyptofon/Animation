import 'package:flutter/material.dart';

import '../animations/entrance_curve.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_durations.dart';

class AnimatedFormItem extends StatelessWidget {
  final bool isVisible;
  final Widget child;

  const AnimatedFormItem({
    super.key,
    required this.isVisible,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !isVisible,
      child: AnimatedSlide(
        offset: isVisible
            ? Offset.zero
            : const Offset(0, AppDimensions.hiddenFormItemYOffset),
        duration: AppDurations.formItemSlide,
        curve: const EntranceCurve(),
        child: AnimatedOpacity(
          opacity: isVisible ? 1 : 0,
          duration: AppDurations.formItemFade,
          curve: Curves.easeOut,
          child: child,
        ),
      ),
    );
  }
}
