import 'package:flutter_test/flutter_test.dart';
import 'package:gamezone_store/main.dart';

void main() {
  testWidgets('GameZone Store inicia correctamente', (WidgetTester tester) async {
    await tester.pumpWidget(const GameZoneApp());
    await tester.pump();

    expect(find.text('GameZone Store'), findsOneWidget);

    // Completar el timer de la pantalla de bienvenida.
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  });
}
