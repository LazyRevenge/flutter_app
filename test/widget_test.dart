import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:health_tracker/app/app.dart';

void main() {
  testWidgets('renders app shell', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: HealthTrackerApp()));

    expect(find.byType(HealthTrackerApp), findsOneWidget);
  });
}
