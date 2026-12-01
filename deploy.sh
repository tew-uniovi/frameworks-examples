#!/usr/bin/env bash
# Despliegue de los clientes de aquaapp (Angular, React y Flutter) con Docker
# Compose: construye las imagenes, levanta los contenedores y espera a que
# esten sanos. Cada cliente sale por su puerto (8081, 8082 y 8083).
#
# Los clientes necesitan el backend y el servicio de autenticacion en la red
# de Docker "aquaapp-network". Arranca antes el stack del repositorio del
# backend (YYyy-tew-ZZ-UOXXXXX), que crea esa red, o usa --con-backend para
# levantarlos desde las imagenes privadas de GHCR (requiere haber hecho
# "docker login ghcr.io" con acceso a los paquetes).
#
# Requisitos en el PATH: docker (con el plugin compose).
#
# Variables de entorno opcionales (tambien se leen de .env; ver .env.example):
#   AQUAAPP_NETWORK   nombre de la red compartida (por defecto aquaapp-network).
#   ANGULAR_PORT, REACT_PORT, FLUTTER_PORT   puertos publicados en el host.
#
# Uso: ./deploy.sh [opciones] [angular] [react] [flutter | all]
#   (sin frameworks, se despliegan los tres)
#
# Opciones:
#   --down          detiene y elimina los contenedores en lugar de desplegar
#   --status        muestra el estado y las URL, sin cambiar nada
#   --no-build      no reconstruye las imagenes (usa las que ya existen)
#   --con-backend   levanta antes backend y auth desde GHCR
#                   (docker-compose.backend.yml); con --down tambien los baja
#   -h, --help      muestra esta ayuda

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

ALL_SERVICES=(angular react flutter)
BACKEND_COMPOSE="docker-compose.backend.yml"

ACTION=up
BUILD=1
WITH_BACKEND=0
SERVICES=()

log() { printf '==> %s\n' "$*"; }
die() {
  echo "ERROR: $*" >&2
  exit 1
}

# La ayuda es el bloque de comentarios de la cabecera (hasta la primera linea
# que no empieza por "#").
usage() {
  awk 'NR == 1 { next } /^#/ { sub(/^# ?/, ""); print; next } { exit }' "${BASH_SOURCE[0]}"
}

while [ $# -gt 0 ]; do
  case "$1" in
    --down) ACTION=down ;;
    --status) ACTION=status ;;
    --no-build) BUILD=0 ;;
    --con-backend) WITH_BACKEND=1 ;;
    -h | --help)
      usage
      exit 0
      ;;
    all) SERVICES=("${ALL_SERVICES[@]}") ;;
    angular | react | flutter) SERVICES+=("$1") ;;
    *) die "argumento desconocido '$1' (usa --help)." ;;
  esac
  shift
done
[ ${#SERVICES[@]} -gt 0 ] || SERVICES=("${ALL_SERVICES[@]}")

command -v docker >/dev/null 2>&1 || die "falta 'docker' en el PATH."
docker compose version >/dev/null 2>&1 || die "falta el plugin 'docker compose'."
docker info >/dev/null 2>&1 || die "el demonio de Docker no responde (esta arrancado Docker?)."

# Valor de una variable: entorno primero y, si no, la linea VAR=valor de .env.
env_or_dotenv() {
  local name="$1" default="$2" value="${!1:-}"
  if [ -z "$value" ] && [ -f .env ]; then
    value="$(sed -n "s/^[[:space:]]*$name=//p" .env | tail -n 1 | tr -d '\r"'"'")"
  fi
  printf '%s' "${value:-$default}"
}

NETWORK="$(env_or_dotenv AQUAAPP_NETWORK aquaapp-network)"

# Puerto publicado de un servicio, tal como lo ha resuelto compose.
published_port() {
  # Sin contenedor en marcha, "compose port" falla: se devuelve vacio.
  docker compose port "$1" 80 2>/dev/null | head -n 1 | sed 's/.*://' || true
}

print_urls() {
  local svc port
  for svc in "${SERVICES[@]}"; do
    port="$(published_port "$svc")"
    if [ -n "$port" ]; then
      printf '    %-8s -> http://localhost:%s/aquaapp/\n' "$svc" "$port"
    else
      printf '    %-8s -> (no esta en marcha)\n' "$svc"
    fi
  done
}

case "$ACTION" in
  status)
    log "Estado de los clientes:"
    docker compose ps --all "${SERVICES[@]}"
    echo
    print_urls
    ;;

  down)
    log "Deteniendo: ${SERVICES[*]}"
    if [ ${#SERVICES[@]} -eq ${#ALL_SERVICES[@]} ]; then
      docker compose down --remove-orphans
    else
      docker compose rm --stop --force "${SERVICES[@]}"
    fi
    if [ "$WITH_BACKEND" -eq 1 ]; then
      log "Deteniendo backend y auth..."
      docker compose -f "$BACKEND_COMPOSE" down
    fi
    ;;

  up)
    if [ "$WITH_BACKEND" -eq 1 ]; then
      log "Levantando backend y auth desde GHCR (crea la red $NETWORK)..."
      docker compose -f "$BACKEND_COMPOSE" up -d --wait
    fi

    docker network inspect "$NETWORK" >/dev/null 2>&1 ||
      die "no existe la red '$NETWORK'. Arranca antes el backend y auth (el compose del repositorio del backend la crea) o usa --con-backend."

    BUILD_FLAG=--build
    [ "$BUILD" -eq 1 ] || BUILD_FLAG=--no-build

    log "Desplegando: ${SERVICES[*]}"
    docker compose up -d "$BUILD_FLAG" --wait --wait-timeout 600 "${SERVICES[@]}"

    echo
    log "Clientes desplegados:"
    print_urls
    echo
    echo "    Usuarios de prueba: ana / 1234 (solo lectura) y admin / admin (administrador)"
    ;;
esac
