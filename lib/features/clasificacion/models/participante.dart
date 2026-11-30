/// Fila de la clasificación general.
class Participante {
  const Participante({
    required this.alias,
    required this.puntos,
    this.esYo = false,
  });

  final String alias;
  final int puntos;
  final bool esYo; // true = la fila del jugador, se resalta
}
