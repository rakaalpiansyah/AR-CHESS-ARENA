import 'package:chess_arena/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final width in [360.0, 800.0]) {
    testWidgets('Both home modes are reachable at width $width', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(Size(width, 640));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(const MyApp());
      for (final label in ['Mulai Bermain', 'Buka AR']) {
        final action = find.text(label);
        await tester.scrollUntilVisible(action, 200);
        await tester.ensureVisible(action);
        await tester.pumpAndSettle();
        expect(action.hitTestable(), findsOneWidget);
        final card = find.ancestor(of: action, matching: find.byType(InkWell));
        expect(tester.widget<InkWell>(card).onTap, isNotNull);
      }
    });
  }
}
