import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/equipo.dart';
import '../../../core/widgets/escudo_equipo.dart';
import '../../../core/widgets/marcador_selector.dart';
import '../models/partido.dart';
import '../models/pronostico.dart';
import '../providers/pronosticos_provider.dart';

/// Tarjeta de un partido con un selector de goles para cada equipo.
/// Lee su pronóstico de pronosticosProvider y lo guarda al momento.
class PartidoCard extends ConsumerWidget {
  const PartidoCard({super.key, required this.partido});

  final Partido partido;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    // watch: leer y escuchar (la tarjeta se repinta al cambiar su pronóstico)
    final pronostico = ref.watch(pronosticosProvider)[partido.id];
    final actual = pronostico ??
        Pronostico(partidoId: partido.id, local: 0, visitante: 0);

    // read(...notifier): llamar a un método una vez, sin escuchar
    void guardar(Pronostico p) =>
        ref.read(pronosticosProvider.notifier).guardar(p);

    return Card(
      margin: EdgeInsets.zero,
      elevation: 2,
      color: tema.colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Column(
          spacing: 12,
          children: [
            _FilaEquipoSelector(
              equipo: partido.local,
              goles: actual.local,
              onCambio: (g) => guardar(actual.copyWith(local: g)),
            ),
            const Divider(height: 1),
            _FilaEquipoSelector(
              equipo: partido.visitante,
              goles: actual.visitante,
              onCambio: (g) => guardar(actual.copyWith(visitante: g)),
            ),
            Row(
              children: [
                Icon(
                  pronostico == null
                      ? Icons.radio_button_unchecked
                      : Icons.check_circle,
                  size: 18,
                  color: pronostico == null
                      ? tema.colorScheme.onSurfaceVariant
                      : tema.colorScheme.primary,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    pronostico == null
                        ? 'Sin pronóstico'
                        : 'Guardado: ${pronostico.local} - ${pronostico.visitante}',
                    style: tema.textTheme.labelMedium?.copyWith(
                      color: tema.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                if (pronostico != null)
                  TextButton.icon(
                    onPressed: () => ref
                        .read(pronosticosProvider.notifier)
                        .borrar(partido.id),
                    icon: const Icon(Icons.delete_outline, size: 18),
                    label: const Text('Borrar'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FilaEquipoSelector extends StatelessWidget {
  const _FilaEquipoSelector({
    required this.equipo,
    required this.goles,
    required this.onCambio,
  });

  final Equipo equipo;
  final int goles;
  final ValueChanged<int> onCambio;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        EscudoEquipo(iniciales: equipo.iniciales, color: equipo.color),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            equipo.nombre,
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        MarcadorSelector(goles: goles, onCambio: onCambio),
      ],
    );
  }
}
