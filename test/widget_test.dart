import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:standup_tracker/main.dart';

void main() {
  testWidgets('app loads standup list screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: StandupTrackerApp()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Daily Standups'), findsOneWidget);
  });
}
