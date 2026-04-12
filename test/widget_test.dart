import 'package:flutter_test/flutter_test.dart';
import 'package:tuner_app/main.dart';

void main() {
  testWidgets('App deve iniciar', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Usuários'), findsOneWidget);
  });
}
