import 'package:flutter_test/flutter_test.dart';
import 'package:salledesport/main.dart';

void main() {
  testWidgets('GymFit Pro app starts correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const GymFitProApp());

    // Verify that the welcome screen shows
    expect(find.text('GymFit Pro'), findsWidgets);
    expect(find.text('Your Personal Training Companion'), findsOneWidget);

    // Verify user role cards are present
    expect(find.text('Members'), findsOneWidget);
    expect(find.text('Trainers'), findsOneWidget);
  });
}
