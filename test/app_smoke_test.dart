import 'package:adaptive_dashboard/main.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> loadAppFont() async {
  // Tests draw text with a placeholder font unless the real one is loaded.
  final loader = FontLoader('Montserrat')
    ..addFont(rootBundle.load('assets/fonts/Montserrat-Regular.ttf'));
  await loader.load();
}

void main() {
  setUpAll(loadAppFont);
  for (final size in const [Size(420, 900), Size(900, 900), Size(1700, 900)]) {
    testWidgets('dashboard builds at ${size.width.toInt()} wide',
        (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const MyApp());
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull);
      expect(find.byType(Scaffold), findsWidgets);
    });
  }
}
