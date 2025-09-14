# Control de flujo

El control de flujo define cómo se ejecutan las instrucciones de un programa según condiciones y repeticiones. En Dart dispones de condicionales, `switch`, distintos tipos de bucles y utilidades como `break`, `continue` y etiquetas, además de expresiones útiles como el operador ternario y los literales de colección con `if`/`for`.

## Condicionales: `if`, `else if`, `else`

```dart
int edad = 20;

if (edad >= 18) {
  print('Mayor de edad');
} else if (edad >= 13) {
  print('Adolescente');
} else {
  print('Niño');
}
```

### Operador ternario y null-aware

```dart
final puntos = 85;
final resultado = (puntos >= 60) ? 'Aprobado' : 'Suspenso';
print(resultado);

String? nombre;                   // puede ser null
final etiqueta = (nombre ?? 'anónimo').toUpperCase();
```

## `switch` sobre `int`, `String` y `enum`

El `switch` evalúa una expresión y ejecuta el caso que coincida. Usa `break`, `return` o `continue` para cerrar cada caso.

```dart
enum Estado { pendiente, enProgreso, completado }

void describir(Estado e) {
  switch (e) {
    case Estado.pendiente:
      print('Aún no iniciado');
      break;
    case Estado.enProgreso:
      print('Trabajando...');
      break;
    case Estado.completado:
      print('Hecho');
      break;
  }
}

void main() {
  describir(Estado.enProgreso);

  final codigo = 'ES';
  switch (codigo) {
    case 'ES':
      print('Español');
      break;
    case 'EN':
      print('Inglés');
      break;
    default:
      print('Desconocido');
  }
}
```

Nota: Dart moderno soporta patrones en `switch` (pattern matching). Para un uso básico, lo anterior es suficiente; cuando quieras patrones avanzados, consúltalo en la documentación oficial.

## Bucles: `for`, `for-in`, `while`, `do-while`

```dart
// for tradicional
for (var i = 0; i < 3; i++) {
  print('i=$i');
}

// for-in (sobre iterables)
for (final item in ['a', 'b', 'c']) {
  print(item);
}

// while
int n = 3;
while (n > 0) {
  print(n);
  n--;
}

// do-while (se ejecuta al menos una vez)
int x = 0;
do {
  print('x=$x');
  x++;
} while (x < 1);
```

## `break`, `continue` y etiquetas

```dart
// Romper un bucle
for (var i = 0; i < 10; i++) {
  if (i == 3) break;     // sale del bucle
  print(i);
}

// Saltar a la siguiente iteración
for (var i = 0; i < 5; i++) {
  if (i.isEven) continue; // salta pares
  print('impar $i');
}

// Etiquetas para anidar control
outer:
for (var i = 0; i < 3; i++) {
  for (var j = 0; j < 3; j++) {
    if (i == 1 && j == 1) {
      break outer; // sale del for externo
    }
    print('i=$i, j=$j');
  }
}
```

## Control de flujo en literales de colecciones

Los literales de listas, conjuntos y mapas admiten `if`/`for` dentro para construir colecciones de forma declarativa.

```dart
final numeros = [1, 2, 3, 4, 5, 6];

final paresPor10 = [
  for (final n in numeros)
    if (n.isEven) n * 10
]; // [20, 40, 60]

final mapa = {
  for (final n in numeros)
    if (n.isOdd) 'impar_$n': n
}; // {'impar_1':1,'impar_3':3,'impar_5':5}
```

## Aserciones con `assert`

`assert` verifica condiciones durante desarrollo; no se ejecuta en builds de producción.

```dart
int dividir(int a, int b) {
  assert(b != 0, 'El divisor no puede ser 0');
  return a ~/ b;
}
```

## Devolver pronto (early return)

Salir temprano simplifica la lógica y reduce la anidación.

```dart
String clasificar(int nota) {
  if (nota < 0 || nota > 100) return 'inválida';
  if (nota >= 90) return 'A';
  if (nota >= 80) return 'B';
  if (nota >= 70) return 'C';
  if (nota >= 60) return 'D';
  return 'F';
}
```

> Para ver manejo de excepciones (`try`/`catch`/`finally`), consulta la sección de [Manejo de errores](./manejo-de-errores.md).

## Ejercicios

1) Escribe una función que reciba una edad y devuelva: `'Niño'` (<13), `'Adolescente'` (13–17), `'Adulto'` (18–64), `'Senior'` (65+).

2) Implementa un `switch` que, dado un `enum Dia { lun, mar, mie, jue, vie, sab, dom }`, imprima si es laborable o fin de semana.

3) Recorre la lista `[3, 7, 0, 2, 9, 4]` y usa `break` para detenerte al encontrar el primer número par, imprimiendo su índice y valor.

4) Usa `continue` para imprimir solo los números impares del 1 al 15 en una sola línea.

5) Con dos bucles anidados `for`, usa una etiqueta para salir del bucle externo cuando la suma de índices sea igual a 5; imprime los pares `(i, j)` visitados.

6) Dada una lista de enteros, crea una nueva lista con comprensión (`for` en lista) que contenga los cuadrados de los números mayores que 5.

7) Escribe `clasificar(nota)` con retornos tempranos (como arriba) y pruébalo con varias notas.

8) Crea un menú simple con `switch` que lea una opción (`1` suma, `2` resta, `3` salir) y repita hasta que el usuario elija salir. Usa `while`.
