import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:korkemqazaq/main.dart';

void main() {
  testWidgets('Counter decrements smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // бастапқы мән
    expect(find.text('0'), findsOneWidget);

    // "-" батырмасын басу
    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();

    // мән -1 болуы керек
    expect(find.text('-1'), findsOneWidget);
  });
}
