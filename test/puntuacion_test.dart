import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:porra_dam/core/models/equipo.dart';
import 'package:porra_dam/features/clasificacion/puntuacion.dart';
import 'package:porra_dam/features/jornada/jornada.dart';

void main() {
  const a = Equipo(nombre: 'A', iniciales: 'A', color: Colors.red);
  const b = Equipo(nombre: 'B', iniciales: 'B', color: Colors.blue);

  // Resultado oficial: 2 - 1
  const resultado = Partido(
    id: 1,
    jornada: 1,
    local: a,
    visitante: b,
    golesLocal: 2,
    golesVisitante: 1,
  );

  Pronostico porra(int local, int visitante) =>
      Pronostico(partidoId: 1, local: local, visitante: visitante);

  test('resultado exacto vale 8 puntos', () {
    expect(puntosDe(porra(2, 1), resultado), 8);
  });

  test('1X2 y goles del local valen 4 puntos', () {
    expect(puntosDe(porra(2, 0), resultado), 4);
  });

  test('solo acertar el ganador vale 2 puntos', () {
    expect(puntosDe(porra(3, 0), resultado), 2);
  });

  test('fallar el 1X2 pero acertar los goles del visitante vale 2', () {
    expect(puntosDe(porra(1, 1), resultado), 2);
  });

  test('fallarlo todo vale 0 puntos', () {
    expect(puntosDe(porra(0, 3), resultado), 0);
  });

  test('Partido.fromJson acepta null en los goles', () {
    final partido = Partido.fromJson({
      'id': 5,
      'jornada': 1,
      'local': {'nombre': 'CD Salinas', 'iniciales': 'CS', 'color': '#37474F'},
      'visitante': {
        'nombre': 'Club Almendro',
        'iniciales': 'CL',
        'color': '#4E342E',
      },
      'golesLocal': null,
      'golesVisitante': null,
    });

    expect(partido.jugado, isFalse);
    expect(partido.local.color, const Color(0xFF37474F));
  });
}
