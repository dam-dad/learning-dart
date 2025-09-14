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
