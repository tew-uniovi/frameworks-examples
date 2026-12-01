<p align="center">
  <img src="../img/aquaapp-logo-horizontal.svg" alt="Logo de Aquaapp" width="320"/>
</p>

<p align="center"><i>Aquaapp — Gestión de recursos hídricos · Cliente web con React y Material UI</i></p>

<p align="center">
  <img src="img/hero-aquaapp-react.svg" alt="Listado de embalses de Aquaapp (React) en escritorio y en móvil" width="900"/>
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
  <img src="https://img.shields.io/badge/TypeScript-7-3178C6?style=for-the-badge&logo=typescript&logoColor=white" alt="TypeScript"/>
  <img src="https://img.shields.io/badge/React-19-61DAFB?style=for-the-badge&logo=react&logoColor=black" alt="React 19"/>
  <img src="https://img.shields.io/badge/Vite-8-646CFF?style=for-the-badge&logo=vite&logoColor=white" alt="Vite"/>
  <img src="https://img.shields.io/badge/MUI-9-007FFF?style=for-the-badge&logo=mui&logoColor=white" alt="Material UI"/>
  <img src="https://img.shields.io/badge/Material%20Icons-757575?style=for-the-badge&logo=materialdesign&logoColor=white" alt="Material Icons"/>
  <img src="https://img.shields.io/badge/Vitest-Testing%20Library-6E9F18?style=for-the-badge&logo=vitest&logoColor=white" alt="Vitest"/>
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

> Capturas en **SVG** (vectorial) generadas con Chrome → PDF → SVG, con el stack arrancado y en español. Muestran la versión de **escritorio** (izquierda) y la
> de **móvil** (derecha).

<p align="center">
  <img src="img/captura-login-escritorio.svg" alt="Diálogo de inicio de sesión en escritorio" width="560"/>
  &nbsp;
  <img src="img/captura-login-movil.svg" alt="Diálogo de inicio de sesión en móvil" width="162"/>
  <br/>
  <em><b>Figura 1 · Inicio de sesión.</b> Al arrancar sin token se abre el diálogo de login (<code>Dialog</code> de
  MUI con <code>DialogActions</code>: "Cancelar" y "Entrar"), compartido con el registro. Si las credenciales son
  válidas guarda el JWT y pasa al listado; si no, muestra el error en el propio formulario.</em>
</p>

<p align="center">
  <img src="img/captura-listado-filtro-escritorio.svg" alt="Listado de embalses filtrado por nombre en escritorio" width="560"/>
  &nbsp;
  <img src="img/captura-listado-filtro-movil.svg" alt="Listado de embalses filtrado por nombre en móvil" width="162"/>
  <br/>
  <em><b>Figura 2 · Listado con filtro por nombre.</b> Tabla de embalses con filtro, paginación de 5 en 5
  (<code>TablePagination</code>, "Página X de Y" y flechas con nombre accesible), botones de editar y eliminar
  (<code>IconButton</code> con <code>Tooltip</code> y <code>aria-label</code>) y, a la derecha, el panel con el
  número de embalses y el nivel medio. En móvil el panel pasa debajo de la tabla, se oculta la columna Id y los
  menús de la barra quedan reducidos a iconos con <code>Tooltip</code>.</em>
</p>

<p align="center">
  <img src="img/captura-formulario-escritorio.svg" alt="Formulario de alta de embalse en escritorio" width="560"/>
  &nbsp;
  <img src="img/captura-formulario-movil.svg" alt="Formulario de alta de embalse en móvil" width="162"/>
  <br/>
  <em><b>Figura 3 · Alta de embalse.</b> El formulario se incrusta en la página (no es un modal) y sirve también
  para editar. Valida que el nivel actual no supere la capacidad antes de enviar.</em>
</p>

<p align="center">
  <img src="img/captura-sin-permiso-escritorio.svg" alt="Aviso de falta de permiso al guardar con un usuario de solo lectura, en escritorio" width="560"/>
  &nbsp;
  <img src="img/captura-sin-permiso-movil.svg" alt="Aviso de falta de permiso al guardar con un usuario de solo lectura, en móvil" width="162"/>
  <br/>
  <em><b>Figura 4 · Permisos (403).</b> El usuario <code>ana</code> (rol <code>USER</code>, solo lectura) intenta
  guardar un embalse: el backend responde 403 y el cliente muestra un <code>Snackbar</code> con un
  <code>Alert</code> ("No tienes permiso para esta acción") y un botón para cerrarlo.</em>
</p>

<p align="center">
  <img src="img/captura-sesion-no-valida-escritorio.svg" alt="Vista de sesión no válida en escritorio" width="560"/>
  &nbsp;
  <img src="img/captura-sesion-no-valida-movil.svg" alt="Vista de sesión no válida en móvil" width="162"/>
  <br/>
  <em><b>Figura 5 · Sesión no válida.</b> Si el backend responde 401 a una petición con un token que el cliente
  creía vigente (firma incorrecta, secreto cambiado...), se limpia la sesión y se ofrece volver al login.</em>
</p>

## Estructura del proyecto

```
📁 aquaapp-frontend-react/
├── 📁 src/
│   ├── 📁 api/              # fetch tipado: auth, embalses, token, ErrorApi
│   ├── 📁 components/       # BarraNavegacion, MenuBoton, DialogoAuth, PanelIndicadores
│   ├── 📁 views/            # ListadoView, FormularioView, ErrorAuthView
│   ├── 📁 context/          # Contextos de sesión (JWT) e i18n y sus providers
│   ├── 📁 hooks/            # useEmbalses, useListado, useBodyListo
│   ├── 📁 utils/            # Funciones puras: jwt, i18n (Intl), filtro y paginación
│   ├── 📁 assets/           # Logo de Aquaapp
│   ├── 📁 test/             # Utilidades de las pruebas (setup, JWT falso, render con i18n)
│   ├── 📄 App.tsx
│   ├── 📄 main.tsx
│   └── 📄 tema.ts
├── 📁 public/
│   ├── 📁 i18n/             # es.json y en.json (cargados en tiempo de ejecución)
│   └── 📄 favicon.ico
├── 📁 nginx/
│   └── 📄 default.conf.template
├── 📁 img/                  # Capturas (SVG) de este README (los logos están en ../img)
├── 📄 index.html
├── 📄 vite.config.ts
├── 📄 tsconfig.json         # (+ tsconfig.app.json y tsconfig.node.json)
├── 📄 .oxlintrc.json
├── 📄 Dockerfile
├── 📄 .dockerignore
└── 📄 package.json
```

- 📁 `api/` — Módulo de acceso a la API: `http.ts` (`apiFetch`, que adjunta el JWT y lanza `ErrorApi` si la respuesta no es 2xx), `embalses.ts` (CRUD), `auth.ts` (login y registro) y `token.ts` (`sessionStorage`)
- 📁 `components/` — Piezas de interfaz reutilizables con MUI: `AppBar` con menús (`Menu`/`MenuItem`), diálogo de login/registro y panel de indicadores
- 📁 `views/` — Las pantallas que se muestran en `<main>`: listado, formulario de alta/edición y "sesión no válida"
- 📁 `context/` — `SesionProvider` (usuario y JWT) e `I18nProvider` (textos, idioma y formato `Intl`), con sus hooks `useSesion` y `useI18n`
- 📁 `hooks/` — `useEmbalses` (datos y operaciones CRUD), `useListado` (filtro y paginación) y `useBodyListo` (atributo `data-listo`)
- 📁 `utils/` — Lógica sin React, fácil de probar: lectura del JWT, idioma inicial y formatos, filtrado y paginación
- 📁 `public/i18n/` — Los `es.json` y `en.json` del cliente original (más claves nuevas: `error.sinPermiso`, `error.servidor`, `comun.cerrar`, `comun.cancelar`, `nav.idioma` y `app.descripcion`)
- 📁 `nginx/` — Plantilla de Nginx: estáticos bajo `/aquaapp/` y proxy de `/api/` y `/auth/`
- 📄 `src/tema.ts` — Tema de MUI (`createTheme` con variables CSS y esquemas claro/oscuro) a partir del azul del logo
- 📄 `Dockerfile` — Imagen multi-stage: `node` compila con Vite y `nginx:alpine` sirve el resultado
- 📄 `vite.config.ts` — `base: '/aquaapp/'`, proxy de desarrollo (`/api`, `/auth`) y configuración de Vitest

## Requisitos previos

| Herramienta | Versión | Necesaria para |
|---|---|---|
| Node.js | 24 (la versión con la que se ha probado) | `npm run dev`, build, lint y pruebas |
| Docker | 24+ | Construir y ejecutar la imagen (Nginx) |
| Stack de `YYyy-tew-ZZ-UOXXXXX` | — | La SPA necesita `auth` y `backend` arrancados (`docker compose up -d --build` en ese repositorio), que crea la red `aquaapp-network` |

### Variables de entorno

| Variable | Usada por | Valor por defecto | Descripción |
|---|---|---|---|
| `BACKEND_URL` | Nginx (contenedor) y `vite.config.ts` (`npm run dev`) | `http://backend:8080` (contenedor) · `http://localhost:8080` (dev) | URL del backend al que se reenvía `/api/*` |
| `AUTH_URL` | Nginx (contenedor) y `vite.config.ts` (`npm run dev`) | `http://auth:9000` (contenedor) · `http://localhost:9000` (dev) | URL del servicio de autenticación al que se reenvía `/auth/*` |

En el contenedor, Nginx sustituye `BACKEND_URL` y `AUTH_URL` en la plantilla `nginx/default.conf.template` al
arrancar (`envsubst`). En desarrollo, el proxy de Vite las lee del entorno o de un fichero `.env.local`
(p. ej. `BACKEND_URL=http://localhost:18080 npm run dev` si el 8080 de tu máquina está ocupado).

## Instalación y puesta en marcha

Arranca primero el stack de `YYyy-tew-ZZ-UOXXXXX` (servicios `auth` y `backend`), que crea la red
`aquaapp-network`; después, la SPA con una de estas dos opciones.

**Desarrollo** (Vite con recarga en caliente y proxy hacia `localhost`):

```bash
cd aquaapp-frontend-react
npm install
npm run dev            # http://localhost:5173/aquaapp/
```

**Despliegue con Docker** (Nginx en la red del stack):

```bash
# Desde la raíz del repositorio
docker build -t aquaapp-frontend-react aquaapp-frontend-react
docker run -d --name aquaapp-react \
  --network aquaapp-network -p 8082:80 aquaapp-frontend-react
```

También se puede levantar con el [`docker-compose.yml`](../docker-compose.yml) de la raíz del repositorio, que
declara `aquaapp-network` como red externa y publica la variante React en el puerto 8082 (variable `REACT_PORT`):
`docker compose up -d --build react`.

La aplicación queda disponible en **http://localhost:8082/aquaapp/** (`/` redirige ahí). Usuarios semilla del
servicio de autenticación:

| Usuario | Contraseña | Rol | Permisos |
|---|---|---|---|
| `ana` | `1234` | `USER` | Solo lectura (las escrituras devuelven 403) |
| `admin` | `admin` | `ADMIN` | Lectura y escritura |

Nginx arranca aunque `backend` o `auth` no existan todavía (resuelve sus nombres en cada petición): hasta que
aparezcan, `/api/` y `/auth/` responden `502`.

## Licencia

Este proyecto se distribuye bajo licencia [MIT](https://opensource.org/licenses/MIT).

---

<p align="center">
  <a href="https://www.epigijon.uniovi.es/"><img src="../img/tew-footer.svg" alt="Tecnologías Web - Grado en Ingeniería Informática de Tecnologías de la Información, Escuela Politécnica de Ingeniería de Gijón (Universidad de Oviedo)" height="28"/></a>
</p>
