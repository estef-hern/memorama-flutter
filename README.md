# Memorama

Aplicación móvil desarrollada con Flutter y Dart que implementa el clásico juego de memorama. El usuario debe encontrar todas las parejas de cartas iguales, utilizando imágenes de diferentes categorías y seleccionando el nivel de dificultad.

El proyecto está orientado al aprendizaje del desarrollo móvil, la gestión de estado, la organización por capas y el almacenamiento local de información.

## Características principales

- Cuatro categorías de imágenes: peces, flores, frutas y banderas.
- Tres niveles de dificultad:
    - **Básico:** 4 parejas, 8 cartas.
    - **Intermedio:** 6 parejas, 12 cartas.
    - **Avanzado:** 8 parejas, 16 cartas.
- Selección aleatoria de imágenes y posición de las cartas.
- Conteo de movimientos realizados durante la partida.
- Verificación automática de parejas.
- Las cartas que no coinciden se ocultan después de 2 segundos.
- Las parejas encontradas dejan de mostrarse como cartas activas.
- Pantalla de resultados al finalizar la partida.
- Opción para volver a jugar con la misma categoría y dificultad.
- Historial de partidas guardadas localmente.
- Visualización de categoría, dificultad, movimientos y fecha de cada partida.
- Eliminación individual de registros o limpieza completa del historial.
- Interfaz adaptable a diferentes tamaños y orientaciones de pantalla.

## Tecnologías utilizadas

| Tecnología | Uso |
|---|---|
| Flutter | Desarrollo de la interfaz y aplicación móvil |
| Dart | Lenguaje de programación |
| MobX | Gestión reactiva del estado |
| flutter_mobx | Integración de MobX con Flutter |
| GetIt | Inyección de dependencias |
| SQLite (sqflite) | Persistencia local del historial |
| path | Manejo de rutas de archivos y bases de datos |
| build_runner | Generación de código |
| mobx_codegen | Generación de código para MobX |
| flutter_test | Pruebas automatizadas de widgets |

## Arquitectura del proyecto

El proyecto utiliza una arquitectura inspirada en Clean Architecture y organizada por funcionalidades (Feature-first). Su estructura separa las responsabilidades en tres capas principales:

### Domain

Contiene la lógica central del juego y del historial, independientemente de la interfaz o del almacenamiento.

Incluye:

- Entidades.
- Contratos de repositorios.
- Casos de uso.

### Data

Se encarga de implementar el acceso a los datos y las operaciones de persistencia.

Incluye:

- Fuentes de datos para las imágenes locales.
- Base de datos SQLite.
- Modelos de datos.
- Implementaciones de repositorios.

### Presentation

Contiene los elementos visuales y la gestión del estado de la aplicación.

Incluye:

- Pantallas.
- ViewModels.
- Gestión reactiva mediante MobX.

La inyección de dependencias se centraliza en `lib/core/di/injection.dart`, utilizando GetIt para registrar y proporcionar las instancias necesarias.

## Estructura del proyecto

```text
memorama/
├── assets/
│   └── images/
│       ├── peces/
│       ├── flores/
│       ├── frutas/
│       └── banderas/
│
├── lib/
│   ├── core/
│   │   └── di/
│   │       └── injection.dart
│   │
│   ├── features/
│   │   ├── memorama/
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   ├── repositories/
│   │   │   │   └── use_cases/
│   │   │   │
│   │   │   ├── data/
│   │   │   │   ├── datasources/
│   │   │   │   └── repositories/
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── screens/
│   │   │       └── viewmodels/
│   │   │
│   │   └── history/
│   │       ├── domain/
│   │       │   ├── entities/
│   │       │   ├── repositories/
│   │       │   └── use_cases/
│   │       │
│   │       ├── data/
│   │       │   ├── datasources/
│   │       │   ├── models/
│   │       │   └── repositories/
│   │       │
│   │       └── presentation/
│   │           ├── screens/
│   │           └── viewmodels/
│   │
│   └── main.dart
│
├── test/
│   └── widget_test.dart
│
├── pubspec.yaml
├── pubspec.lock
├── analysis_options.yaml
└── README.md
```

## Flujo de la aplicación

1. El usuario accede a la pantalla principal.
2. Selecciona la opción de jugar.
3. Elige una categoría de imágenes.
4. Selecciona el nivel de dificultad.
5. Se genera una partida con imágenes seleccionadas aleatoriamente y dos cartas por cada imagen.
6. El usuario voltea las cartas e intenta encontrar las parejas.
7. La aplicación contabiliza los movimientos y comprueba las coincidencias.
8. Al encontrar todas las parejas, se muestra la pantalla de resultados.
9. El resultado se guarda en el historial local.
10. El usuario puede volver a jugar, regresar al menú o consultar el historial.

## Almacenamiento local

La aplicación utiliza SQLite para guardar los resultados de las partidas.

La tabla `game_history` almacena:

- `id`: identificador del registro.
- `category`: categoría utilizada.
- `difficulty`: dificultad seleccionada.
- `moves`: movimientos realizados.
- `playedAt`: fecha y hora de la partida.

La base de datos se crea automáticamente en el dispositivo y permite guardar, consultar y eliminar registros.

Las imágenes se encuentran dentro de los recursos locales de la aplicación, por lo que no es necesario descargarlas durante el juego.

## Requisitos

- Flutter SDK.
- Dart SDK compatible con el proyecto.
- IntelliJ IDEA o Android Studio con soporte para Flutter.
- Emulador Android o dispositivo físico.

Compatibilidad con Dart SDK `^3.13.1`.

## Instalación y ejecución

1. Clonar el repositorio:

```bash
git clone https://github.com/estef-hern/memorama-flutter.git
```

2. Acceder al directorio:

```bash
cd memorama
```

3. Instalar las dependencias:

```bash
flutter pub get
```

4. Ejecutar la aplicación:

```bash
flutter run
```

## Pruebas y análisis

Ejecutar las pruebas automatizadas:

```bash
flutter test
```

Analizar el proyecto para detectar errores y advertencias:

```bash
flutter analyze
```

## Consideraciones

- La aplicación no requiere autenticación.
- No utiliza backend ni servicios web.
- Las imágenes y los resultados se gestionan localmente.
- El historial permanece almacenado en el dispositivo.
- El proyecto utiliza una organización por capas para facilitar el mantenimiento y la separación de responsabilidades.


