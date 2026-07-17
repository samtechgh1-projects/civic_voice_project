import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:civic_voice_project/main.dart';

void main() {
  testWidgets('shows report details in the bottom navigation', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CivicVoiceHome()));

    expect(find.text('Report details'), findsOneWidget);
    expect(find.text('Alerts'), findsNothing);
  });
}
