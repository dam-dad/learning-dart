# Tipos de variables

En Dart el tipado es estático con inferencia de tipos y null safety. Esto significa que el compilador conoce el tipo de cada variable en tiempo de compilación y que, por defecto, las variables no pueden ser nulas a menos que se indiquen como tales.

## Declaración y tipado

- **Tipado explícito:** declara el tipo al definir la variable.
- **Inferencia con `var`:** el compilador infiere el tipo a partir del valor inicial.
- **`dynamic`:** desactiva chequeos de tipo en compilación para esa variable.
- **Null safety:** agrega `?` para permitir `null` (por ejemplo, `String?`).

```dart
// Tipado explícito
int contador = 0;
String titulo = 'Aprendiendo Dart';

// Inferencia
var activo = true;        // bool
var precio = 9.99;        // double

// Null safety
String? alias;            // puede ser null
alias = null;

// dynamic: puede cambiar de tipo (evitar salvo casos puntuales)
dynamic flexible = 42;
flexible = 'ahora soy un String';
```

Operadores útiles con null safety:

- **`?.`**: acceso condicional.
- **`??`**: valor por defecto si es `null`.
- **`??=`**: asigna si es `null`.
- **`!`**: aserción de no-nulo (úsala con cuidado).

```dart
String? nombre;
print(nombre?.toUpperCase());      // null
print((nombre ?? 'anónimo').length); // 7
nombre ??= 'Ada';                  // asigna porque era null
print(nombre!.toUpperCase());      // ADA
```

## Números: `int`, `double`, `num`

- **`int`**: enteros con signo.
- **`double`**: punto flotante 64-bit.
- **`num`**: supertipo de `int` y `double`.

```dart
int a = 5;
double b = 2.5;
num c = a;     // num puede contener int o double
c = b;         // y también double

print(5 / 2);   // 2.5 (double)
print(5 ~/ 2);  // 2   (división entera)
print(5 % 2);   // 1   (módulo)

// Conversión y parseo
var s = '42';
int n = int.parse(s);         // 42
String t = n.toString();      // '42'
double d = double.parse('3.14');
```

## Cadenas: `String`

- Comillas simples o dobles; triples para multilínea.
- Interpolación con `$var` o `${expr}`.
- Cadenas crudas con `r'...'` para evitar escapes.

```dart
String saludo = 'Hola';
String nombre = "Dart";
String mensaje = '$saludo, $nombre!';

String multilinea = '''
Línea 1
Línea 2
''';

String cruda = r"Ruta con backslash: C:\temp\file.txt";
```

## Booleanos: `bool`

- Solo acepta `true` o `false`. No hay "truthy/falsy" como en JS.

```dart
bool activo = true;
if (activo) {
  print('Está activo');
}
```

## Listas: `List<T>`

- Secuencia ordenada e indexada de elementos.
- Usa `[]` para literales; tipado genérico `List<int>`.
- Operadores spread `...` y null-safe spread `...?`.

```dart
var numeros = <int>[1, 2, 3];
numeros.add(4);                  // [1,2,3,4]

var otros = [0, ...numeros];     // [0,1,2,3,4]
List<int>? quizas;               
var combinado = [...?quizas, 5]; // [5]

// Funciones de orden superior
var pares = numeros.where((n) => n.isEven).toList(); // [2,4]
var dobles = numeros.map((n) => n * 2).toList();     // [2,4,6,8]
```

## Conjuntos: `Set<T>`

- Colección no ordenada sin duplicados.

```dart
var a = <int>{1, 2, 2, 3}; // {1,2,3}
var b = <int>{3, 4};
var union = a.union(b);           // {1,2,3,4}
var inter = a.intersection(b);    // {3}
var diff = a.difference(b);       // {1,2}
```

## Mapas: `Map<K, V>`

- Pares clave/valor. Las claves suelen ser `String` o `int`.

```dart
var usuario = <String, Object>{
  'id': 1,
  'nombre': 'Ada',
  'activo': true,
};

usuario['email'] = 'ada@example.com';
print(usuario['nombre']);             // Ada

usuario.forEach((k, v) => print('$k => $v'));
```

## Enumeraciones: `enum`

- Tipo para valores finitos y nombrados.

```dart
enum Estado { pendiente, enProgreso, completado }

Estado e = Estado.pendiente;
if (e == Estado.pendiente) {
  print('Aún pendiente');
}
```

## Modificadores: `final`, `const`, `late`

- **`final`**: asignación única en tiempo de ejecución.
- **`const`**: constante en tiempo de compilación (inmutable profundamente si todos sus campos lo son).
- **`late`**: inicialización diferida; útil para inyección o valores costosos.

```dart
final fecha = DateTime.now();     // ok (en ejecución)
const pi = 3.1415926535;          // debe ser constante literal/compilación

late String token;
// ...
token = 'abc123';                 // se inicializa más tarde
```

## `Object` vs `dynamic`

- **`Object`**: supertipo de todos los objetos; requiere cast o chequeos para usar miembros específicos.
- **`dynamic`**: omite chequeos de tipo; puede causar errores en tiempo de ejecución. Prefiere `Object` + cast o genéricos.

```dart
Object x = 'texto';
if (x is String) {
  print(x.toUpperCase()); // safe
}

dynamic y = 'texto';
print(y.toUpperCase());   // compila, pero puede fallar si y cambia de tipo
```

## Casting y conversiones de tipo

- Diferencia clave: el "casting" (`as`) no transforma el valor, solo indica al compilador tratarlo como otro tipo (con chequeo en tiempo de ejecución). La "conversión" crea un nuevo valor del tipo destino.

### Casting seguro con `is`/`as`

```dart
Object valor = 'hola';

// Comprobación de tipo
if (valor is String) {
  // Dentro de este bloque, el tipo se infiere como String (smart-cast)
  print(valor.toUpperCase());
}

// Casting explícito (lanza en runtime si falla)
String texto = valor as String;
print(texto.length);

// Uso típico al leer de mapas dinámicos
Map<String, dynamic> json = {'id': 1, 'nombre': 'Ada'};
int id = json['id'] as int;           // cast a int
String? nick = json['nick'] as String?; // permitido null
```

### Conversión entre numéricos

```dart
double d = 3.7;
int a = d.toInt();    // 3 (trunca)
int b = d.round();    // 4 (redondea)
int c = d.floor();    // 3 (piso)
int e = d.ceil();     // 4 (techo)

int n = 42;
double f = n.toDouble(); // 42.0
```

### Parseo desde/ hacia String

```dart
int n1 = int.parse('42');
double n2 = double.parse('3.14');
num? n3 = num.tryParse('abc');  // null si falla

String s1 = 3.14159.toStringAsFixed(2);      // '3.14'
String s2 = 3.14159.toStringAsPrecision(3);  // '3.14'
```

### Conversión en colecciones y `cast<T>()`

```dart
// Lista heterogénea -> tipada con cast (lanza si hay tipos no compatibles)
List<Object> bruta = ['a', 'b', 'c'];
List<String> textos = bruta.cast<String>();

// Alternativa segura: map + as (o validación previa con is)
List<dynamic> mezclada = [1, 2, 3];
List<int> enteros = mezclada.map((e) => e as int).toList();

// Map con valores dinámicos
Map<String, dynamic> data = {'ok': true, 'reintentos': 3};
bool ok = (data['ok'] as bool?) ?? false;
int reintentos = (data['reintentos'] as int?) ?? 0;
```

### Enums desde String

```dart
enum Color { rojo, verde, azul }

// Desde nombre (lanza si no existe)
Color c = Color.values.byName('rojo');

// Versión segura
Color? parseColor(String name) {
  try {
    return Color.values.byName(name);
  } catch (_) {
    return null;
  }
}
```

## Ejercicios

1) Declara variables de tipo `int`, `double` y `num`. Convierte un `int` a `String` y parsea `'3.14'` a `double`.

2) Crea un `String` multilínea con tus lenguajes favoritos y muestra su longitud. Usa interpolación para imprimirlos en una sola línea.

3) Dada la lista `[1, 2, 3, 4, 5, 6]`, obtén una nueva lista con los números pares multiplicados por 10.

4) Con un `Set<String>` de tecnologías `{'dart', 'flutter', 'dart', 'firebase'}`, imprime el conjunto resultante y calcula su tamaño. Une con otro set `{'dart', 'grpc'}` y muestra intersección y diferencia.

5) Define un `Map<String, Object>` para un usuario con `id`, `nombre` y `activo`. Agrega la clave `email`, cambia `activo` a `false` y recorre el mapa imprimiendo `clave => valor`.

6) Crea una función que reciba un `String?` nombre y devuelva `'Hola, anónimo'` si es `null` o vacío; en caso contrario, `'Hola, <nombre>'`. Usa `??` y `trim()`.

7) Define `const double iva = 0.21` y una lista de precios. Calcula una nueva lista con el precio final aplicando IVA y redondea a 2 decimales.

8) Declara un `enum Prioridad { baja, media, alta }` y una función que reciba una prioridad y devuelva el tiempo estimado en horas: `baja=8`, `media=4`, `alta=1`.
