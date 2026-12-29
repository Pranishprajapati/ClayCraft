import 'package:claycraft/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('ClayCraft splash screen test', (WidgetTester tester) async {
    await tester.pumpWidget(const ClayCraftApp());

    expect(find.text('CLAYCRAFT'), findsOneWidget);
    expect(find.text('Crafted with Earth,\nMade with Love.'), findsOneWidget);
  });
}
