import '../../../core/models/equipo.dart';

/// Un partido de la jornada. Los goles son null si aún no se ha jugado.
class Partido {
  const Partido({
    required this.id,
    required this.jornada,
    required this.local,
    required this.visitante,
    this.golesLocal,
    this.golesVisitante,
  });

  final int id;
  final int jornada;
  final Equipo local;
  final Equipo visitante;
  final int? golesLocal;
  final int? golesVisitante;

  bool get jugado => golesLocal != null && golesVisitante != null;

  /// Convierte un elemento de assets/data/partidos.json en un Partido.
  /// Cada equipo es un objeto anidado, así que se usa Equipo.fromJson.
  factory Partido.fromJson(Map<String, dynamic> json) => Partido(
        id: json['id'] as int,
        jornada: json['jornada'] as int,
        local: Equipo.fromJson(json['local'] as Map<String, dynamic>),
        visitante: Equipo.fromJson(json['visitante'] as Map<String, dynamic>),
        golesLocal: json['golesLocal'] as int?, // null = sin jugar
        golesVisitante: json['golesVisitante'] as int?,
      );
}
