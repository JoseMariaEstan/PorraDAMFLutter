import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'router.dart';
import 'theme.dart';

/// Widget raíz. Con go_router se usa MaterialApp.router y ya no hay home:
/// la primera pantalla la deciden initialLocation y redirect.
class PorraApp extends ConsumerWidget {
  const PorraApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Porra DAM',
      debugShowCheckedModeBanner: false,
      theme: temaPorra(Brightness.light),
      darkTheme: temaPorra(Brightness.dark),
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}
