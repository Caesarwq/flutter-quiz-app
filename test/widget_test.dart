import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:quiz/quiz/main_quiz_page.dart';

void main() {
  testWidgets('Quiz intro page shows the start button', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: MainQuizPage()));

    expect(find.text('Quiz Time!'), findsOneWidget);
    expect(find.text('Start Quiz'), findsOneWidget);
  });
}
