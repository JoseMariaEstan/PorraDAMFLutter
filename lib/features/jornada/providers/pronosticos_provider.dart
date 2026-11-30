import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/pronostico.dart';

/// Pronósticos del jugador, por id de partido.
/// El estado es inmutable: cada cambio crea un mapa nuevo.
class PronosticosNotifier extends Notifier<Map<int, Pronostico>> {
  @override
  Map<int, Pronostico> build() => {}; // estado inicial: vacío

  void guardar(Pronostico p) {
    state = {...state, p.partidoId: p};
  }

  void borrar(int partidoId) {
    state = {...state}..remove(partidoId);
  }
}

final pronosticosProvider =
    NotifierProvider<PronosticosNotifier, Map<int, Pronostico>>(
  PronosticosNotifier.new,
);
