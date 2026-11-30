import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Sala (grupo de clase) que el jugador escribe en la bienvenida.
/// Un provider, una responsabilidad: va aparte del alias.
class SalaNotifier extends Notifier<String> {
  @override
  String build() => '';

  void cambiar(String sala) => state = sala.trim();

  void salir() => state = '';
}

final salaProvider = NotifierProvider<SalaNotifier, String>(
  SalaNotifier.new,
);
