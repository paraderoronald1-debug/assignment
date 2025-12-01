import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_app/main.dart';
// ignore: depend_on_referenced_packages

void main() {
  testWidgets('Add a task test', (WidgetTester tester) async {
    await tester.pumpWidget(const TaskApp());

    // Verify initial state
    expect(find.text('No tasks yet.'), findsOneWidget);

    // Tap the '+' button to navigate
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    // Enter task text
    await tester.enterText(find.byType(TextField), 'Test Task');

    // Tap the Add Task button using Key
    await tester.tap(find.byKey(const Key('addTaskButton')));
    await tester.pumpAndSettle();

    // Verify the task appears in the list
    expect(find.text('Test Task'), findsOneWidget);
    expect(find.text('No tasks yet.'), findsNothing);
  });
}
