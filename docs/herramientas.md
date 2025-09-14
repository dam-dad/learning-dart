# Herramientas

En esta sección se recopilan herramientas y utilidades clave para trabajar con proyectos Dart.

## Formateador de código

- Comando: `dart format .` formatea todo el proyecto.
- Opciones útiles: `dart format --line-length 100 lib/` para ajustar el ancho de línea.
- VS Code: activa `"editor.formatOnSave": true` para formatear al guardar.

## Linter y análisis estático

- Analizador: `dart analyze` muestra advertencias y errores estáticos.
- Reglas recomendadas: usa el paquete `lints` con un `analysis_options.yaml` en la raíz del proyecto:

```yaml
include: package:lints/recommended.yaml

analyzer:
  exclude:
    - build/**
  errors:
    dead_code: warning
    unused_import: warning

linter:
  rules:
    prefer_const_constructors: true
    avoid_print: false
```

Instala las dependencias si fuera necesario con `dart pub add --dev lints`.

## DevTools

- Inicia DevTools: `dart devtools` y abre la URL que muestra en el navegador.
- Integración con IDE: VS Code/IntelliJ permiten abrir DevTools desde la barra de ejecución/depuración.
- Funcionalidades: inspector, profiler, memoria, logging, trazas y análisis de rendimiento.

