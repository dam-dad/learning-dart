# Asincronía

La asincronía en Dart se basa en `Future` y `Stream`. Usa `async`/`await` para escribir código asíncrono legible y maneja errores con `try/catch`.

## `Future`

Un `Future<T>` representa un valor que estará disponible en el futuro o un error.

```dart
Future<int> obtenerNumero() async {
  await Future.delayed(Duration(milliseconds: 200));
  return 42;
}

Future<void> ejemplo() async {
  try {
    final n = await obtenerNumero();
    print('n=$n');
  } catch (e) {
    print('Fallo: $e');
  } finally {
    print('Listo');
  }
}
```

Equivalente con encadenamiento:

```dart
obtenerNumero()
  .then((n) => print('n=$n'))
  .catchError((e) => print('Fallo: $e'))
  .whenComplete(() => print('Listo'));
```

## Paralelismo con `Future.wait` y `Future.any`

```dart
final results = await Future.wait([
  obtenerNumero(),
  obtenerNumero(),
]);

final primero = await Future.any([
  obtenerNumero(),
  Future.delayed(Duration(milliseconds: 50), () => 7),
]);
```

## Timeouts y retrasos

```dart
final valor = await obtenerNumero().timeout(Duration(seconds: 1));
await Future.delayed(Duration(milliseconds: 100));
```

## `Stream`: secuencias de valores

Un `Stream<T>` emite múltiples valores en el tiempo. Suscríbete con `listen`.

```dart
Stream<int> ticks(int veces) async* {
  for (var i = 0; i < veces; i++) {
    await Future.delayed(Duration(milliseconds: 100));
    yield i;
  }
}

void usarStream() async {
  final sub = ticks(3).listen(
    (v) => print('valor: $v'),
    onError: (e) => print('error: $e'),
    onDone: () => print('fin'),
    cancelOnError: false,
  );

  // Puedes cancelar cuando ya no te interesa
  await Future.delayed(Duration(milliseconds: 250));
  await sub.cancel();
}
```

### Streams broadcast vs single-subscription

- Single-subscription: un solo oyente; por defecto.
- Broadcast: múltiples oyentes simultáneos (`stream.asBroadcastStream()` o `StreamController.broadcast()`).

## `StreamController`

```dart
import 'dart:async';

void ejemploController() {
  final controller = StreamController<int>();

  controller.stream.listen((v) => print('A: $v'));
  controller.stream.listen((v) => print('B: $v'));

  controller
    ..add(1)
    ..add(2)
    ..addError('oops')
    ..close();
}
```

## for-await y transformaciones

```dart
await for (final v in ticks(3)) {
  print('tick $v');
}

final pares = ticks(6).where((v) => v.isEven).map((v) => v * 10);
await for (final v in pares) {
  print(v);
}
```

> Para manejo de errores asíncronos, revisa también [Manejo de errores](./manejo-de-errores.md).

## Ejercicios

1) Implementa `Future<String> cargarUsuario(int id)` que simule latencia y retorne `"Usuario <id>"`. Muestra el resultado con `await` y maneja errores.

2) Lanza tres tareas en paralelo que tarden 100/200/300 ms y recoge los resultados con `Future.wait` en orden. Mide el tiempo total.

3) Usa `Future.any` para quedarte con la primera respuesta entre dos tareas (una rápida y otra lenta).

4) Crea un `Stream<int>` que emita los cuadrados de 1..5 cada 100 ms. Cancela la suscripción tras recibir el tercer valor.

5) Implementa un `StreamController<String>` broadcast con dos suscriptores; emite tres mensajes y un error, y cierra.

6) Transforma un `Stream<int>` en otro que emita solo pares multiplicados por 5 usando `where` y `map`.

7) Implementa un `timeout` de 200 ms sobre una tarea que tarda 500 ms y maneja el `TimeoutException`.

8) Usa `await for` para consumir un `Stream` de eventos y acumular una suma hasta que termine.
