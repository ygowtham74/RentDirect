import 'package:flutter_test/flutter_test.dart';
import 'package:rent_easy/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Splash screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the title "RentEasy" is on the screen
    expect(find.text('RentEasy'), findsOneWidget);

    // Let the navigation delay run so the pending timer completes
    await tester.pumpAndSettle(const Duration(milliseconds: 3000));
  });
}
