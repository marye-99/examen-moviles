import 'package:flutter_test/flutter_test.dart';
import 'package:examen_moviles/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Gestión de Pedidos'), findsOneWidget);
  });
}
