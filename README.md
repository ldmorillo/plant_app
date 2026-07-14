# Plant App (Tutorial SQLite)

Una aplicación sencilla construida en Flutter, diseñada como un ejemplo base para aprender a implementar una base de datos local usando SQLite.

## Características

- **Agregar especies:** Permite escribir y guardar el nombre de una especie de planta.
- **Listar especies:** Muestra todas las plantas guardadas extrayéndolas directamente desde la base de datos local.
- **Eliminar especies:** Borra registros específicos de la base de datos local al tocar el ícono de eliminar.

## Tecnologías Utilizadas

- [Flutter](https://flutter.dev/)
- [sqflite](https://pub.dev/packages/sqflite) - Para la gestión de la base de datos local (SQLite).
- [path](https://pub.dev/packages/path) - Para el manejo seguro de las rutas de archivos en Android/iOS.

## Cómo empezar

1. Asegúrate de tener Flutter instalado en tu sistema.
2. Abre la carpeta del proyecto en tu editor de código (como VS Code o Android Studio).
3. Ejecuta el siguiente comando para descargar las dependencias necesarias:

   ```bash
   flutter pub get
   ```

4. Conecta tu dispositivo Android o inicia un emulador, y ejecuta la aplicación:

   ```bash
   flutter run
   ```

## Compilación (Generar APK)

Para generar el archivo instalable APK para dispositivos Android de forma optimizada, debes correr el siguiente comando en la terminal:

```bash
flutter build apk --release
```

Una vez finalizado el proceso, el APK resultante se ubicará en la siguiente ruta:
`build\app\outputs\flutter-apk\app-release.apk`
