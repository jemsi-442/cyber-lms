import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mif_app/src/home_story_sections.dart';

void main() {
  for (final width in [320.0, 800.0, 1440.0]) {
    testWidgets('organization section presents CYBER LMS identity at $width', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: SingleChildScrollView(child: HomeTeamSection())),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Ninja Society'), findsOneWidget);
      expect(find.text('Open the official GitHub repository'), findsOneWidget);
      expect(
        find.textContaining('founders, mentors and advisors'),
        findsNothing,
      );
      expect(tester.takeException(), isNull);
    });
  }
}
