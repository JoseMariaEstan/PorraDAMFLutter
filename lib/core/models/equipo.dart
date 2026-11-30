import 'package:flutter/material.dart';

/// Un equipo. Lo usan Jornada (dentro de cada partido) y Equipos.
class Equipo {
  const Equipo({
    required this.nombre,
    required this.iniciales,
    required this.color,
  });

  final String nombre;
  final String iniciales;
  final Color color;

  /// Del JSON `{ "nombre": ..., "iniciales": ..., "color": "#B3261E" }`.
  factory Equipo.fromJson(Map<String, dynamic> json) => Equipo(
        nombre: json['nombre'] as String,
        iniciales: json['iniciales'] as String,
        color: _colorDesdeHex(json['color'] as String),
      );

  /// '#B3261E' → Color(0xFFB3261E)
  static Color _colorDesdeHex(String hex) =>
      Color(int.parse(hex.replaceFirst('#', ''), radix: 16) | 0xFF000000);
}
