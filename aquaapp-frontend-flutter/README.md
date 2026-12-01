<p align="center">
  <img src="../img/aquaapp-logo-horizontal.svg" alt="Logo de Aquaapp" width="320"/>
</p>

<p align="center"><i>Aquaapp — Gestión de recursos hídricos · Cliente web con Flutter (Material 3)</i></p>

<p align="center">
  <img src="img/hero-aquaapp-flutter.svg" alt="Listado de embalses de Aquaapp (Flutter) en escritorio y en móvil" width="900"/>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Stack-Backend-4e6eac?style=for-the-badge" alt="Stack: backend"/><br/>
  <img src="https://img.shields.io/badge/Java-25-b07219?style=for-the-badge&logo=openjdk&logoColor=white" alt="Java 25"/>
  <img src="https://img.shields.io/badge/Spring%20Boot-4.1-6DB33F?style=for-the-badge&logo=springboot&logoColor=white" alt="Spring Boot 4.1"/>
  <img src="https://img.shields.io/badge/Rust-auth%20service-DEA584?style=for-the-badge&logo=rust&logoColor=black" alt="Rust"/>
  <img src="https://img.shields.io/badge/OpenAPI-3-6BA539?style=for-the-badge&logo=openapiinitiative&logoColor=white" alt="OpenAPI 3"/>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Stack-Frontend-4e6eac?style=for-the-badge" alt="Stack: frontend"/><br/>
  <img src="https://img.shields.io/badge/Dart-3.12-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart 3.12"/>
  <img src="https://img.shields.io/badge/Flutter-3.44%20Web-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter 3.44 Web"/>
  <img src="https://img.shields.io/badge/Material%203-%2B%20Icons%20de%20Flutter-6750A4?style=for-the-badge&logo=materialdesign&logoColor=white" alt="Material 3 e Icons de Flutter"/>
  <img src="https://img.shields.io/badge/Nginx-static%20%2B%20proxy-009639?style=for-the-badge&logo=nginx&logoColor=white" alt="Nginx"/>
  <img src="https://img.shields.io/badge/Docker-multi--stage-2496ED?style=for-the-badge&logo=docker&logoColor=white" alt="Docker"/>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge" alt="MIT License"/>
</p>

<p align="center">
  <a href="#capturas-de-pantalla"><img src="https://img.shields.io/badge/-Capturas-4e6eac?style=flat-square"/></a>
  <a href="#instalación-y-puesta-en-marcha"><img src="https://img.shields.io/badge/-Instalación-4e6eac?style=flat-square"/></a>
</p>

## Autor

- [Cristian Augusto](https://github.com/augustocristian)

## Índice

- [Capturas de pantalla](#capturas-de-pantalla)
- [Estructura del proyecto](#estructura-del-proyecto)
- [Requisitos previos](#requisitos-previos)
- [Instalación y puesta en marcha](#instalación-y-puesta-en-marcha)
- [Licencia](#licencia)

## Capturas de pantalla

> Capturas en SVG (Chrome → PDF → SVG). **Nota:** Flutter Web con CanvasKit pinta en un
> `<canvas>`, así que el PDF de Chrome lo incrusta como imagen y **estos SVG contienen un bitmap** en vez de
> vectores (limitación del renderizador canvas).

<p align="center">
  <img src="img/captura-login-escritorio.svg" alt="Diálogo de inicio de sesión en escritorio" width="560"/>
  &nbsp;
  <img src="img/captura-login-movil.svg" alt="Diálogo de inicio de sesión en móvil" width="162"/>
  <br/>
  <em><b>Figura 1 · Inicio de sesión.</b> Sin JWT, la aplicación abre un <code>AlertDialog</code> con usuario y
  contraseña, "Cancelar" y "Entrar"; desde él se pasa al registro con el botón "Regístrate".</em>
</p>

<p align="center">
  <img src="img/captura-listado-filtros-escritorio.svg" alt="Listado de embalses filtrado por nombre en escritorio" width="560"/>
  &nbsp;
  <img src="img/captura-listado-filtros-movil.svg" alt="Listado de embalses filtrado por nombre en móvil" width="162"/>
  <br/>
  <em><b>Figura 2 · Listado con filtro.</b> Tabla paginada con el filtro "embalse de"; en escritorio el panel de
  indicadores queda a un lado y en móvil debajo, donde la tabla se sustituye por tarjetas y los menús por un menú de
  desbordamiento.</em>
</p>

<p align="center">
  <img src="img/captura-formulario-alta-escritorio.svg" alt="Formulario de alta de embalse en escritorio" width="560"/>
  &nbsp;
  <img src="img/captura-formulario-alta-movil.svg" alt="Formulario de alta de embalse en móvil" width="162"/>
  <br/>
  <em><b>Figura 3 · Alta de un embalse.</b> Formulario incrustado en la vista principal (no es un diálogo), abierto
  con el botón flotante "Nuevo embalse", con validación de campos y de que el nivel no supere la capacidad.</em>
</p>

<p align="center">
  <img src="img/captura-sin-permiso-escritorio.svg" alt="Aviso de falta de permiso en escritorio" width="560"/>
  &nbsp;
  <img src="img/captura-sin-permiso-movil.svg" alt="Aviso de falta de permiso en móvil" width="162"/>
  <br/>
  <em><b>Figura 4 · Sin permiso (403).</b> Con la cuenta <code>ana</code> (rol <code>USER</code>, solo lectura), guardar
  devuelve un 403 del backend y se avisa con un <code>SnackBar</code> con la acción "Cerrar".</em>
</p>

<p align="center">
  <img src="img/captura-alta-guardada-escritorio.svg" alt="Listado tras crear un embalse en escritorio" width="560"/>
  &nbsp;
  <img src="img/captura-alta-guardada-movil.svg" alt="Listado tras crear un embalse en móvil" width="162"/>
  <br/>
  <em><b>Figura 5 · Embalse creado.</b> Con <code>admin</code> (rol <code>ADMIN</code>), al guardar se recarga el
  listado, que ya incluye el nuevo embalse, y el panel de indicadores se actualiza.</em>
</p>

## Estructura del proyecto

```
📁 aquaapp-frontend-flutter/
├── 📁 lib/
│   ├── 📁 modelos/
│   ├── 📁 servicios/
│   ├── 📁 estado/
│   ├── 📁 vistas/
│   ├── 📁 widgets/
│   ├── 📁 i18n/
│   ├── 📄 app.dart
│   └── 📄 main.dart
├── 📁 assets/
│   ├── 📁 i18n/
│   ├── 📁 fonts/
│   └── 📄 aquaapp-logo-horizontal.svg
├── 📁 web/
├── 📁 nginx/
│   └── 📄 default.conf.template
├── 📁 test/
├── 📁 img/
├── 📄 Dockerfile
├── 📄 .dockerignore
├── 📄 pubspec.yaml
├── 📄 pubspec.lock
└── 📄 analysis_options.yaml
```

- 📁 `lib/modelos/` — `Embalse` y `ListadoEmbalses` (filtro, paginación y nivel medio, lógica pura sin Flutter)
- 📁 `lib/servicios/` — Clientes HTTP (`AuthApi`, `EmbalsesApi`), lectura del JWT, y la abstracción `Almacen`
  (`sessionStorage`/`localStorage` en `navegador_web.dart`, memoria en los tests)
- 📁 `lib/estado/` — `AppEstado`, un `ChangeNotifier` con la vista actual, la sesión, el idioma y los embalses
- 📁 `lib/vistas/` — Diálogo de login/registro, listado, formulario, "Sesión no válida" y la página principal
- 📁 `lib/widgets/` — Barra de aplicación con sus menús, panel de indicadores, pie, logo y avisos (`SnackBar`)
- 📁 `lib/i18n/` — `Traducciones`: diccionario `clave → texto` cargado con `rootBundle` y formato con `intl`
- 📄 `lib/app.dart` — `MaterialApp` (Material 3, tema claro/oscuro, localización es/en) y `AppScope` (`InheritedNotifier`)
- 📁 `assets/i18n/` — `es.json` y `en.json` del cliente original, más unas pocas claves nuevas (avisos, validación, "Cancelar")
- 📁 `assets/fonts/` — Roboto (Apache 2.0), incluida para no descargarla de Google Fonts
- 📄 `assets/aquaapp-logo-horizontal.svg` — Logo de Aquaapp (el rótulo ya está en trazados, porque `flutter_svg` no pinta `<text>`)
- 📁 `web/` — `index.html`, `manifest.json`, favicon e iconos de la PWA generados a partir del icono de Aquaapp
- 📄 `nginx/default.conf.template` — Plantilla de nginx: estáticos bajo `/aquaapp/` y proxy de `/api/` y `/auth/`
- 📁 `test/` — Pruebas unitarias y de widget (`flutter test`)
- 📁 `img/` — Capturas de este README (los logos están en `../img`)
- 📄 `Dockerfile` — Compilación multi-etapa: imagen de Flutter → nginx

## Requisitos previos

> Estos requisitos complementan a los del backend: el cliente necesita `auth` y `backend` de
> `YYyy-tew-ZZ-UOXXXXX` en marcha (ver su README).

| Herramienta | Versión | Necesaria para |
|---|---|---|
| Docker | 24+ | Construir y ejecutar el cliente, y lanzar `flutter analyze`/`flutter test` sin instalar Flutter |
| Flutter SDK | 3.44 (Dart 3.12) | Solo para desarrollar en local (`flutter run`); el `Dockerfile` ya trae el SDK |
| Backend de Aquaapp | — | `auth` (9000) y `backend` (8080), con su compose en la red `aquaapp-network` |

### Variables de entorno

| Variable | Usada por | Valor por defecto | Descripción |
|---|---|---|---|
| `BACKEND_URL` | nginx (`default.conf.template`) | `http://backend:8080` | Destino del proxy de `/api/*` |
| `AUTH_URL` | nginx (`default.conf.template`) | `http://auth:9000` | Destino del proxy de `/auth/*` |

El entrypoint de `nginx:alpine` sustituye solo estas dos variables al arrancar (`NGINX_ENVSUBST_FILTER`), así que las
variables propias de nginx (`$host`, `$uri`...) se conservan. Los nombres se resuelven en cada petición (`resolver
127.0.0.11`): nginx arranca aunque `backend` o `auth` aún no existan.

## Instalación y puesta en marcha

Primero hay que arrancar el backend siguiendo el README de `YYyy-tew-ZZ-UOXXXXX` (su compose crea la red
`aquaapp-network` con los servicios `auth` y `backend`).

### Con Docker (recomendado)

```bash
# Con el docker-compose.yml de la raíz del repositorio (servicio "flutter", puerto 8083)
docker compose up -d --build flutter

# O a mano, sin el compose
docker build -t aquaapp-frontend-flutter aquaapp-frontend-flutter
docker run -d --name aquaapp-flutter --network aquaapp-network -p 8083:80 aquaapp-frontend-flutter
```

La aplicación queda en **http://localhost:8083/aquaapp/** (la raíz `/` redirige ahí). Usuarios semilla del backend:

| Usuario | Contraseña | Rol |
|---|---|---|
| `ana` | `1234` | `USER` (solo lectura) |
| `admin` | `admin` | `ADMIN` (puede escribir) |

### Desarrollo con el SDK de Flutter

```bash
cd aquaapp-frontend-flutter
flutter pub get
flutter run -d chrome
```

La app llama a rutas del mismo origen (`/api/embalses`, `/auth/login`...), que `flutter run` no proxifica: el servicio
de autenticación tiene CORS permisivo, pero el backend no, y habría que resolver el proxy a mano. Por eso se recomienda
Docker, cuyo nginx ya lo hace.

## Licencia

Este proyecto se distribuye bajo licencia [MIT](https://opensource.org/licenses/MIT).

---

<p align="center">
  <a href="https://www.epigijon.uniovi.es/"><img src="../img/tew-footer.svg" alt="Tecnologías Web - Grado en Ingeniería Informática de Tecnologías de la Información, Escuela Politécnica de Ingeniería de Gijón (Universidad de Oviedo)" height="28"/></a>
</p>
