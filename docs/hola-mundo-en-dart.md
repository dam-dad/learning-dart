# Hola Mundo en Dart

Vamos a crear nuestros primeros programas en Dart.

## Hola Mundo 1.0

Para crear un programa "Hola Mundo" en Dart, primero debemos crear un archivo con la extensión `.dart`, por ejemplo `hola_mundo.dart`. Luego, podemos escribir el siguiente código:

```dart
void main() {
  print('Hola Mundo');
}
```

Para ejecutar el programa, abrimos una terminal, navegamos hasta el directorio donde se encuentra el archivo y ejecutamos el siguiente comando:

```bash
$ dart hola_dart.dart
Hola, Dart!
```

Este programa es muy simple, pero es un buen punto de partida para familiarizarse con la sintaxis de Dart.

## Hola Mundo 2.0

Normalmente los proyectos son bastante más complejos que un simple "Hola Mundo" y Dart ofrece una funcionalidad para crear la estructura básica de un proyecto. Para ello, utilizamos el comando `dart create` seguido del nombre del proyecto. Por ejemplo:

```bash
$ dart create hola_dart_2.0
```

La estructura del proyecto será algo así:

```
hola_dart_2.0/
  ├── .dart_tool/                   --> Carpeta creada automáticamente por Dart para herramientas y dependencias.
  ├── bin/                          --> Carpeta para archivos ejecutables.
  │   └── hola_dart_2.0.dart        --> Archivo principal del proyecto.
  ├── lib/                          --> Carpeta para código reutilizable.
  │   └── hola_dart_2.0.dart        --> Archivo de biblioteca con funcionalidades reutilizables.
  ├── test/                         --> Carpeta para pruebas unitarias.
  │   └── hola_dart_2.0_test.dart   --> Archivo de prueba.
  ├── .gitignore                    --> Archivo para ignorar archivos en Git.
  ├── analysis_options.yaml         --> Archivo para configurar el analizador de código.
  ├── CHANGELOG.md                  --> Archivo para registrar cambios en el proyecto.
  ├── pubspec.lock                  --> Archivo que bloquea las versiones de las dependencias.
  ├── pubspec.yaml                  --> Archivo para gestionar las dependencias y configuración del proyecto.
  └── README.md                     --> Archivo para documentación del proyecto.
```

Tranquilo que no es necesario que entiendas todo lo que hay en esta estructura por ahora. Lo importante es que sepas que el archivo principal del proyecto se encuentra en `bin/hola_dart_2.0.dart` y es ahí donde puedes escribir tu código.

El contenido inicial de `bin/hola_dart_2.0.dart` es el siguiente:

```dart
void main(List<String> arguments) {
  print('Hello world: ${arguments.join(' ')}!');
}
```

### Hola Mundo 2.0: pidiendo el nombre por teclado

Actualiza `bin/hola_dart_2.0.dart` para solicitar el nombre por teclado y saludar a la persona:

```dart
import 'dart:io';

void main() {
  stdout.write('¿Cómo te llamas? ');
  final nombre = stdin.readLineSync()?.trim();

  if (nombre == null || nombre.isEmpty) {
    print('¡Hola, Mundo!');
  } else {
    print('¡Hola, $nombre!');
  }
}
```

### Ejecutar a nivel de proyecto

Desde la carpeta del proyecto (`hola_dart_2.0/`):

```bash
dart pub get        # (solo la primera vez o tras cambiar dependencias)
dart run            # ejecuta el archivo principal en bin/
```

También puedes ejecutar el archivo específico:

```bash
dart run bin/hola_dart_2.0.dart
```

Ejemplo de ejecución:

```
$ dart run
Building package executable...
Built hola_dart_2:hola_dart_2.
¿Cómo te llamas? Fran
¡Hola, Fran!
```

### Compilar/construir un binario nativo

Para compilar a un binario nativo (útil para distribuir tu aplicación sin necesidad de que el usuario tenga Dart instalado):

```bash
$ dart compile exe bin\hola_dart_2.dart -o hola_dart.exe
Generated: c:\users\fvarrui\github\learning-dart\samples\hola_dart_2.0\hola_dart.exe
```

```bash
$ hola_dart.exe
¿Cómo te llamas? Fran
¡Hola, Fran!
```

> ⚠️ En macOS y Linux, usa `/` en lugar de `\` en las rutas y no especifiques la extensión `.exe` al compilar y ejecutar el binario.

Hacerlo todo un poco más fácil con un script de construcción:

```bat
@echo off
mkdir build 2>nul
for %%f in (bin\*.dart) do (
  dart compile exe "%%f" -o "build\%%~nf.exe"
)
```

Guarda este contenido en un archivo llamado `build.bat` en la raíz del proyecto. Luego, simplemente ejecuta `build.bat` para compilar todos los archivos Dart en `bin/` y generar los binarios en la carpeta `build/`.

```bash
$ build
Generated: c:\users\fvarrui\github\learning-dart\samples\hola_dart_2.0\build\hola_dart_2.exe

$ build\hola_dart_2.exe
¿Cómo te llamas? Fran
¡Hola, Fran!
```

> ⚠️ En macOS y Linux, puedes crear un script similar usando bash. Guarda el siguiente contenido en un archivo llamado `build.sh` y dale permisos de ejecución con `chmod +x build.sh`:

```bash
#!/bin/bash
mkdir -p build
for f in bin/*.dart; do
  filename=$(basename -- "$f")
  filename="${filename%.*}"
  dart compile exe "$f" -o "build/$filename"
done
```