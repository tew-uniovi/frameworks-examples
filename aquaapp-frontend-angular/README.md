<p align="center">
  <img src="../img/aquaapp-logo-horizontal.svg" alt="Logo de Aquaapp" width="320"/>
</p>

<p align="center"><i>Cliente web de Aquaapp (gestión de embalses) construido con Angular y Angular Material</i></p>

<p align="center">
  <img src="img/hero-aquaapp-angular.svg" alt="Pantalla principal de Aquaapp (el listado de embalses) en escritorio y en móvil" width="900"/>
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
  <img src="https://img.shields.io/badge/TypeScript-3178C6?style=for-the-badge&logo=typescript&logoColor=white" alt="TypeScript"/>
  <img src="https://img.shields.io/badge/Angular-22-DD0031?style=for-the-badge&logo=angular&logoColor=white" alt="Angular 22"/>
  <img src="https://img.shields.io/badge/Angular%20Material-3-3F51B5?style=for-the-badge&logo=angular&logoColor=white" alt="Angular Material 3"/>
  <img src="https://img.shields.io/badge/RxJS-7.8-B7178C?style=for-the-badge&logo=reactivex&logoColor=white" alt="RxJS"/>
  <img src="https://img.shields.io/badge/Nginx-proxy%20inverso-009639?style=for-the-badge&logo=nginx&logoColor=white" alt="Nginx"/>
  <img src="https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white" alt="Docker"/>
  <img src="https://img.shields.io/badge/Vitest-unit%20tests-6E9F18?style=for-the-badge&logo=vitest&logoColor=white" alt="Vitest"/>
  <img src="https://img.shields.io/badge/Playwright-capturas%20y%20pruebas%20UI-2EAD33?style=for-the-badge&logo=playwright&logoColor=white" alt="Playwright"/>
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

Capturas en SVG (Chrome → PDF → SVG) sobre la aplicación en marcha, siempre
con la versión de **escritorio** (izquierda) y la de **móvil** (derecha).

<p align="center">
  <img src="img/captura-login-escritorio.svg" alt="Diálogo de inicio de sesión en escritorio" width="560"/>
  &nbsp;
  <img src="img/captura-login-movil.svg" alt="Diálogo de inicio de sesión en móvil" width="162"/>
  <br/>
  <em><b>Figura 1 · Inicio de sesión.</b> Sin token en <code>sessionStorage</code> la aplicación arranca con este
  diálogo modal (<code>MatDialog</code>). Siguiendo las convenciones de Material, el título va arriba, los campos en el contenido y,
  en la fila de acciones, "Regístrate" a la izquierda y "Cancelar" y "Entrar" a la derecha. Si las credenciales son
  válidas guarda el JWT y muestra el listado; si no, indica el error en el propio formulario.</em>
</p>

<p align="center">
  <img src="img/captura-listado-filtro-escritorio.svg" alt="Listado de embalses filtrado por nombre en escritorio" width="560"/>
  &nbsp;
  <img src="img/captura-listado-filtro-movil.svg" alt="Listado de embalses filtrado por nombre en móvil" width="162"/>
  <br/>
  <em><b>Figura 2 · Listado con filtro.</b> Título de la página con el botón "Nuevo embalse" y, dentro de una tarjeta
  (<code>MatCard</code> con borde), el filtro por nombre ("Tanes") y la tabla de embalses (<code>MatTable</code>) paginada
  de 5 en 5 (<code>MatPaginator</code>). A un lado, otra tarjeta hace de panel lateral con los indicadores (nº de embalses y
  nivel medio). Usuario <code>ana</code> (rol <code>USER</code>).</em>
</p>

<p align="center">
  <img src="img/captura-alta-escritorio.svg" alt="Formulario de alta de embalse con un error de validación en escritorio" width="560"/>
  &nbsp;
  <img src="img/captura-alta-movil.svg" alt="Formulario de alta de embalse con un error de validación en móvil" width="162"/>
  <br/>
  <em><b>Figura 3 · Alta de embalse.</b> Formulario reactivo en una tarjeta, con campos `outline`, la unidad (hm³) como sufijo y una ayuda
  (<code>mat-hint</code>) bajo el nivel. Aquí el nivel (40 hm³) supera la capacidad (35,5 hm³): el formulario no se envía
  y el error (<code>mat-error</code>) sustituye a la ayuda. El mismo formulario sirve
  para editar un embalse existente.</em>
</p>

<p align="center">
  <img src="img/captura-listado-menu-escritorio.svg" alt="Listado con el menú Embalses desplegado en escritorio" width="560"/>
  &nbsp;
  <img src="img/captura-listado-menu-movil.svg" alt="Listado con el menú Embalses desplegado en móvil" width="162"/>
  <br/>
  <em><b>Figura 4 · Menú y panel de indicadores.</b> Sesión del administrador (<code>admin</code>): la barra superior
  muestra el saludo "Hola, admin" y el menú <b>Embalses</b> (<code>MatMenu</code>) con "Listado" y "Nuevo embalse".
  En móvil los menús se reducen a su icono.</em>
</p>

<p align="center">
  <img src="img/captura-error-403-escritorio.svg" alt="Aviso de permiso denegado al intentar guardar con un usuario de solo lectura, en escritorio" width="560"/>
  &nbsp;
  <img src="img/captura-error-403-movil.svg" alt="Aviso de permiso denegado al intentar guardar con un usuario de solo lectura, en móvil" width="162"/>
  <br/>
  <em><b>Figura 5 · Error 403.</b> Un usuario de solo lectura (<code>ana</code>) intenta guardar: el backend responde
  <code>403</code> y la aplicación muestra el aviso "No tienes permiso para esta acción" (<code>MatSnackBar</code>, con la acción "Cerrar")
  sin perder lo escrito en el formulario.</em>
</p>

## Estructura del proyecto

```
📁 aquaapp-frontend-angular/
├── 📁 src/
│   ├── 📁 app/
│   │   ├── 📄 app.ts / app.html / app.css        # Componente raíz: cabecera, <main>, <aside>, pie
│   │   ├── 📄 app.config.ts                      # Proveedores: HttpClient + interceptor, carga inicial de i18n
│   │   ├── 📄 cabecera.*                         # Barra superior: logo, menús Embalses / Cuenta / Idioma
│   │   ├── 📄 listado.*                          # Filtro, tabla paginada y acciones editar/eliminar
│   │   ├── 📄 formulario.*                       # Alta y edición de embalses (formulario reactivo)
│   │   ├── 📄 auth-dialog.*                      # Diálogo de login y registro
│   │   ├── 📄 error-auth.ts                      # Vista "Sesión no válida"
│   │   ├── 📄 panel.ts                           # Panel lateral con los indicadores
│   │   ├── 📄 sesion.service.ts                  # JWT, usuario, caducidad, login y registro
│   │   ├── 📄 embalse.service.ts                 # CRUD contra /api/embalses y estado del listado
│   │   ├── 📄 vista.service.ts                   # Vista activa, diálogo, 401 / 403
│   │   ├── 📄 i18n.service.ts                    # Textos es/en en tiempo de ejecución, Intl
│   │   ├── 📄 auth.interceptor.ts                # Interceptor funcional: cabecera Bearer
│   │   ├── 📄 modelos.ts                         # Interfaces Embalse y Credenciales
│   │   └── 📄 *.spec.ts                          # Pruebas unitarias (Vitest)
│   ├── 📄 index.html                             # title, description y theme-color (claro/oscuro)
│   ├── 📄 main.ts
│   └── 📄 styles.scss                            # Tema Material 3 (azul, claro/oscuro) y estilos globales
├── 📁 public/
│   ├── 📁 i18n/                                  # es.json y en.json (claves del cliente original)
│   ├── 📁 img/                                   # Logo de Aquaapp
│   └── 📄 favicon.ico
├── 📁 nginx/
│   └── 📄 default.conf.template                  # Estáticos bajo /aquaapp/ + proxy /api y /auth
├── 📁 img/                                       # Capturas SVG de este README (los logos están en ../img)
├── 📄 Dockerfile                                 # Compilación con Node y servidor nginx
├── 📄 proxy.conf.json                            # Proxy de "ng serve" (desarrollo)
├── 📄 angular.json
├── 📄 tsconfig*.json
└── 📄 package.json
```

- 📁 `src/app/` — Un componente *standalone* por pantalla o zona (cabecera, listado, formulario, diálogo, panel) y
  los servicios que guardan el estado en *signals*. No hay *router*: la aplicación tiene una sola URL.
- 📄 `sesion.service.ts` — Guarda el JWT en `sessionStorage["jwt"]`, deduce el usuario del claim `sub` y detecta la
  caducidad con el claim `exp`.
- 📄 `embalse.service.ts` — `HttpClient` contra `/api/embalses` y estado derivado del listado (`computed`: filtrados,
  página actual, total de páginas, nivel medio).
- 📄 `auth.interceptor.ts` — Añade `Authorization: Bearer <jwt>` a las peticiones a `/api/**`.
- 📄 `i18n.service.ts` — Carga `public/i18n/<idioma>.json` con `fetch` del `HttpClient`; el idioma se guarda en
  `localStorage["idioma"]`.
- 📁 `public/i18n/` — Los mismos `es.json` y `en.json` del cliente original, con unas pocas claves nuevas
  (`comun.*`, `error.*`, `form.obligatorio`, `form.minimo`, `form.nivelAyuda`, `listado.vacio`, `listado.porPagina`, `listado.primera`, `listado.ultima`, `nav.idioma`; el pie está en minúscula tras la primera palabra, como pide Material) para que no quede ningún texto fijo en las plantillas.
- 📄 `nginx/default.conf.template` — Plantilla de nginx; el contenedor sustituye `BACKEND_URL` y `AUTH_URL` al
  arrancar.
- 📄 `proxy.conf.json` — Reenvía `/api` y `/auth` durante el desarrollo con `npm start`.

## Requisitos previos

| Herramienta | Versión | Necesaria para |
|---|---|---|
| Node.js | 22.22+, 24.15+ o 26+ (probado con 24) | Compilar y ejecutar la aplicación en desarrollo (`npm start`, `ng build`, `ng test`) |
| Docker | 24+ | Construir la imagen y desplegar con nginx |
| Backend de Aquaapp | — | Backend Spring Boot (`backend`) y servicio de autenticación (`auth`) de `YYyy-tew-ZZ-UOXXXXX` arrancados con Docker en la red `aquaapp-network` |

### Variables de entorno

Las lee el contenedor de nginx (la plantilla `nginx/default.conf.template` pasa por `envsubst` al arrancar):

| Variable | Valor por defecto | Descripción |
|---|---|---|
| `BACKEND_URL` | `http://backend:8080` | URL del backend al que se reenvía `/api/*` |
| `AUTH_URL` | `http://auth:9000` | URL del servicio de autenticación al que se reenvía `/auth/*` (sin el prefijo) |

El `docker-compose.yml` de la raíz del repositorio las pasa a cada variante y publica el puerto con la variable
`ANGULAR_PORT` (por defecto `8081`); ver [`.env.example`](../.env.example).

## Instalación y puesta en marcha

Arranca primero el stack de `YYyy-tew-ZZ-UOXXXXX` (servicios
`auth` y `backend`) con Docker: crea la red compartida `aquaapp-network`. Usuarios semilla: `ana` / `1234` (rol
`USER`, solo lectura) y `admin` / `admin` (rol `ADMIN`, puede escribir).

### Desarrollo

```bash
cd aquaapp-frontend-angular
npm install
npm start            # ng serve en http://localhost:4200/
```

`ng serve` usa [`proxy.conf.json`](proxy.conf.json): reenvía `/api` a `http://localhost:18080` (el puerto que publica
el backend en el host en este entorno) y `/auth` a `http://localhost:9000` (quitando el prefijo). **Ajusta esos
puertos** si tu backend o tu servicio de autenticación publican otros.

### Despliegue con Docker

La imagen compila la SPA con `--base-href /aquaapp/` y la sirve con nginx. El contenedor debe unirse a la red del
stack Spring para resolver `backend` y `auth`:

```bash
docker build -t aquaapp-frontend-angular .
docker run -d --name aquaapp-angular --network aquaapp-network -p 8081:80 aquaapp-frontend-angular
```

O, desde la raíz del repositorio, con el `docker-compose.yml` (que declara `aquaapp-network` como red externa y levanta
también las otras variantes del cliente si no se indica el servicio):

```bash
docker compose up -d --build angular
```

La aplicación queda en **http://localhost:8081/aquaapp/** (`/` redirige a `/aquaapp/`). Se puede usar otro backend con
`-e BACKEND_URL=... -e AUTH_URL=...`; como nginx resuelve los nombres en tiempo de ejecución, el contenedor arranca
aunque el backend todavía no exista.

## Licencia

Este proyecto se distribuye bajo licencia [MIT](https://opensource.org/licenses/MIT).

---

<p align="center">
  <a href="https://www.epigijon.uniovi.es/"><img src="../img/tew-footer.svg" alt="Tecnologías Web - Grado en Ingeniería Informática de Tecnologías de la Información, Escuela Politécnica de Ingeniería de Gijón (Universidad de Oviedo)" height="28"/></a>
</p>
