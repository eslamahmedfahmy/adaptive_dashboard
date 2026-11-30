import 'package:adaptive_dashboard/common/widgets/adaptive_layout.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget build() => MaterialApp(
      home: AdaptiveLayout(
        mobileLayout: (_) => const Text('mobile'),
        tabletLayout: (_) => const Text('tablet'),
        desktopLayout: (_) => const Text('desktop'),
      ),
    );

Future<void> pumpAt(WidgetTester tester, double width) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(build());
}

void main() {
  testWidgets('shows the mobile layout below 750', (tester) async {
    await pumpAt(tester, 420);
    expect(find.text('mobile'), findsOneWidget);
    expect(find.text('tablet'), findsNothing);
    expect(find.text('desktop'), findsNothing);
  });

  testWidgets('shows the tablet layout from 750 up to 1500', (tester) async {
    await pumpAt(tester, 750);
    expect(find.text('tablet'), findsOneWidget);
    await pumpAt(tester, 1499);
    expect(find.text('tablet'), findsOneWidget);
  });

  testWidgets('shows the desktop layout from 1500', (tester) async {
    await pumpAt(tester, 1500);
    expect(find.text('desktop'), findsOneWidget);
    expect(find.text('tablet'), findsNothing);
  });
}
