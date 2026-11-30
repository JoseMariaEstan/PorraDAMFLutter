import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/equipo.dart';
import '../data/equipos_repository.dart';

final equiposRepositoryProvider = Provider<EquiposRepository>(
  (ref) => EquiposRepository(),
);

/// Los equipos de la liga, leídos una vez y guardados por Riverpod.
final equiposProvider = FutureProvider<List<Equipo>>(
  (ref) => ref.watch(equiposRepositoryProvider).cargar(),
);
