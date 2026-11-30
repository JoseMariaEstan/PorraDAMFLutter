import 'package:flutter/material.dart';

import '../../../core/models/equipo.dart';
import '../../../core/widgets/escudo_equipo.dart';
import '../../jornada/jornada.dart';

/// Tarjeta con el resultado oficial, tu porra y los puntos que te ha dado.
class PartidoResultadoCard extends StatelessWidget {
  const PartidoResultadoCard({
    super.key,
    required this.partido,
    required this.pronostico,
    required this.puntos,
  });

  final Partido partido;
  final Pronostico? pronostico; // null = no hizo pronóstico
  final int? puntos; // null = sin pronóstico, no puntúa

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final p = pronostico;

    return Card(
      margin: EdgeInsets.zero,
      elevation: 2,
      color: tema.colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          spacing: 12,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 6,
                children: [
                  _FilaResultado(
                      equipo: partido.local, goles: partido.golesLocal),
                  _FilaResultado(
                      equipo: partido.visitante,
                      goles: partido.golesVisitante),
                  Text(
                    p == null
                        ? 'No hiciste pronóstico'
                        : 'Tu porra: ${p.local} - ${p.visitante}',
                    style: tema.textTheme.labelMedium?.copyWith(
                      color: tema.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              puntos == null ? '–' : '+$puntos',
              style: tema.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: (puntos ?? 0) > 0
                    ? tema.colorScheme.primary
                    : tema.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilaResultado extends StatelessWidget {
  const _FilaResultado({required this.equipo, required this.goles});

  final Equipo equipo;
  final int? goles;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        EscudoEquipo(
            iniciales: equipo.iniciales, color: equipo.color, tamano: 28),
        Expanded(child: Text(equipo.nombre)),
        Text(
          goles?.toString() ?? '-',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
