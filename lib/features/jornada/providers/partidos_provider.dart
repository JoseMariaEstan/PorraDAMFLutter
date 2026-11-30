import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/partidos_repository.dart';
import '../models/partido.dart';

/// El repositorio que lee partidos.json. Jornada lo usa con un FutureBuilder.
final partidosRepositoryProvider = Provider<PartidosRepository>(
  (ref) => PartidosRepository(),
);

/// Solo los partidos que ya tienen resultado oficial.
/// De aquí salen los puntos (Resultados y Clasificación).
final partidosJugadosProvider = FutureProvider<List<Partido>>((ref) async {
  final partidos = await ref.watch(partidosRepositoryProvider).cargar();
  return partidos.where((p) => p.jugado).toList();
});
