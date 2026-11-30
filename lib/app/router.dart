import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/widgets/con_fondo.dart';
import '../features/bienvenida/bienvenida.dart';
import '../features/clasificacion/clasificacion.dart';
import '../features/equipos/equipos.dart';
import '../features/jornada/jornada.dart';
import '../features/resultados/resultados.dart';
import 'shell/destinos.dart';
import 'shell/scaffold_principal.dart';

/// Tabla de rutas de la app, guardada en un provider (UT3 · 3.5).
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: Destino.jornada.ruta,

    // Bienvenida obligatoria: sin alias no se entra en la app (UT3 · 3.6).
    redirect: (context, state) {
      final alias = ref.read(aliasProvider);
      final enBienvenida = state.matchedLocation == '/bienvenida';

      if (alias.isEmpty && !enBienvenida) return '/bienvenida';
      if (alias.isNotEmpty && enBienvenida) return Destino.jornada.ruta;
      return null; // seguir a donde iba
    },

    routes: [
      // Pantalla completa, FUERA del shell: sin barra inferior.
      GoRoute(
        path: '/bienvenida',
        builder: (context, state) =>
            const ConFondo(child: PantallaBienvenida()),
      ),

      // Las pestañas comparten un único Scaffold (ScaffoldPrincipal).
      // NoTransitionPage: al cambiar de pestaña no hay animación de página.
      ShellRoute(
        builder: (context, state, child) => ScaffoldPrincipal(child: child),
        routes: [
          GoRoute(
            path: Destino.jornada.ruta,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: VistaJornada()),
          ),
          GoRoute(
            path: Destino.resultados.ruta,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: VistaResultados()),
          ),
          GoRoute(
            path: Destino.clasificacion.ruta,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: VistaClasificacion()),
          ),
          GoRoute(
            path: Destino.equipos.ruta,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: VistaEquipos()),
          ),
        ],
      ),
    ],
  );
});
