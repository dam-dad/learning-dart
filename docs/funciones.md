# Funciones

Las funciones en Dart son valores de primera clase: puedes declararlas, pasarlas como argumento, devolverlas desde otras funciones y almacenarlas en variables. El lenguaje es estáticamente tipado con null safety, por lo que las firmas de funciones y sus retornos se comprueban en compilación.

## Declaración y retorno

```dart
// Sin retorno (void)
void saludar() {
  print('Hola');
}

// Con retorno explícito
int sumar(int a, int b) {
  return a + b;
}

// Función flecha (expresión)
int multiplicar(int a, int b) => a * b;

// Retorno nullable
String? buscarNombre(int id) {
  if (id <= 0) return null;
  return 'Usuario$id';
}
```

## Parámetros: posicionales y nombrados

- Posicionales obligatorios: se pasan por orden.
- Posicionales opcionales: entre `[]`, pueden ser `null` o tener valor por defecto.
- Nombrados: entre `{}`, se pasan por nombre; pueden ser `required` y/o tener defecto.

```dart
// Posicionales obligatorios
String formatoFecha(int dia, int mes, int anio) => '$dia/$mes/$anio';

// Posicional opcional con default
int potencia(int base, [int exponente = 2]) => base == 0 && exponente == 0 ? 1 : base;

// Nombrados con defaults y required
String saludarA({required String nombre, String prefijo = 'Hola', String sufijo = '!'}) {
  return '$prefijo, $nombre$sufijo';
}

// Llamadas
final a = formatoFecha(1, 1, 2025);
final b = potencia(3);            // usa exponente=2
final c = potencia(2, 3);         // 8
final d = saludarA(nombre: 'Ada');
final e = saludarA(nombre: 'Linus', prefijo: 'Buenas');
```

Consejos:

- Prefiere parámetros nombrados cuando hay más de dos opcionales o cuando el orden no es obvio.
- Usa valores por defecto en lugar de `null` cuando sea razonable.

## Funciones anónimas y de orden superior

```dart
final numeros = [1, 2, 3, 4];

// Anónimas como argumentos
final dobles = numeros.map((n) => n * 2).toList(); // [2,4,6,8]

// where + fold (reduce)
final sumaPares = numeros
    .where((n) => n.isEven)
    .fold<int>(0, (acc, n) => acc + n); // 6

// Función que recibe otra función
List<T> transformar<T>(List<T> xs, T Function(T) f) => xs.map(f).toList();

final cuadrados = transformar<int>(numeros, (n) => n * n); // [1,4,9,16]
```

## Closures (cierres)

Un closure captura variables del entorno léxico y las mantiene vivas entre invocaciones.

```dart
Function contadorDesde(int inicio) {
  var actual = inicio;
  return () {
    actual++;
    return actual;
  };
}

final inc = contadorDesde(0);
print(inc()); // 1
print(inc()); // 2
```

## Tipos de función y `typedef`

```dart
typedef Comparador<T> = int Function(T a, T b);

int compararLongitud(String a, String b) => a.length.compareTo(b.length);

void ordenarPor<T>(List<T> xs, Comparador<T> cmp) {
  xs.sort(cmp);
}

final nombres = ['Ada', 'Grace', 'Linus'];
ordenarPor<String>(nombres, compararLongitud); // ['Ada','Linus','Grace']
```

## Funciones asíncronas: `Future`, `async`/`await`

```dart
Future<int> obtenerValorAsync() async {
  // Simula trabajo asíncrono
  await Future.delayed(Duration(milliseconds: 200));
  return 42;
}

Future<void> ejemplo() async {
  try {
    final v = await obtenerValorAsync();
    print('Valor: $v');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Generadores: `sync*` y `async*`

Los generadores producen secuencias con `yield` (sincrónicas `Iterable` o asíncronas `Stream`).

```dart
// Generador sincrónico
Iterable<int> rango(int inicio, int finInclusivo) sync* {
  for (var i = inicio; i <= finInclusivo; i++) {
    yield i;
  }
}

// Generador asíncrono
Stream<int> ticks(int veces) async* {
  for (var i = 0; i < veces; i++) {
    await Future.delayed(Duration(milliseconds: 100));
    yield i;
  }
}
```

## Documentación y anotaciones

- Usa comentarios de documentación `///` antes de funciones públicas.
- Anotaciones útiles: `@Deprecated('mensaje')`, `@override` en métodos, `@visibleForTesting` en utilidades.

```dart
/// Devuelve el máximo de dos enteros.
int max2(int a, int b) => (a >= b) ? a : b;

@Deprecated('Usa max2 en su lugar')
int maximo(int a, int b) => max2(a, b);
```

## Ejercicios

1) Crea `int suma(int a, int b)` y `int resta(int a, int b)` en forma de función flecha. Escribe una tercera función `operar(int a, int b, int Function(int,int) op)` y pruébala con ambas.

2) Implementa `String saludo({required String nombre, String prefijo = 'Hola', String signo = '!'})` y demuestra tres invocaciones con diferentes combinaciones.

3) Escribe `double areaCirculo(double radio, {double pi = 3.1415926535})` y devuelve el área redondeada a 2 decimales como `String` usando `toStringAsFixed`.

4) Implementa un closure `makeCounter([int inicio = 0])` que devuelva una función sin parámetros que incremente y devuelva el conteo cada vez que se llama.

5) Define `typedef Filtro = bool Function(int);` y crea una función `filtrar(List<int> xs, Filtro f)` que devuelva solo los elementos que cumplan el predicado. Úsala para obtener solo los múltiplos de 3.

6) Implementa `int factorial(int n)` de forma recursiva con `assert(n >= 0)`. Añade una versión iterativa `factorialIt(int n)` y compara resultados para varios `n`.

7) Crea `Future<String> cargarUsuario(int id)` que simule latencia con `Future.delayed` y devuelva `'Usuario <id>'`. Luego, en una `main` `async`, llama y muestra el resultado manejando errores con `try/catch`.

8) Escribe un generador `Iterable<int> fibonacci(int n)` que devuelva los primeros `n` términos. Comprueba que `fibonacci(7)` produce `[0, 1, 1, 2, 3, 5, 8]`.
