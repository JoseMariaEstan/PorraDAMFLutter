import 'dart:convert';

import 'package:flutter/services.dart';

import '../../../core/models/equipo.dart';

/// Lee los equipos de assets/data/equipos.json.
class EquiposRepository {
  EquiposRepository({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  static const _ruta = 'assets/data/equipos.json';

  Future<List<Equipo>> cargar() async {
    final texto = await _bundle.loadString(_ruta);
    final lista = jsonDecode(texto) as List<dynamic>;
    return lista
        .map((e) => Equipo.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
