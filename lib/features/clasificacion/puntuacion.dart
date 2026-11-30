import '../jornada/jornada.dart';

/// Puntos de un pronóstico frente al resultado oficial. Función pura:
/// sin Flutter ni providers, así se prueba con un test en segundos.
///
///  - 8 puntos por acertar el resultado exacto.
///  - Si no es exacto: +2 por acertar el 1X2 y +2 por cada equipo
///    cuyos goles hayas acertado.
///
/// [r] tiene que estar jugado (goles no null).
int puntosDe(Pronostico p, Partido r) {
  final gl = r.golesLocal!, gv = r.golesVisitante!;
  if (p.local == gl && p.visitante == gv) return 8; // resultado exacto

  var puntos = 0;
  if ((p.local - p.visitante).sign == (gl - gv).sign) puntos += 2; // 1X2
  if (p.local == gl) puntos += 2;
  if (p.visitante == gv) puntos += 2;
  return puntos;
}
