import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/partido.dart';

/// Lee los partidos de assets/data/partidos.json.
/// La pantalla no sabe de dónde salen los datos: solo llama a cargar().
/// (En la fase 4 este archivo pasará a pedirlos a la API.)
class PartidosRepository {
  PartidosRepository({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  static const _ruta = 'assets/data/partidos.json';

  Future<List<Partido>> cargar() async {
    final texto = await _bundle.loadString(_ruta);
    final lista = jsonDecode(texto) as List<dynamic>;
    return lista
        .map((e) => Partido.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
