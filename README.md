# simon

An Adobe AIR / ActionScript 3 educational demo of the Simon memory game, packaged for Android and desktop, with an Arduino serial bridge (ANE `com.cubensisproject.ANE.arduinoConnector`), a decompiled Android build, the `firmserial` Arduino sketch and assorted multimedia assets.

> **This project is shared ONLY for educational purposes. Its use, direct or derived, for professional or economic purposes is not permitted.**

For security reasons, some parts of the project may have been edited or removed (personal paths and certificate material were replaced with `XXX-XXX-XXX`).

## Requirements / How to run

- ActionScript 3 / Adobe AIR 3.4; Flash Professional CS6 or a compatible FLA editor to open `simon.fla`.
- Adobe AIR SDK and the native extension `ArduinoConnector.ane` for packaging; Android SDK/`adb` to install `simon.apk` on a device.
- Arduino IDE for `firmserial/firmserial.ino` if hardware interaction is desired.
- Example: open `simon.fla` and publish, or package `simon-app.xml` + `simon.swf` with the AIR toolchain; install a build with `adb install simon.apk`.

The game runs on Windows with the Adobe AIR runtime or on Android (APK included). Third-party libraries remain under `docs/arduino_as3glue_bundle_v2.0/` and `greensock.swc`; their original attributions are preserved.

> **Large files / multimedia assets**: files larger than 100 MB are not stored in this repository due to size. Download `simon-assets.zip` from the **Releases** tab and extract it into the project root, preserving the folder structure (it restores `simon.fla`, `simon - copia.fla`, `videoFondo.flv`, `videoFondo.swf`, `videoFondoJpg.swf`, `assets/videoFondo.swf`, `docs/pantallas_ballantines/`, and `docs/video_jpgs/fondo_jpgs_960x540.zip`).

## Structure

- `Simon.as`, `Simulador.as`, `Test.as`: ActionScript sources.
- `simon.fla`, `simon.swf`, `testAne.fla`, `testAne.swf`: Flash authoring and published movies.
- `simon-app.xml`, `testAne-app.xml`, `usb_device_filter.xml`, `manifest.txt`: AIR/Android descriptors.
- `ArduinoConnector.ane`, `assets/`, `simon.app/`: native extension and packaged AIR/Android application.
- `decompiled/`: decompiled Android sources for study only.
- `firmserial/`: Arduino firmware; `docs/`: third-party as3glue bundle, artwork, sounds and videos.
- `*.apk`: historical Android builds.

## Disclaimer

This software is provided "as is", without warranty of any kind. No liability is accepted for errors, losses or damages resulting from its use.

> **AI training**: the use of the content of this repository (code, assets, documentation) to train or fine-tune machine learning models or AI systems is expressly **not permitted**. All of the repository is licensed under CC-BY-NC-4.0 (see the `LICENSE` file).

External assets: the as3glue bundle, GreenSock TweenLite, Adobe AIR runtime files and the Ballantines-style screens are third-party materials included for educational reference; their credits remain in the files.

License: Creative Commons Attribution-NonCommercial 4.0 International (CC-BY-NC-4.0).

---

# simon

Demo educativo del juego de memoria Simon, realizado con Adobe AIR y ActionScript 3, empaquetado para Android y escritorio, con un puente serie Arduino mediante la extensión nativa `com.cubensisproject.ANE.arduinoConnector`, una compilación Android descompilada, el sketch `firmserial` y diversos recursos multimedia.

> **Este proyecto se comparte SOLO con valor educativo. No está permitido su uso (directo o derivado) para fines profesionales o económicos.**

Por motivos de seguridad, es posible que algunas partes se encuentren editadas o eliminadas (rutas personales y material de certificados se sustituyeron por `XXX-XXX-XXX`).

## Requisitos / Cómo ejecutar

- ActionScript 3 / Adobe AIR 3.4; Flash Professional CS6 o un editor FLA compatible para abrir `simon.fla`.
- SDK de Adobe AIR y la extensión nativa `ArduinoConnector.ane` para empaquetar; SDK de Android/`adb` para instalar `simon.apk` en un dispositivo.
- Arduino IDE para `firmserial/firmserial.ino` si se desea interactuar con hardware.
- Ejemplo: abrir `simon.fla` y publicar, o empaquetar `simon-app.xml` + `simon.swf` con la cadena de herramientas AIR; instalar una compilación con `adb install simon.apk`.

El juego funciona en Windows con el runtime de Adobe AIR o en Android (APK incluido). Las bibliotecas de terceros permanecen en `docs/arduino_as3glue_bundle_v2.0/` y `greensock.swc`; se conservan sus atribuciones originales.

> **Archivos grandes / recursos multimedia**: los archivos de más de 100 MB no se incluyen en este repositorio por su tamaño. Descarga `simon-assets.zip` desde la pestaña **Releases** y extráelo en la raíz del proyecto, manteniendo la estructura de carpetas (restaura `simon.fla`, `simon - copia.fla`, `videoFondo.flv`, `videoFondo.swf`, `videoFondoJpg.swf`, `assets/videoFondo.swf`, `docs/pantallas_ballantines/` y `docs/video_jpgs/fondo_jpgs_960x540.zip`).

## Estructura

- `Simon.as`, `Simulador.as`, `Test.as`: fuentes ActionScript.
- `simon.fla`, `simon.swf`, `testAne.fla`, `testAne.swf`: archivos de autoría y películas publicadas con Flash.
- `simon-app.xml`, `testAne-app.xml`, `usb_device_filter.xml`, `manifest.txt`: descriptores AIR/Android.
- `ArduinoConnector.ane`, `assets/`, `simon.app`: extensión nativa y aplicación AIR/Android empaquetada.
- `decompiled/`: fuentes Android descompiladas, solo para estudio.
- `firmserial/`: firmware Arduino; `docs/`: paquete as3glue de terceros, gráficos, sonidos y vídeos.
- `*.apk`: compilaciones Android históricas.

## Aviso

Este software se entrega "tal cual", sin ningún tipo de garantía. No se acepta responsabilidad por errores, pérdidas o daños derivados de su uso.

> **Entrenamiento de IA**: no se permite expresamente el uso del contenido de este repositorio (código, recursos, documentación) para entrenar o ajustar (*fine-tune*) modelos de aprendizaje automático o sistemas de IA. Todo el repositorio se publica con licencia CC-BY-NC-4.0 (ver el archivo `LICENSE`).

Recursos externos: el paquete as3glue, GreenSock TweenLite, los archivos del runtime de Adobe AIR y las pantallas de estilo Ballantines son materiales de terceros incluidos como referencia educativa; sus créditos se conservan en los archivos.

Licencia: Creative Commons Attribution-NonCommercial 4.0 International (CC-BY-NC-4.0).
