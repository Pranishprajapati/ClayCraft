import 'package:flutter_test/flutter_test.dart';

import 'package:claycraft/main.dart';

void main() {
  testWidgets('ClayCraft splash screen test', (WidgetTester tester) async {
    await tester.pumpWidget(const ClayCraftApp());

    expect(find.text('CLAYCRAFT'), findsOneWidget);
    expect(find.text('Crafted with Earth, Made with Love.'), findsOneWidget);
  });
}
