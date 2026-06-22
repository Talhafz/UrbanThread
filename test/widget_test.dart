import 'package:flutter_test/flutter_test.dart';
import 'package:urban_thread/urban_thread.dart';

void main() {
  testWidgets('UrbanThread app loads successfully', (WidgetTester tester) async {
    // Build the app and trigger a frame.
    await tester.pumpWidget(const UrbanThread());

    // Verify that the app renders without errors.
    expect(find.byType(UrbanThread), findsOneWidget);
  });
}
