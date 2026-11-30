import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../jornada/jornada.dart';
import '../puntuacion.dart';

/// Puntos totales del jugador. Es estado DERIVADO: no se guarda en ningún
/// sitio, se recalcula solo cuando cambian los pronósticos o los partidos.
final puntosTotalesProvider = Provider<int>((ref) {
  final pronosticos = ref.watch(pronosticosProvider);
  // Mientras se lee el JSON todavía no hay partidos: cuentan como 0 puntos.
  final partidos = ref.watch(partidosJugadosProvider).value ?? const <Partido>[];

  var total = 0;
  for (final partido in partidos) {
    final p = pronosticos[partido.id];
    if (p != null) total += puntosDe(p, partido);
  }
  return total;
});
