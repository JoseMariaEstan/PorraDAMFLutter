import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/equipos_provider.dart';

/// Pestaña Equipos (nota extra): cada equipo con un CircleAvatar de su
/// color y sus iniciales, a partir de assets/data/equipos.json.
class VistaEquipos extends ConsumerWidget {
  const VistaEquipos({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final equipos = ref.watch(equiposProvider);
    final texto = Theme.of(context).textTheme;

    return equipos.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            const Text('No se pudieron cargar los equipos'),
            FilledButton(
              onPressed: () => ref.invalidate(equiposProvider),
              child: const Text('Reintentar'),
            ),
          ],
        ),
      ),
      data: (lista) => ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: lista.length,
        separatorBuilder: (context, i) => const SizedBox(height: 8),
        itemBuilder: (context, i) {
          final equipo = lista[i];
          return Card(
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: equipo.color,
                foregroundColor: Colors.white,
                child: Text(
                  equipo.iniciales,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              title: Text(
                equipo.nombre,
                style: texto.titleMedium,
              ),
            ),
          );
        },
      ),
    );
  }
}
