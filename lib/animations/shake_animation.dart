import 'package:flutter/animation.dart';

Animation<double> createShakeAnimation(AnimationController controller) {
  return TweenSequence<double>([
    TweenSequenceItem<double>(
      tween: Tween<double>(
        begin: 0,
        end: -10,
      ).chain(CurveTween(curve: Curves.easeOut)),
      weight: 1,
    ),
    TweenSequenceItem<double>(
      tween: Tween<double>(
        begin: -10,
        end: 10,
      ).chain(CurveTween(curve: Curves.easeInOut)),
      weight: 2,
    ),
    TweenSequenceItem<double>(
      tween: Tween<double>(
        begin: 10,
        end: -7,
      ).chain(CurveTween(curve: Curves.easeInOut)),
      weight: 2,
    ),
    TweenSequenceItem<double>(
      tween: Tween<double>(
        begin: -7,
        end: 7,
      ).chain(CurveTween(curve: Curves.easeInOut)),
      weight: 2,
    ),
    TweenSequenceItem<double>(
      tween: Tween<double>(
        begin: 7,
        end: 0,
      ).chain(CurveTween(curve: Curves.easeOut)),
      weight: 1,
    ),
  ]).animate(controller);
}
