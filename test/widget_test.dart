import 'package:flutter_test/flutter_test.dart';
import 'package:ai_brain_app/main.dart';

void main() {
  testWidgets('AI Brain app starts', (WidgetTester tester) async {
    await tester.pumpWidget(const AIBrainApp());

    expect(find.text('AI BRAIN'), findsOneWidget);
    expect(find.textContaining('Welcome to AI Brain'), findsOneWidget);
  });
}
