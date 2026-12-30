import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kalkra/src/theme/app_theme.dart';

void main() {
  for (final type in [AppThemeType.noir, AppThemeType.retroArcade]) {
    testWidgets('${type.name} renders Inter body text with tabular figures', (tester) async {
      late TextStyle style;
      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.getTheme(type),
        home: Scaffold(
          body: Builder(builder: (context) {
            style = DefaultTextStyle.of(context).style;
            return const Text('0123456789');
          }),
        ),
      ));

      expect(style.fontFamily, 'Inter');
      expect(style.fontFeatures, contains(const FontFeature.tabularFigures()));
    });
  }
}
