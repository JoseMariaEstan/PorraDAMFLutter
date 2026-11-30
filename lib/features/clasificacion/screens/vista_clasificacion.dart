import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../bienvenida/bienvenida.dart';
import '../providers/clasificacion_provider.dart';
import '../widgets/fila_clasificacion.dart';

/// Pestaña Clasificación: ranking general con tu fila resaltada.
/// Tus puntos vienen de puntosTotalesProvider (a través de
/// clasificacionProvider), así que tu posición cambia sola.
class VistaClasificacion extends ConsumerWidget {
  const VistaClasificacion({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texto = Theme.of(context).textTheme;
    final colores = Theme.of(context).colorScheme;
    final ranking = ref.watch(clasificacionProvider);
    final sala = ref.watch(salaProvider);

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: ranking.length + 1, // +1: la cabecera
      itemBuilder: (context, i) {
        if (i == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Text(
                  'Clasificación general',
                  style: texto.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                Text(
                  'Sala $sala · ${ranking.length} participantes',
                  style: texto.bodyMedium
                      ?.copyWith(color: colores.onSurfaceVariant),
                ),
              ],
            ),
          );
        }

        final participante = ranking[i - 1];
        return Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: FilaClasificacion(
            posicion: i,
            alias: participante.alias,
            puntos: participante.puntos,
            esYo: participante.esYo,
          ),
        );
      },
    );
  }
}
