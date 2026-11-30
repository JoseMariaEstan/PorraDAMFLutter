import 'package:flutter/material.dart';

/// Pestañas de la barra inferior. Ruta, título e icono en un solo sitio:
/// el router y la NavigationBar leen de aquí.
enum Destino {
  jornada('/jornada', 'Jornada', Icons.date_range),
  resultados('/resultados', 'Resultados', Icons.check_circle),
  clasificacion('/clasificacion', 'Clasificación', Icons.star),
  equipos('/equipos', 'Equipos', Icons.shield);

  const Destino(this.ruta, this.titulo, this.icono);

  final String ruta;
  final String titulo;
  final IconData icono;

  /// La pestaña que corresponde a una dirección (por defecto, Jornada).
  static Destino desdeRuta(String ruta) => Destino.values.firstWhere(
        (d) => ruta.startsWith(d.ruta),
        orElse: () => Destino.jornada,
      );
}
