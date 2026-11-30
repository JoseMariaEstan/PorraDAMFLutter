import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Alias del jugador. Vacío = todavía no ha entrado (el router lo usa
/// para mandarle a la bienvenida).
class AliasNotifier extends Notifier<String> {
  @override
  String build() => ''; // estado inicial: sin alias

  void cambiar(String alias) => state = alias.trim();

  void salir() => state = '';
}

final aliasProvider = NotifierProvider<AliasNotifier, String>(
  AliasNotifier.new,
);
