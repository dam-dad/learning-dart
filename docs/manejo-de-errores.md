# Manejo de errores

El manejo de errores en Dart se basa en excepciones. Distingue entre problemas recuperables (*Exception*) y fallos de programación (*Error*). Usa `try`/`catch`/`on`/`finally` para capturar y limpiar recursos.

## Lanzar y capturar excepciones

```dart
int dividir(int a, int b) {
  if (b == 0) throw ArgumentError('El divisor no puede ser 0');
  return a ~/ b; // división entera
}

void ejemplo() {
  try {
    print(dividir(10, 0));
  } on ArgumentError catch (e, st) {
    print('Argumento inválido: ${e.message}');
    print('Stack: $st');
  } catch (e, st) {
    // captura genérica
    print('Error inesperado: $e');
  } finally {
    print('Siempre se ejecuta (limpieza)');
  }
}
```

## Re-lanzar y propagar (`rethrow`)

```dart
void procesar() {
  try {
    // ...
  } catch (e) {
    // registrar y propagar
    print('Ocurrió: $e');
    rethrow; // mantiene el stack original
  }
}
```

## Excepciones personalizadas

```dart
class CredencialesInvalidas implements Exception {
  final String mensaje;
  CredencialesInvalidas([this.mensaje = 'Credenciales inválidas']);
  @override
  String toString() => 'CredencialesInvalidas: $mensaje';
}

void login(String user, String pass) {
  if (user.isEmpty || pass.isEmpty) {
    throw CredencialesInvalidas('Usuario/contraseña vacíos');
  }
  // ...
}
```

## `Error` vs `Exception`

- `Exception`: situaciones esperadas/recuperables (validaciones, IO, red...).
- `Error`: fallos de programación (null dereference, rango, asserts). No deberías capturarlos salvo para registrar y abortar.

## Limpieza de recursos con `finally`

```dart
import 'dart:io';

void copiarArchivo(String origen, String destino) {
  RandomAccessFile? inFile;
  RandomAccessFile? outFile;
  try {
    inFile = File(origen).openSync(mode: FileMode.read);
    outFile = File(destino).openSync(mode: FileMode.write);
    // ... copiar bytes
  } catch (e) {
    print('Fallo copiando: $e');
    rethrow;
  } finally {
    inFile?.closeSync();
    outFile?.closeSync();
  }
}
```

## Errores en código asíncrono

Con `async/await`, captura con `try/catch`. Con `Future.then`, usa `catchError`.

```dart
Future<void> ejemploAsync() async {
  try {
    final datos = await cargarDatos();
    print(datos);
  } catch (e) {
    print('Fallo al cargar: $e');
  }
}

Future<void> ejemploThen() {
  return cargarDatos()
      .then((datos) => print(datos))
      .catchError((e) => print('Fallo: $e'))
      .whenComplete(() => print('Hecho'));
}
```

## Buenas prácticas

- Lanza `Exception` específicas; evita `throw 'string'`.
- No uses excepciones para control de flujo normal.
- Mantén el stack original con `rethrow` cuando re-propagas.
- Agrega contexto al capturar (logging) y decide si puedes recuperar o debes abortar.

> Para programación asíncrona, revisa también [Asincronía](./asincronia.md).

## Ejercicios

1) Escribe una función `parseEdad(String)` que devuelva `int` o lance `FormatException` con un mensaje claro.

2) Crea `class RecursoCerrado implements Exception` y úsala al intentar operar con un recurso tras cerrarlo.

3) Implementa `leerArchivo(String path)` que capture `FileSystemException`, envuelva el mensaje y lo relance con más contexto.

4) Escribe `dividir(int a, int b)` que lance `ArgumentError` en `b==0` y agrega pruebas simples en `main` con `try/catch`.

5) Simula una llamada asíncrona que puede fallar aleatoriamente; maneja el error con `retry` simple (reintenta 3 veces antes de fallar definitivamente).

6) Demuestra `finally` asegurando el cierre de un recurso aunque ocurra una excepción.

7) Crea una excepción `ValidacionException` con varios campos (`campo`, `mensaje`) y úsala al validar un `Map` de entrada.

8) Usa `rethrow` para capturar, loguear y mantener el stack al propagar una excepción en una función intermedia.
