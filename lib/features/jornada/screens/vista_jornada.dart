import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../bienvenida/bienvenida.dart';
import '../models/partido.dart';
import '../providers/partidos_provider.dart';
import '../providers/pronosticos_provider.dart';
import '../widgets/partido_card.dart';

/// Pestaña Jornada: lista de partidos leída de assets/data/partidos.json.
/// Sin Scaffold: el de la ShellRoute ya pone la AppBar y la barra inferior.
class VistaJornada extends ConsumerStatefulWidget {
  const VistaJornada({super.key});

  @override
  ConsumerState<VistaJornada> createState() => _VistaJornadaState();
}

class _VistaJornadaState extends ConsumerState<VistaJornada> {
  // El Future se crea UNA vez en initState, nunca dentro de build():
  // si no, cada repintado volvería a leer el JSON.
  late Future<List<Partido>> _partidos;

  @override
  void initState() {
    super.initState();
    _partidos = _cargar();
  }

  Future<List<Partido>> _cargar() =>
      ref.read(partidosRepositoryProvider).cargar();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Partido>>(
      future: _partidos,
      builder: (context, snapshot) {
        // 1) Cargando
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }

        // 2) Error
        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 12,
              children: [
                const Text('No se pudieron cargar los partidos'),
                FilledButton(
                  onPressed: () => setState(() => _partidos = _cargar()),
                  child: const Text('Reintentar'),
                ),
              ],
            ),
          );
        }

        // 3) Datos
        final partidos = snapshot.data!;
        if (partidos.isEmpty) {
          return const Center(child: Text('No hay partidos en esta jornada'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          // +1: la primera fila es la cabecera
          itemCount: partidos.length + 1,
          itemBuilder: (context, i) {
            if (i == 0) return _Cabecera(partidos: partidos);
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: PartidoCard(partido: partidos[i - 1]),
            );
          },
        );
      },
    );
  }
}

class _Cabecera extends ConsumerWidget {
  const _Cabecera({required this.partidos});

  final List<Partido> partidos;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texto = Theme.of(context).textTheme;
    final colores = Theme.of(context).colorScheme;
    final alias = ref.watch(aliasProvider);
    final hechos = ref.watch(pronosticosProvider).length;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          Text(
            'Jornada ${partidos.first.jornada}',
            style: texto.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          Text(
            'Hola, $alias. Pon tu pronóstico para cada partido: '
            'se guarda al momento.',
            style: texto.bodyMedium?.copyWith(color: colores.onSurfaceVariant),
          ),
          Text(
            'Llevas $hechos de ${partidos.length} pronósticos',
            style: texto.labelLarge?.copyWith(color: colores.primary),
          ),
        ],
      ),
    );
  }
}
