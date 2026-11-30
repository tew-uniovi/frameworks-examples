// Screenshot configuration for the aquaapp README images, used by the capture scripts of the
// README-examples repository (https://github.com/tew-uniovi/README-examples, folder `src/`).
//
//   FW=angular|react|flutter node <README-examples>/src/capturar.mjs <this file> <output folder>
//
// Example (run from <README-examples>/src, after `npm install`; Chrome and poppler's `pdftocairo` required):
//   FW=react PDFTOCAIRO=<path to pdftocairo> node capturar.mjs <repo>/img/capturas.config.mjs <repo>/aquaapp-frontend-react/img
//
// Requirements: the whole stack must be running (backend + auth, and the three clients: see docker-compose.yml and
// docker-compose.backend.yml). Seed accounts: ana/1234 (USER) and admin/admin (ADMIN). The script writes
// captura-<id>-escritorio|movil.svg and hero-aquaapp-<framework>.svg into the output folder.
// Override the client origin with ORIGEN (default http://localhost:8081|8082|8083).

const FW = process.env.FW;
const PUERTOS = { angular: 8081, react: 8082, flutter: 8083 };
if (!PUERTOS[FW]) throw new Error("Define FW=angular|react|flutter");
const ORIGEN = process.env.ORIGEN ?? `http://localhost:${PUERTOS[FW]}`;
const BASE = `${ORIGEN}/aquaapp/`;
const FLUTTER = FW === "flutter";
const ATTR = FLUTTER ? "flt-semantics-identifier" : "data-testid";

const CUENTAS = { ana: { usuario: "ana", password: "1234" }, admin: { usuario: "admin", password: "admin" } };

async function login(cuenta) {
  const r = await fetch(`${ORIGEN}/auth/login`, {
    method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(CUENTAS[cuenta]),
  });
  if (!r.ok) throw new Error(`Login de ${cuenta} fallido (${r.status})`);
  return (await r.json()).token;
}

/** JWT con firma falsa y caducidad lejana: el cliente lo da por válido y el backend responde 401. */
function tokenFalso() {
  const b64 = (o) => Buffer.from(JSON.stringify(o)).toString("base64url");
  return `${b64({ alg: "HS256", typ: "JWT" })}.${b64({ sub: "ana", roles: ["ROLE_USER"], exp: Math.floor(Date.now() / 1000) + 3600 })}.firma-invalida`;
}

async function admin(metodo, ruta, cuerpo) {
  const t = await login("admin");
  return fetch(`${ORIGEN}${ruta}`, {
    method: metodo,
    headers: { Authorization: `Bearer ${t}`, ...(cuerpo ? { "content-type": "application/json" } : {}) },
    body: cuerpo ? JSON.stringify(cuerpo) : undefined,
  });
}

const tid = (page, id) => page.locator(`[${ATTR}="${id}"]`);

/** Flutter publica el árbol de semántica solo si se pulsa el marcador de accesibilidad. */
async function activarSemantica(page) {
  if (!FLUTTER) return;
  await page.evaluate(() => document.querySelector("flt-semantics-placeholder")?.click());
}

async function fotogramas(page, n = 4) {
  await page.evaluate((n) => new Promise((ok) => { let i = 0; const p = () => (++i >= n ? ok() : requestAnimationFrame(p)); p(); }), n);
}

async function esperar(page, id, estado = "visible") {
  await activarSemantica(page);
  await tid(page, id).first().waitFor({ state: estado, timeout: 30000 });
}

/** Escribe en un campo (misma estrategia que el page object de E2E: foco + relleno del input enfocado). */
async function escribir(page, id, texto) {
  const campo = tid(page, id).first();
  for (let intento = 0; intento < 6; intento++) {
    await campo.click({ timeout: 3000 }).catch(() => campo.focus());
    await fotogramas(page);
    const enfocado = page.locator(":focus");
    await enfocado.fill(texto, { timeout: 3000 }).catch(() => {});
    await fotogramas(page);
    if ((await enfocado.inputValue().catch(() => "")) === texto) return;
  }
  throw new Error(`No se pudo escribir en ${id}`);
}

async function abrirMenuEmbalses(page, opcion) {
  // Flutter collapses the three menus into a single overflow menu on compact screens (< 600 px wide)
  const compacta = FLUTTER && page.viewportSize().width < 600;
  await tid(page, compacta ? "menu-principal" : "menu-embalses").first().click();
  await tid(page, opcion).first().waitFor({ state: "visible" });
}

async function nuevoEmbalse(page) {
  await abrirMenuEmbalses(page, "menu-nuevo");
  await tid(page, "menu-nuevo").first().click();
  await esperar(page, "form-nombre");
}

async function rellenarFormulario(page, nombre, capacidad, nivel) {
  await escribir(page, "form-nombre", nombre);
  await escribir(page, "form-capacidad", capacidad);
  await escribir(page, "form-nivel", nivel);
}

const FILTRO = FLUTTER ? "embalse de" : "Tanes";

const TXT = {
  portada: `aquaapp (${{ angular: "Angular", react: "React", flutter: "Flutter" }[FW]}): listado de embalses en escritorio y en móvil`,
};

const login_ = { id: "login", ruta: "./", cuenta: null, titulo: "Inicio de sesión", async accion(p) { await esperar(p, "auth-dialogo"); } };

const listadoFiltro = {
  id: FLUTTER ? "listado-filtros" : "listado-filtro", ruta: "./", cuenta: "ana",
  titulo: "Listado de embalses filtrado por nombre",
  async accion(p) {
    await esperar(p, "listado-tabla");
    await escribir(p, "listado-filtro", FILTRO);
    await p.waitForTimeout(600);
  },
};

const sinPermiso = {
  id: FW === "angular" ? "error-403" : "sin-permiso", ruta: "./", cuenta: "ana",
  titulo: FLUTTER ? "Aviso de falta de permiso (rol USER)" : FW === "react" ? "Aviso de falta de permiso (403) para un usuario de solo lectura" : "Error 403: sin permiso para escribir",
  async accion(p) {
    await esperar(p, "listado-tabla");
    await nuevoEmbalse(p);
    await rellenarFormulario(p, "Embalse de Alfilorios", "35.5", "20");
    await tid(p, "form-guardar").first().click();
    await esperar(p, "aviso");
    await p.waitForTimeout(500);
  },
};

const formulario = {
  id: FW === "angular" ? "alta" : FW === "react" ? "formulario" : "formulario-alta", ruta: "./", cuenta: "admin",
  titulo: "Formulario de alta de embalse",
  async accion(p) {
    await esperar(p, "listado-tabla");
    await nuevoEmbalse(p);
    await rellenarFormulario(p, "Embalse de Alfilorios", "35.5", "40"); // nivel > capacidad: error de validación
    await tid(p, "form-nombre").first().click(); // saca el foco del campo del nivel para que salga el error
    await p.waitForTimeout(500);
  },
};

const PANTALLAS = {
  angular: [
    login_, listadoFiltro, formulario,
    {
      id: "listado-menu", ruta: "./", cuenta: "admin", titulo: "Listado con el menú de embalses abierto",
      async accion(p) { await esperar(p, "listado-tabla"); await abrirMenuEmbalses(p, "menu-nuevo"); await p.waitForTimeout(400); },
    },
    sinPermiso,
  ],
  react: [
    login_, listadoFiltro, formulario, sinPermiso,
    {
      id: "sesion-no-valida", ruta: "./", cuenta: "falsa", titulo: "Sesión no válida",
      async accion(p) { await esperar(p, "sesion-no-valida"); await p.waitForTimeout(300); },
    },
  ],
  flutter: [
    login_, listadoFiltro, formulario, sinPermiso,
    {
      // Escribe datos en el backend: va la última (antesDeDispositivo limpia lo creado).
      id: "alta-guardada", ruta: "./", cuenta: "admin", titulo: "Listado tras crear un embalse (rol ADMIN)",
      async accion(p) {
        await esperar(p, "listado-tabla");
        await nuevoEmbalse(p);
        await rellenarFormulario(p, "Embalse de Alfilorios", "35.5", "20");
        await tid(p, "form-guardar").first().click();
        await esperar(p, "listado-tabla");
        await p.waitForTimeout(800);
      },
    },
  ],
}[FW];

export default {
  baseUrl: BASE,
  locale: "es-ES",
  listo: "body",
  esperarImagenes: true,
  permitirImagenes: FLUTTER, // CanvasKit pinta en <canvas>: el PDF lo incrusta como bitmap
  css: "* { box-shadow: none !important; }",
  dispositivos: { escritorio: { w: 1280, h: 800 }, movil: { w: 390, h: 844 } },

  async preparar(contexto, pantalla) {
    if (!pantalla.cuenta) return;
    const token = pantalla.cuenta === "falsa" ? tokenFalso() : await login(pantalla.cuenta);
    await contexto.addInitScript((t) => sessionStorage.setItem("jwt", t), token);
  },

  // Deja el backend como estaba (borra lo que hayan creado las capturas anteriores)
  async antesDeDispositivo() {
    const r = await admin("GET", "/api/embalses");
    for (const e of await r.json()) if (e.nombre === "Embalse de Alfilorios") await admin("DELETE", `/api/embalses/${e.id}`);
  },

  principal: { id: "listado", ruta: "./", cuenta: "ana", titulo: "Listado de embalses", async accion(p) { await esperar(p, "listado-tabla"); await p.waitForTimeout(400); } },
  portada: { fichero: `hero-aquaapp-${FW}.svg`, url: `localhost:${PUERTOS[FW]}/aquaapp/`, titulo: TXT.portada },

  pantallas: PANTALLAS,
};
