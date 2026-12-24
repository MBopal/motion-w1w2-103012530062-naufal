import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motion_showcase/main.dart';

void main() {
  testWidgets('Food showcase renders header, stats, and all 4 menu items', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MotionShowcaseApp());

    expect(find.text("Naufal's Food Picks"), findsOneWidget);
    expect(find.text('Total Menu'), findsOneWidget);
    expect(find.text('Ayam Geprek Sambal Matah'), findsOneWidget);
    expect(find.text('Mie Ayam Bakso Komplit'), findsOneWidget);
    expect(find.text('Ketoprak Telur Dadar'), findsOneWidget);
    expect(find.text('Martabak Manis Keju Cokelat'), findsOneWidget);
  });
}
