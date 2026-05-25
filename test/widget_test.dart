import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lr12_animation/constants/app_durations.dart';
import 'package:lr12_animation/constants/app_strings.dart';
import 'package:lr12_animation/main.dart';

void main() {
  testWidgets('Login screen renders animated form controls', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(AppDurations.widgetTestInitialAnimations);

    expect(find.text(AppStrings.loginScreenTitle), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(2));
    expect(find.text(AppStrings.emailLabel), findsOneWidget);
    expect(find.text(AppStrings.passwordLabel), findsOneWidget);
    expect(find.text(AppStrings.loginButton), findsOneWidget);
  });
}
