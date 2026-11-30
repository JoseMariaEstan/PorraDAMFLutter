import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../clasificacion/clasificacion.dart';
import '../../jornada/jornada.dart';
import '../widgets/partido_resultado_card.dart';

/// Pestaña Resultados: los partidos ya jugados, tu porra y tus puntos.
/// Todo sale de providers: si cambias un pronóstico en Jornada, aquí
/// se recalcula solo.
class VistaResultados extends ConsumerWidget {
  const VistaResultados({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final jugados = ref.watch(partidosJugadosProvider);
    final pronosticos = ref.watch(pronosticosProvider);
    final total = ref.watch(puntosTotalesProvider);

    // partidosJugadosProvider es un FutureProvider: when() obliga a pintar
    // los tres estados (cargando, error y datos).
    return jugados.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            const Text('No se pudieron cargar los resultados'),
            FilledButton(
              onPressed: () => ref.invalidate(partidosJugadosProvider),
              child: const Text('Reintentar'),
            ),
          ],
        ),
      ),
      data: (partidos) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Cabecera(total: total, jugados: partidos.length),
          const SizedBox(height: 12),
          for (final partido in partidos) ...[
            PartidoResultadoCard(
              partido: partido,
              pronostico: pronosticos[partido.id],
              // Sin pronóstico no hay puntos (se pinta «–»)
              puntos: pronosticos[partido.id] == null
                  ? null
                  : puntosDe(pronosticos[partido.id]!, partido),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class _Cabecera extends StatelessWidget {
  const _Cabecera({required this.total, required this.jugados});

  final int total;
  final int jugados;

  @override
  Widget build(BuildContext context) {
    final texto = Theme.of(context).textTheme;
    final colores = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Text(
          'Partidos jugados',
          style: texto.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        Text(
          '$jugados con resultado oficial · Has sumado $total puntos',
          style: texto.bodyMedium?.copyWith(color: colores.onSurfaceVariant),
        ),
      ],
    );
  }
}
