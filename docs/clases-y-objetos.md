# Clases y objetos

Las clases en Dart definen estructuras y comportamiento. Dart es orientado a objetos con herencia simple, interfaces implícitas, mixins y null safety.

## Declaración básica y constructores

```dart
class Persona {
  String nombre;
  int edad;

  // Constructor generativo
  Persona(this.nombre, this.edad);

  // Constructor con nombre
  Persona.soloNombre(this.nombre) : edad = 0;

  // Constructor con parámetros nombrados
  Persona.config({required this.nombre, this.edad = 0});

  void saludar() => print('Hola, soy $nombre y tengo $edad años.');
}

void main() {
  final p1 = Persona('Ada', 36);
  final p2 = Persona.soloNombre('Linus');
  final p3 = Persona.config(nombre: 'Grace', edad: 35);

  p1.saludar();
  p2.saludar();
  p3.saludar();
}
```

## Campos, getters y setters

```dart
class Rectangulo {
  double ancho;
  double alto;

  Rectangulo({required this.ancho, required this.alto});

  // Getter calculado
  double get area => ancho * alto;

  // Setter con validación
  set anchoSeguro(double v) {
    if (v <= 0) throw ArgumentError('ancho debe ser > 0');
    ancho = v;
  }
}
```

## `this`, inicializadores y miembros finales

```dart
class Punto {
  final double x;
  final double y;

  // Lista de inicialización
  Punto(double x, double y)
      : x = x,
        y = y;
}

class Config {
  late String token; // se inicializa más tarde
  Config(String? t) {
    token = t ?? 'default';
  }
}
```

## Métodos estáticos y variables de clase

```dart
class Util {
  static int _contador = 0;
  static int siguienteId() => ++_contador;
}

final id1 = Util.siguienteId();
```

## Constructores const e inmutabilidad

```dart
class PuntoConst {
  final int x;
  final int y;
  const PuntoConst(this.x, this.y);
}

const origen = PuntoConst(0, 0); // constante en compilación
```

## Herencia, `abstract`, `@override`

```dart
abstract class Animal {
  void hacerSonido();
  void dormir() => print('Zzz');
}

class Perro extends Animal {
  @override
  void hacerSonido() => print('Guau');
}

class Gato extends Animal {
  @override
  void hacerSonido() => print('Miau');
}
```

## Interfaces implícitas y `implements`

Toda clase define una interfaz. Puedes implementarla sin heredar su código.

```dart
class Repositorio {
  String obtener(int id) => 'valor $id';
}

class RepoMem implements Repositorio {
  final Map<int, String> _data = {};

  @override
  String obtener(int id) => _data[id] ?? '(vacío)';
}
```

## Mixins: reutilizar código horizontalmente

```dart
mixin Logger {
  void log(String msg) => print('[LOG] $msg');
}

class Servicio with Logger {
  void ejecutar() {
    log('Iniciando');
    // ...
    log('Fin');
  }
}
```

## Operadores, igualdad y `hashCode`

Sobrescribe `==` y `hashCode` cuando la identidad lógica dependa de los campos.

```dart
class Punto2D {
  final int x, y;
  const Punto2D(this.x, this.y);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Punto2D && other.x == x && other.y == y;

  @override
  int get hashCode => Object.hash(x, y);

  @override
  String toString() => '($x,$y)';
}
```

También puedes sobrecargar operadores (`+`, `-`, `[]`, `==`, `<`, etc.).

```dart
class Vector {
  final int x, y;
  const Vector(this.x, this.y);
  Vector operator +(Vector o) => Vector(x + o.x, y + o.y);
}
```

## Constructores `factory`

Permiten devolver instancias existentes, subtipos o aplicar caché.

```dart
class Moneda {
  final String codigo;
  static final Map<String, Moneda> _cache = {};

  factory Moneda(String codigo) {
    return _cache.putIfAbsent(codigo, () => Moneda._(codigo));
  }

  Moneda._(this.codigo);
}
```

## Extensiones (`extension`)

Añaden métodos a tipos existentes sin modificar su código.

```dart
extension StringX on String {
  String capitalizar() => isEmpty ? this : this[0].toUpperCase() + substring(1);
}

final nombre = 'ada'.capitalizar(); // 'Ada'
```

## Cascada (`..`) y encadenamiento

```dart
class Buffer {
  final StringBuffer _sb = StringBuffer();
  Buffer add(String s) { _sb.write(s); return this; }
  @override
  String toString() => _sb.toString();
}

final buf = Buffer()
  ..add('Hola ')
  ..add('Mundo');
print(buf); // Hola Mundo
```

## Copias y `copyWith`

```dart
class Usuario {
  final int id;
  final String nombre;
  final bool activo;

  const Usuario({required this.id, required this.nombre, this.activo = true});

  Usuario copyWith({int? id, String? nombre, bool? activo}) {
    return Usuario(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      activo: activo ?? this.activo,
    );
  }
}

final u1 = Usuario(id: 1, nombre: 'Ada');
final u2 = u1.copyWith(nombre: 'Grace');
```

> Para colecciones y tipos básicos, revisa las secciones de [Colecciones](./colecciones.md) y [Tipos de variables](./tipos-de-variables.md).

## Ejercicios

1) Crea una clase `Coche` con `marca`, `modelo` y `anio`. Añade un método `descripcion()` y un constructor con nombre `Coche.clasico` que fije `anio=1970`.

2) Implementa `Rectangulo` con getters `area` y `perimetro`, validando que `ancho` y `alto` sean > 0 en los setters.

3) Define `abstract class Figura { double area(); }` e implementa `Circulo` y `Rectangulo` que la extiendan. Usa `@override` y prueba polimorfismo en una lista `List<Figura>`.

4) Crea un mixin `Contador` con métodos `inc()` y `valor`. Úsalo en una clase `Servicio` y demuestra su uso.

5) Sobrescribe `==`, `hashCode` y `toString()` en una clase `Punto3D`. Comprueba que `Set<Punto3D>` no duplique puntos iguales.

6) Implementa una `factory` en `Sesion` que devuelva la misma instancia para un `token` dado (patrón caché).

7) Crea una `extension` sobre `List<int>` llamada `suma()` que devuelva la suma de sus elementos. Pruébala.

8) Implementa `copyWith` en una clase inmutable `Producto` y muestra cómo cambiar solo el precio manteniendo el resto.
