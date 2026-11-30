/// Pronóstico del jugador para un partido (inmutable).
class Pronostico {
  const Pronostico({
    required this.partidoId,
    required this.local,
    required this.visitante,
  });

  final int partidoId;
  final int local; // goles que pronosticas al equipo local
  final int visitante; // goles que pronosticas al visitante

  Pronostico copyWith({int? local, int? visitante}) => Pronostico(
        partidoId: partidoId,
        local: local ?? this.local,
        visitante: visitante ?? this.visitante,
      );
}
