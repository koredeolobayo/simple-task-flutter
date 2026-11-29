import 'package:flutter_test/flutter_test.dart';
import 'package:simple_task/main.dart';

void main() {
  testWidgets('Home displays empty task list', (tester) async {
    await tester.pumpWidget(const SimpleTaskApp());

    expect(find.text('SimpleTask'), findsOneWidget);
    expect(find.text('No tasks here.'), findsOneWidget);
  });
}