import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:porra_dam/app/app.dart';

void main() {
  testWidgets('Sin alias se ve la bienvenida y el Form valida',
      (tester) async {
    await tester.pumpWidget(const ProviderScope(child: PorraApp()));
    await tester.pumpAndSettle();

    // redirect: sin alias, la app abre en /bienvenida
    expect(find.text('Entrar en la porra ->'), findsOneWidget);

    // Enviar vacío muestra los errores de los validator
    await tester.tap(find.text('Entrar en la porra ->'));
    await tester.pump();
    expect(find.text('Escribe tu alias'), findsOneWidget);
    expect(find.text('Escribe tu sala'), findsOneWidget);
  });

  testWidgets('Con alias y sala entra en Jornada', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: PorraApp()));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'JM');
    await tester.enterText(find.byType(TextFormField).at(1), '2A - DAM');
    await tester.tap(find.text('Entrar en la porra ->'));
    await tester.pump();
    // 'JM' tiene 2 letras: el validator lo rechaza
    expect(find.text('Mínimo 3 caracteres'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'JMEstan');
    await tester.tap(find.text('Entrar en la porra ->'));
    await tester.pumpAndSettle();

    // Ya en la ShellRoute: barra inferior y partidos leídos del JSON
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Jornada 1'), findsOneWidget);
    expect(find.textContaining('Hola, JMEstan'), findsOneWidget);
  });
}
