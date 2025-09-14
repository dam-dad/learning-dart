# Colecciones

Dart ofrece colecciones genéricas y seguras en tipos: `List<T>`, `Set<T>` y `Map<K,V>`. Todas las colecciones iterables comparten la API de `Iterable<T>` con utilidades como `map`, `where`, `fold`, etc.

## Listas: `List<T>`

```dart
final numeros = <int>[1, 2, 3];
numeros.add(4);              // [1,2,3,4]
numeros.addAll([5, 6]);      // [1,2,3,4,5,6]
numeros.remove(2);           // elimina el valor 2
numeros.removeAt(0);         // elimina por índice

// Acceso y modificación
numeros[0] = 10;
final primero = numeros.first; // 10
final ultimo = numeros.last;   // 6

// Ordenar
final nombres = ['Ada', 'Grace', 'Linus'];
nombres.sort(); // alfabético
nombres.sort((a, b) => a.length.compareTo(b.length)); // por longitud

// Inmutables
const fijos = [1, 2, 3]; // lista constante (no permite mutaciones)
```

## Conjuntos: `Set<T>`

Los conjuntos no permiten duplicados.

```dart
final set = <int>{1, 2, 2, 3}; // {1,2,3}
set.add(3);                     // sin efecto
set.remove(1);                  // {2,3}

final a = {1, 2, 3};
final b = {3, 4};
final union = a.union(b);            // {1,2,3,4}
final inter = a.intersection(b);     // {3}
final diff = a.difference(b);        // {1,2}
```

## Mapas: `Map<K,V>`

```dart
final usuario = <String, Object>{
  'id': 1,
  'nombre': 'Ada',
};

usuario['email'] = 'ada@example.com';
final nombre = usuario['nombre'];

// Recorrido
usuario.forEach((k, v) => print('$k => $v'));

// Actualización segura
usuario.update('visitas', (v) => (v as int) + 1, ifAbsent: () => 1);
usuario.putIfAbsent('rol', () => 'admin');

// Filtrado
usuario.removeWhere((k, v) => k.startsWith('_'));
```

## `Iterable<T>` y funciones de orden superior

```dart
final xs = [1, 2, 3, 4, 5, 6];
final pares = xs.where((n) => n.isEven);         // (2,4,6)
final dobles = xs.map((n) => n * 2).toList();    // [2,4,6,8,10,12]
final suma = xs.fold(0, (acc, n) => acc + n);    // 21
final algunoPar = xs.any((n) => n.isEven);       // true
final todosPos = xs.every((n) => n > 0);         // true
final primeros3 = xs.take(3).toList();           // [1,2,3]
final saltar2 = xs.skip(2).toList();             // [3,4,5,6]
final plano = [[1,2],[3,4]].expand((e) => e);    // (1,2,3,4)
final encontrado = xs.firstWhere((n) => n > 3, orElse: () => -1); // 4
```

## Spread y literales con `if`/`for`

```dart
final base = [1, 2, 3];
final extendida = [0, ...base, 4];        // [0,1,2,3,4]
List<int>? quizas;
final segura = [...?quizas, 5];            // [5]

final paresPor10 = [
  for (final n in base)
    if (n.isEven) n * 10
]; // [20]

final mapa = {
  for (final n in base)
    'n$n': n
}; // {'n1':1,'n2':2,'n3':3}
```

## Vistas no modificables y utilidades

```dart
import 'dart:collection';

final mutables = <int>[1, 2, 3];
final soloLectura = UnmodifiableListView(mutables);
// soloLectura.add(4); // lanza UnsupportedError

// Copias defensivas
final copia = List<int>.from(mutables);
```

> Revisa también la sección de [Control de flujo](./control-de-flujo.md) para comprender `if`/`for` en literales.

## Ejercicios

1) Dada la lista `[1,2,3,4,5,6,7,8]`, crea una nueva lista con los impares al cuadrado en orden descendente.

2) Con un `Set<String>` de tecnologías `{'dart','flutter','dart','grpc'}`, quita duplicados, ordénalo alfabéticamente en una lista y muestra el tercer elemento.

3) Crea un `Map<String,int>` que cuente la frecuencia de palabras en `['uno','dos','uno','tres','dos','uno']`.

4) A partir de `List<Map<String,Object>>` con usuarios `{id,nombre,activo}`, filtra solo los activos y obtén una lista de nombres.

5) Usa `expand` para aplanar `[[1],[2,3],[4,5,6]]` y quedarte solo con los números mayores que 3.

6) Implementa una función `uniqueSorted(List<int>)` que devuelva una lista sin duplicados y ordenada ascendentemente.

7) Construye un mapa `{'impar_n': n}` para los impares del 1 al 9 usando comprensión de mapas.

8) Crea una vista no modificable de una lista y demuestra que intentar mutarla lanza `UnsupportedError` (captúralo).
