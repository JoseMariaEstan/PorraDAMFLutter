import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/alias_provider.dart';
import '../providers/sala_provider.dart';

/// Pantalla de entrada: un Form con alias y sala.
/// Al enviar: valida, guarda en los providers y va a la app.
/// Es una pantalla completa (fuera de la ShellRoute), con su propio Scaffold.
class PantallaBienvenida extends ConsumerStatefulWidget {
  const PantallaBienvenida({super.key});

  @override
  ConsumerState<PantallaBienvenida> createState() =>
      _PantallaBienvenidaState();
}

class _PantallaBienvenidaState extends ConsumerState<PantallaBienvenida> {
  final _formKey = GlobalKey<FormState>();

  // En un Form no hacen falta controllers: onSaved rellena estas variables.
  String _alias = '';
  String _sala = '';

  void _entrar() {
    final form = _formKey.currentState!;
    if (!form.validate()) return; // 1. ¿válido?
    form.save(); // 2. rellena _alias y _sala

    // 3. guardar en los providers y entrar
    ref.read(aliasProvider.notifier).cambiar(_alias);
    ref.read(salaProvider.notifier).cambiar(_sala);
    context.go('/jornada');
  }

  String? _validarAlias(String? valor) {
    final alias = (valor ?? '').trim();
    if (alias.isEmpty) return 'Escribe tu alias';
    if (alias.length < 3) return 'Mínimo 3 caracteres';
    if (alias.length > 15) return 'Máximo 15 caracteres';
    return null;
  }

  String? _validarSala(String? valor) {
    if ((valor ?? '').trim().isEmpty) return 'Escribe tu sala';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final etiqueta = tema.textTheme.bodyLarge?.copyWith(
      color: tema.colorScheme.onSurface.withValues(alpha: 0.85),
      fontWeight: FontWeight.w900,
    );

    // Scaffold transparente: deja ver el fondo y gestiona el teclado.
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, restricciones) => SingleChildScrollView(
            padding: const EdgeInsets.all(30),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: restricciones.maxHeight - 60,
              ),
              child: Column(
                // Arrangement.Bottom: todo pegado abajo
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text.rich(
                    TextSpan(
                      text: 'Porra ',
                      children: [
                        TextSpan(
                          text: 'DAM',
                          style: TextStyle(color: Color(0xFFA5FFCF)),
                        ),
                      ],
                    ),
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 55,
                    ),
                  ),
                  Text(
                    'Pronostica los partidos de cada jornada y compite con tu clase.\n¿Quién acertará más?',
                    style: tema.textTheme.bodyLarge?.copyWith(
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Card(
                    margin: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    color: tema.colorScheme.surface.withValues(alpha: 0.92),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Form(
                        key: _formKey,
                        // Valida cada campo en cuanto el usuario lo toca
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(5),
                              child: Text('Tu alias', style: etiqueta),
                            ),
                            TextFormField(
                              textInputAction: TextInputAction.next,
                              decoration: const InputDecoration(
                                labelText: 'Escribe tu nombre o alias',
                                prefixIcon: Icon(Icons.person),
                                border: OutlineInputBorder(),
                              ),
                              validator: _validarAlias,
                              onSaved: (v) => _alias = v!.trim(),
                            ),
                            const SizedBox(height: 20),
                            Text('Sala', style: etiqueta),
                            const SizedBox(height: 5),
                            TextFormField(
                              textInputAction: TextInputAction.done,
                              decoration: const InputDecoration(
                                labelText: 'p. ej. 1A - DAM - 2026',
                                prefixIcon: Icon(Icons.people),
                                border: OutlineInputBorder(),
                              ),
                              validator: _validarSala,
                              onSaved: (v) => _sala = v!.trim(),
                              onFieldSubmitted: (_) => _entrar(),
                            ),
                            const SizedBox(height: 30),
                            SizedBox(
                              height: 60,
                              child: FilledButton(
                                onPressed: _entrar,
                                style: FilledButton.styleFrom(
                                  backgroundColor: Colors.black,
                                  foregroundColor: Colors.white,
                                ),
                                child: const Text(
                                  'Entrar en la porra ->',
                                  style: TextStyle(fontSize: 20),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
