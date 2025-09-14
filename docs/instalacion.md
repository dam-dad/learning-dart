# Instalación del entorno de desarrollo

A continuación vamos a configurar el entorno de desarrollo para Dart.

## Instalación de Dart

> ℹ️ Si ya hemos instalado Flutter, no es necesario instalar Dart por separado, ya que viene incluido con Flutter, por lo que te puedes saltar esta sección y pasar a la sección de [Instalación y configuración del IDE](#instalacion-y-configuracion-del-ide).

### Windows

Para instalar Dart en Windows podemos usar dos métodos:

#### Instalador oficial

Usando el instalador oficial disponible en la [página de descargas de Dart](https://dart.dev/get-dart) 

#### Chocolatey

Usando el gestor de paquetes [Chocolatey](https://chocolatey.org/):

```bash
choco install -y dart-sdk
```

Para actualizar en el futuro:

```bash
choco upgrade dart-sdk
```

### macOS

La forma recomendada es usando [Homebrew](https://brew.sh/):

```bash
brew tap dart-lang/dart
brew install dart
```

Para actualizar en el futuro:

```bash
brew upgrade dart
```

### Linux

En Debian/Ubuntu (y derivadas) usando el repositorio oficial de Dart:

1. Actualiza el índice de paquetes e instala el paquete de HTTP seguro:
```bash
sudo apt-get update && sudo apt-get install apt-transport-https
```

2. Añade la clave GPG y el repositorio de Dart:
```bash
wget -qO- https://dl-ssl.google.com/linux/linux_signing_key.pub | sudo gpg --dearmor -o /usr/share/keyrings/dart.gpg
```

3. Añade el repositorio Dart a las fuentes de APT:
```bash
echo 'deb [signed-by=/usr/share/keyrings/dart.gpg arch=amd64] https://storage.googleapis.com/download.dartlang.org/linux/debian stable main' | sudo tee /etc/apt/sources.list.d/dart_stable.list
```
> ⚠️ Reemplaza `amd64` por `armhf`, `arm64`o `riscv64` según tu arquitectura.

4. Finalmente, instala Dart:
```bash
sudo apt-get update && sudo apt-get install dart
```

### Verificación de la instalación

Para verificar la instalación en cualquier sistema:

```bash
dart --version
```

![](images/instalacion_img_2025-09-14-18-20-47.png)

## Instalación y configuración del IDE

Ahora que tenemos Dart instalado, vamos a configurar nuestro entorno de desarrollo. Podemos usar cualquier editor de texto o IDE para programar en Dart, pero los más recomendados son:
- [Visual Studio Code](#visual-studio-code)
- [IntelliJ IDEA](#intellij-idea)
- [Android Studio](#android-studio)

### Visual Studio Code

[Visual Studio Code](https://code.visualstudio.com/) es un editor de código ligero y muy popular, con soporte para Dart a través de la extensión oficial.

Para instalar la extensión de Dart en Visual Studio Code:

1. Abre Visual Studio Code.
2. Ve a la pestaña de extensiones (icono de cuadrado en la barra lateral izquierda).
3. Busca "Dart" y selecciona la extensión oficial de Dart.
4. Haz clic en "Instalar".

![](images/instalacion_img_2025-09-14-18-19-34.png)

### IntelliJ IDEA

[IntelliJ IDEA](https://www.jetbrains.com/idea/) es un IDE completo con soporte integrado para Dart y Flutter.

### Android Studio

[Android Studio](https://developer.android.com/studio) es un IDE basado en IntelliJ, recomendado para desarrollo móvil con Flutter.

## Otras herramientas útiles

Para utilidades como formateo, análisis, y DevTools, consulta la sección de [Herramientas](./herramientas.md).
