import 'package:adaptive_dashboard/common/helpers/get_font_size.dart';
import 'package:adaptive_dashboard/common/helpers/scale_factor.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

Future<BuildContext> contextAt(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  late BuildContext captured;
  await tester.pumpWidget(
    MaterialApp(
      home: Builder(builder: (context) {
        captured = context;
        return const SizedBox();
      }),
    ),
  );
  return captured;
}

void main() {
  testWidgets('scale factor on a phone is width / 480', (tester) async {
    final context = await contextAt(tester, const Size(480, 800));
    expect(getScaleFactor(context), closeTo(1.0, 1e-9));
  });

  testWidgets('scale factor on a tablet is width / 750', (tester) async {
    final context = await contextAt(tester, const Size(1000, 800));
    expect(getScaleFactor(context), closeTo(1000 / 750, 1e-9));
  });

  testWidgets('scale factor on desktop is width / 1500', (tester) async {
    final context = await contextAt(tester, const Size(1800, 900));
    expect(getScaleFactor(context), closeTo(1.2, 1e-9));
  });

  testWidgets('font size is clamped to 80% to 120%', (tester) async {
    var context = await contextAt(tester, const Size(240, 800));
    expect(getFontSize(context, 20), closeTo(16, 1e-9));
    context = await contextAt(tester, const Size(3000, 900));
    expect(getFontSize(context, 20), closeTo(24, 1e-9));
  });
}
