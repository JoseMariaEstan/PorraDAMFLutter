import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/bienvenida/bienvenida.dart';
import '../../features/clasificacion/clasificacion.dart';
import 'destinos.dart';

/// El ÚNICO Scaffold de las pestañas. La ShellRoute lo construye y le pasa
/// como [child] la pestaña activa, que solo aporta su contenido.
class ScaffoldPrincipal extends ConsumerWidget {
  const ScaffoldPrincipal({super.key, required this.child});

  final Widget child; // la pestaña activa

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actual = Destino.desdeRuta(GoRouterState.of(context).uri.path);
    final puntos = ref.watch(puntosTotalesProvider);

    // Igual que el BackHandler de Kotlin: si no estás en Jornada,
    // el botón "atrás" te devuelve a Jornada en vez de cerrar la app.
    return PopScope(
      canPop: actual == Destino.jornada,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go(Destino.jornada.ruta);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(actual.titulo),
          actions: [
            Center(
              child: Text(
                '$puntos pts',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            IconButton(
              tooltip: 'Salir',
              icon: const Icon(Icons.logout),
              onPressed: () {
                ref.read(aliasProvider.notifier).salir();
                ref.read(salaProvider.notifier).salir();
                context.go('/bienvenida');
              },
            ),
          ],
        ),
        body: child,
        bottomNavigationBar: NavigationBar(
          selectedIndex: actual.index,
          onDestinationSelected: (i) => context.go(Destino.values[i].ruta),
          destinations: [
            for (final d in Destino.values)
              NavigationDestination(icon: Icon(d.icono), label: d.titulo),
          ],
        ),
      ),
    );
  }
}
