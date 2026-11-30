# Porra DAM (Flutter)

Versión en Flutter de [PorraDamKotlin](https://github.com/JoseMariaEstan/PorraDamKotlin): bienvenida con alias y sala, y las pestañas Jornada, Resultados, Clasificación y Equipos.

**Fase 2 (UT3):** estado compartido con Riverpod y navegación con go_router.

## Primera vez: generar la carpeta `android/`

El repositorio solo guarda el código Dart y los recursos. Las carpetas de plataforma se generan con **tu** versión de Flutter, desde la raíz del proyecto:

```bash
flutter create --org org.elcampico --project-name porra_dam --platforms android .
flutter pub get
flutter run
flutter test
```

`flutter create .` **no sobrescribe** lo que ya existe (`lib/`, `pubspec.yaml`, `test/`): solo añade lo que falta.

## Requisitos de la práctica y dónde están

| Pantalla | Qué hace | Dónde |
|---|---|---|
| Bienvenida | `Form` con `TextFormField` + `validator` (alias de 3 a 15 caracteres, sala obligatoria). Al enviar: `validate()` → `save()` → guarda en `aliasProvider` (`NotifierProvider`) y `context.go('/jornada')`. | `features/bienvenida/` |
| Redirect | Sin alias, cualquier ruta lleva a `/bienvenida`; con alias, `/bienvenida` lleva a `/jornada`. | `app/router.dart` |
| Jornada | `FutureBuilder` sobre `PartidosRepository.cargar()`, que lee `assets/data/partidos.json` con `Partido.fromJson`. `ListView.builder` con una tarjeta por partido. Cada pronóstico se guarda en `pronosticosProvider` (con `guardar` y `borrar`). | `features/jornada/` |
| Resultados | Partidos ya jugados (`partidosJugadosProvider`), tu porra y los puntos de cada uno con `puntosDe`. | `features/resultados/` |
| Clasificación | `puntosTotalesProvider` (derivado de pronósticos + partidos jugados) y `clasificacionProvider`, que ordena el ranking con tu fila. | `features/clasificacion/` |
| Estructura | `ShellRoute` con un único `Scaffold` y `NavigationBar` (`ScaffoldPrincipal`); la Bienvenida va fuera. | `app/router.dart`, `app/shell/` |
| Extra | Pestaña Equipos: `CircleAvatar` de color con iniciales, leídos de `assets/data/equipos.json`. | `features/equipos/` |

## Estructura (feature-first)

```
assets/data/                partidos.json, equipos.json
lib/
├─ main.dart                ProviderScope
├─ app/
│  ├─ app.dart              MaterialApp.router
│  ├─ router.dart           routerProvider: redirect + ShellRoute
│  ├─ theme.dart
│  └─ shell/                destinos.dart, scaffold_principal.dart (el único Scaffold)
├─ core/
│  ├─ models/equipo.dart    Equipo.fromJson
│  └─ widgets/              con_fondo, escudo_equipo (CircleAvatar), marcador_selector
└─ features/
   ├─ bienvenida/           providers/ (alias, sala) · screens/
   ├─ jornada/              models/ (partido, pronostico) · data/ · providers/ · screens/ · widgets/
   ├─ resultados/           screens/ · widgets/
   ├─ clasificacion/        puntuacion.dart (puntosDe) · providers/ · data/ · models/ · screens/ · widgets/
   └─ equipos/              data/ · providers/ · screens/
```

Cada feature tiene un *barrel* (`jornada.dart`, `clasificacion.dart`…) y las demás la importan solo a través de él.

## Cómo probarlo

1. Abre la app: como no hay alias, el `redirect` te lleva a la Bienvenida.
2. Pulsa «Entrar» con los campos vacíos: salen los errores de validación.
3. Entra y pon pronósticos en Jornada. Los partidos 1–4 ya tienen resultado en el JSON, así que puntúan.
4. Mira cómo cambian los puntos en la AppBar, en Resultados y tu posición en Clasificación.
5. El botón de salir de la AppBar borra el alias y te devuelve a la Bienvenida.

## Puntuación

- 8 puntos por acertar el resultado exacto.
- Si no es exacto: +2 por acertar el 1X2 y +2 por cada equipo cuyos goles aciertes.

`puntosDe` es una función pura y tiene sus tests en `test/puntuacion_test.dart`.

## Versiones

- `flutter_riverpod: ^3.0.0`
- `go_router: ">=16.0.0 <19.0.0"`: la 18 pide Flutter 3.44; con un Flutter anterior, `pub get` elige la 16 o la 17 y el código funciona igual.
