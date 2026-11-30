import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../bienvenida/bienvenida.dart';
import '../data/otros_participantes.dart';
import '../models/participante.dart';
import 'puntos_provider.dart';

/// Ranking ordenado por puntos, con el jugador metido en su sitio.
/// Derivado de aliasProvider y puntosTotalesProvider: se reordena solo.
final clasificacionProvider = Provider<List<Participante>>((ref) {
  final yo = Participante(
    alias: ref.watch(aliasProvider),
    puntos: ref.watch(puntosTotalesProvider),
    esYo: true,
  );

  return [...otrosParticipantes, yo]..sort((a, b) {
      final porPuntos = b.puntos.compareTo(a.puntos);
      if (porPuntos != 0) return porPuntos;
      // Empate: el jugador va delante
      if (a.esYo) return -1;
      if (b.esYo) return 1;
      return 0;
    });
});
