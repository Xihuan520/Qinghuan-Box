<div align="center">

<img src="assets/images/icon.png" alt="Qinghuan Box" width="96">

# Qinghuan Box

**Una caja de herramientas de proxy local de código abierto para jóvenes**
Enrutado por reglas · Suscripciones · Proxy por aplicación · Inspector de peticiones
Todo se ejecuta en el dispositivo. Sin anuncios ni recopilación de datos.

[简体中文](README_zh_CN.md) · [English](README.md) · **Español** · [Русский](README_ru.md) · [العربية](README_ar.md) · [Français](README_fr.md) · [日本語](README_ja.md) · [한국어](README_ko.md)

[![Release](https://img.shields.io/github/v/release/Xihuan520/Qinghuan-Box?style=flat-square&label=release)](https://github.com/Xihuan520/Qinghuan-Box/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/Xihuan520/Qinghuan-Box/total?style=flat-square&logo=github)](https://github.com/Xihuan520/Qinghuan-Box/releases)
[![License](https://img.shields.io/github/license/Xihuan520/Qinghuan-Box?style=flat-square)](LICENSE)

[Descargar](#descargar) · [Instalación](#instalación) · [Uso](#uso) · [Compilar desde el código](#compilar-desde-el-código) · [Aviso legal](#aviso-legal)

</div>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="snapshots/preview-dark.png">
  <img alt="Interfaz real de Qinghuan Box: panel, proxies y herramientas" src="snapshots/preview.png" width="100%">
</picture>

## Introducción

Qinghuan Box es una caja de herramientas de proxy local de código abierto publicada bajo la licencia GPL-3.0 y mantenida por **Feng Qinghuan**.

Ofrece enrutado por reglas, gestión de suscripciones, proxy por aplicación e inspección de peticiones. Toda la configuración y los datos permanecen en el dispositivo. No hay anuncios, ni recopilación de datos personales, ni módulos de seguimiento o analítica.

> Este software **no proporciona nodos proxy, enlaces de suscripción ni servicios de acceso a la red**. Las suscripciones y los nodos deben adquirirse por separado a un proveedor.

## Funciones

- **Enrutado por reglas**: por dominio, IP, GeoIP y GeoSite, con modos Reglas / Global / Directo.
- **Suscripciones**: importar, actualizar y cambiar entre varios perfiles, con editor integrado y scripts de sobrescritura.
- **Proxy por aplicación**: asignar políticas de proxy a cada aplicación (proxy por app en Android).
- **Inspector de peticiones**: conexiones, peticiones, consultas DNS y registros en tiempo real.
- **Múltiples protocolos**: basado en el núcleo mihomo (Clash.Meta), con protocolos habituales y reenvío UDP/QUIC.
- **Copia de seguridad y restauración**: archivos locales y WebDAV.
- **Multilingüe**: chino simplificado, inglés, español, ruso, árabe, francés, japonés y coreano; el árabe admite completamente el diseño RTL.
- **Local primero**: los datos se guardan en el dispositivo; nada se sube, rastrea ni anuncia.

## Descargar

Obtén la última versión en [GitHub Releases](https://github.com/Xihuan520/Qinghuan-Box/releases).

| Plataforma | Versión actual | Notas |
| --- | --- | --- |
| Android | `Qinghuan-Box-0.9.5-arm64-ar.apk` (arm64-v8a) | La mayoría de los teléfonos usan arm64 |
| Windows / macOS / Linux | Compilar desde el código | Consulta las instrucciones de compilación |

> Este paquete está firmado con una clave de depuración. Si ya tienes instalado otro Qinghuan Box / FlClash con otra firma, desinstálalo primero (las firmas distintas no pueden sobrescribirse).

## Instalación

1. Descarga el APK correspondiente e instálalo; permite «Instalar aplicaciones desconocidas» si se solicita.
2. Al iniciar por primera vez, lee y acepta el **aviso legal**; algunas versiones requieren escribir una frase de confirmación.
3. Importa tu suscripción o nodos en «Perfiles» y activa el proxy desde el panel.
4. La instalación, la actualización in situ y el cambio de idioma se verificaron en un vivo iQOO 7 (Android 12).

- Paquete: `com.follow.clash.dev`
- versionName: `0.9.5`
- versionCode: `2026121202`

## Uso

**Importar un perfil desde un enlace.** Se admiten esquemas como `clash://install-config?url=<enlace de suscripción codificado en URL>`.

```text
clash://install-config?url=<enlace de suscripción codificado en URL>
```

**Automatización en Android.** Apps como Tasker o MacroDroid pueden enviar estas acciones:

```text
com.follow.clash.action.START
com.follow.clash.action.STOP
com.follow.clash.action.TOGGLE
```

También puedes activarlas con adb:

```bash
adb shell am start -a com.follow.clash.action.TOGGLE
```

## Compilar desde el código

Necesitas [Flutter](https://docs.flutter.dev/get-started/install) 3.50, [Go](https://go.dev/dl/) 1.27 y [Rust](https://www.rust-lang.org/) (mediante rustup). Android puede compilarse en cualquier sistema; las versiones de escritorio deben compilarse en su sistema operativo correspondiente.

```bash
git clone --recursive https://github.com/Xihuan520/Qinghuan-Box.git
cd Qinghuan-Box
flutter pub get
dart run tool/package.dart android   # o windows, macos, linux
```

El APK de Android se genera en `build/app/outputs/flutter-apk/`. El núcleo Go y las bibliotecas Rust se compilan durante la construcción de Flutter.

## Aviso legal

1. Qinghuan Box es una caja de herramientas de proxy local de código abierto basada en núcleos de código abierto, bajo la licencia GPL-3.0 y mantenida por Feng Qinghuan.
2. Este software no proporciona nodos proxy, enlaces de suscripción ni servicios de acceso a la red; deben adquirirse por separado a un proveedor.
3. Los usuarios deben cumplir las leyes y normativas de su región y usar el software de forma legal; no debe utilizarse para fines ilícitos.
4. Las suscripciones, nodos, reglas, iconos, pieles y otros contenidos de terceros son proporcionados por terceros; el software no garantiza su legalidad, precisión, seguridad o integridad.
5. El software se proporciona «tal cual», sin garantías expresas o implícitas. En la máxima medida permitida por la ley, el autor no es responsable de daños directos o indirectos derivados de su uso.
6. Toda la configuración, suscripciones y reglas se guardan localmente en el dispositivo y son gestionadas por el usuario; las políticas de privacidad de los proveedores de proxy de terceros son responsabilidad de estos.

> El aviso legal completo que se muestra en la primera ejecución tiene prioridad.

## Privacidad y datos

El software no sube datos privados del usuario. Toda la configuración, suscripciones y reglas se almacenan en el dispositivo. No contiene módulos de seguimiento ni analítica.

## Comentarios y soporte

Si encuentras problemas, abre un issue en [GitHub Issues](https://github.com/Xihuan520/Qinghuan-Box/issues) (los Issues deben estar habilitados) o comenta en la página de Release. Al informar, incluye modelo del dispositivo, versión de Android, versión de la app, pasos para reproducir y registros relevantes (oculta los enlaces de suscripción y los detalles de los nodos).

## Licencia de código abierto y agradecimientos

Este proyecto está licenciado bajo la [Licencia GPL-3.0](LICENSE).

- Está construido sobre software de código abierto GPL-3.0; los avisos de copyright permanecen en las cabeceras de los archivos fuente y en el archivo `LICENSE`.
- El núcleo mihomo (Clash.Meta) incluido y otros componentes de código abierto son propiedad de sus respectivos autores.
- Los recursos de terceros, como los iconos de la aplicación, pertenecen a sus respectivos propietarios.

## Autor

Feng Qinghuan (GitHub: [Xihuan520](https://github.com/Xihuan520))

---

Si este proyecto te resulta útil, considera darle una estrella ⭐.
