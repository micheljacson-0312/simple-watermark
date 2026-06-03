import 'package:flutter_test/flutter_test.dart';
import 'package:simple_watermark/main.dart';

void main() {
  testWidgets('Smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SimpleWatermarkApp());
    expect(find.text('Simple Watermark'), findsOneWidget);
  });
}
