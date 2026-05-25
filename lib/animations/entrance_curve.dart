import 'package:flutter/animation.dart';

class EntranceCurve extends Curve {
  static const Cubic _cubic = Cubic(0.16, 1, 0.3, 1);

  const EntranceCurve();

  @override
  double transformInternal(double t) => _cubic.transform(t);
}
