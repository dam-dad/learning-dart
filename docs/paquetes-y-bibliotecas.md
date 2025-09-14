# Paquetes y bibliotecas

Dart usa el gestor de paquetes `pub` (integrado en el comando `dart`) y el registro `pub.dev`. La configuración del proyecto y dependencias se define en `pubspec.yaml`.

## `pubspec.yaml`

Ejemplo mínimo:

```yaml
name: ejemplo_app
description: Ejemplo con dependencias
version: 0.1.0
environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  http: ^1.2.0

dev_dependencies:
  lints: ^3.0.0
```

Reglas de versiones (SemVer):

- `^1.2.3` acepta actualizaciones menores/patch sin romper (`>=1.2.3 <2.0.0`).
- `~1.2.3` fija mayor y menor (`>=1.2.3 <1.3.0`).
- Rango: `>=1.0.0 <2.0.0`.

## Comandos `dart pub`

```bash
dart pub add http              # añade dependencia
dart pub add --dev lints       # añade dev_dependency
dart pub remove http           # elimina
dart pub get                   # resuelve/descarga dependencias
dart pub upgrade               # actualiza a últimas compatibles
dart pub outdated              # muestra disponibles vs usadas
```

## Importar paquetes y archivos

```dart
// Desde paquetes (lib/)
import 'package:http/http.dart' as http;

// Importes relativos dentro del paquete
import 'src/util.dart';

// Mostrar/Ocultar símbolos
import 'package:mi_paquete/mi_paquete.dart' show Cliente;
import 'package:mi_paquete/mi_paquete.dart' hide Interno;
```

## Exportar y organizar una biblioteca

Estructura típica:

```
mi_paquete/
  lib/
    mi_paquete.dart        # punto de entrada (barrel)
    src/
      cliente.dart
      util.dart
```

Barrel `lib/mi_paquete.dart`:

```dart
library mi_paquete;

export 'src/cliente.dart' show Cliente;
export 'src/util.dart';
```

## Partes de una misma librería (`part`)

Permite dividir una librería en múltiples archivos manteniendo el mismo espacio de nombres.

```dart
// lib/figuras.dart
library figuras;
part 'figuras_circulo.dart';
part 'figuras_rect.dart';

// lib/figuras_circulo.dart
part of figuras;
class Circulo {}

// lib/figuras_rect.dart
part of figuras;
class Rectangulo {}
```

## Ejecutables (`bin/`) y `dart run`

Coloca tus CLIs en `bin/`.

```bash
dart run                   # ejecuta el principal (bin/<name>.dart)
dart run bin/util.dart     # ejecuta uno específico
```

## Publicación (opcional)

Buenas prácticas antes de publicar en `pub.dev`:

- Completa `description`, `homepage`, `repository` y licencia.
- Incluye `README.md`, `CHANGELOG.md`, `example/` y pruebas.
- Verifica con `dart pub publish --dry-run`.

> Para estilos de código y herramientas, revisa [Herramientas](./herramientas.md).

## Ejemplos rápidos

```dart
import 'dart:convert';
import 'package:http/http.dart' as http;

Future<void> main() async {
  final res = await http.get(Uri.parse('https://httpbin.org/json'));
  if (res.statusCode == 200) {
    final data = jsonDecode(res.body);
    print(data['slideshow']?['title']);
  } else {
    throw Exception('HTTP ${res.statusCode}');
  }
}
```

## Ejercicios

1) Añade `http` como dependencia y realiza una petición GET a una API pública, imprimiendo el estado y un campo del JSON.

2) Crea una estructura de paquete con `lib/src/...` y un barrel `lib/mi_paquete.dart` que exporte símbolos específicos con `show`.

3) Divide una librería en partes con `part`/`part of` y usa tipos de ambas partes en el mismo archivo cliente.

4) Usa `dart pub outdated` y `dart pub upgrade` para explorar y actualizar dependencias (documenta el resultado en el README del proyecto de ejemplo).

5) Escribe un pequeño ejecutable en `bin/` que consuma una función de `lib/` y acepte argumentos de línea de comandos.

6) Define rangos de versión en `pubspec.yaml` para dos dependencias y explica cuándo `dart pub get` las actualizará.

7) Usa `hide`/`show` en imports para controlar la API visible y demuestra un conflicto de nombres resuelto con alias (`as`).

8) Haz un `--dry-run` de publicación y corrige los avisos que reporte en un proyecto de prueba.
