import 'package:flutter_test/flutter_test.dart';
import 'package:fotos_ar_flutter/main.dart';
import 'package:fotos_ar_flutter/screens/museum_quiz_screen.dart';
import 'package:fotos_ar_flutter/services/museum_quiz_service.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Mapa y acceso a la sala Valdivia', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 568));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const FotosArApp());
    final map = find.text('Mapa del museo');
    await tester.scrollUntilVisible(map, 160);
    await tester.pumpAndSettle();
    await tester.tap(map);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Valdivia').first);
    await tester.pumpAndSettle();
    expect(find.text('Venus de Valdivia'), findsOneWidget);
  });
  testWidgets('Portada, filtro y ficha en pantalla pequeña', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 568));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const FotosArApp());
    await tester.tap(find.text('Explorar colección'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Valdivia').first);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Venus de Valdivia'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Venus de Valdivia'));
    await tester.pumpAndSettle();
    expect(find.text('Ampliar'), findsOneWidget);
  });

  testWidgets('Recorrido del desafío en pantalla pequeña', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 568));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const MaterialApp(home: MuseumQuizScreen()));
    for (final _ in const MuseumQuizService().getQuestions()) {
      final option = find.text('A.');
      await tester.ensureVisible(option);
      await tester.pumpAndSettle();
      await tester.tap(option);
      await tester.pumpAndSettle();
      final next = find.byType(ElevatedButton);
      await tester.ensureVisible(next);
      await tester.pumpAndSettle();
      await tester.tap(next);
      await tester.pumpAndSettle();
    }
    expect(find.text('Desafío completado'), findsOneWidget);
  });
}



