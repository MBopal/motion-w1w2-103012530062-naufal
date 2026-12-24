import 'package:flutter_test/flutter_test.dart';
import 'package:motion_showcase/main.dart';

void main() {
  testWidgets('Food showcase renders header and stats', (WidgetTester tester) async {
    await tester.pumpWidget(const MotionShowcaseApp());

    expect(find.text("Naufal's Food Picks"), findsOneWidget);
    expect(find.text('Total Menu'), findsOneWidget);
  });
}
