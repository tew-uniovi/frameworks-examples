# build: compila Flutter Web (CanvasKit) con la ruta base /aquaapp/.
# --no-web-resources-cdn: CanvasKit se sirve desde la propia app, no desde gstatic.com.
FROM ghcr.io/cirruslabs/flutter:3.44.0 AS build
WORKDIR /app
COPY pubspec.yaml pubspec.lock ./
RUN flutter pub get
COPY analysis_options.yaml ./
COPY assets ./assets
COPY web ./web
COPY lib ./lib
RUN flutter build web --release --base-href /aquaapp/ --no-web-resources-cdn
# Se descartan los simbolos de depuracion y las variantes skwasm de CanvasKit, que solo
# usa una compilacion WebAssembly (--wasm): no hacen falta para servir la app.
RUN find build/web/canvaskit -name "*.symbols" -delete && rm -f build/web/canvaskit/skwasm*

# runtime: nginx sirve los estáticos y hace de proxy de /api y /auth
FROM nginx:1.31.10-alpine-slim
# Destinos del proxy; se pueden cambiar con `docker run -e` / environment del compose.
ENV BACKEND_URL=http://backend:8080 \
    AUTH_URL=http://auth:9000 \
    NGINX_ENVSUBST_FILTER="^(BACKEND_URL|AUTH_URL)$"
COPY nginx/default.conf.template /etc/nginx/templates/default.conf.template
COPY --from=build /app/build/web /usr/share/nginx/html/aquaapp
EXPOSE 80
HEALTHCHECK --interval=30s --timeout=3s --retries=3 \
  CMD wget -q --spider http://127.0.0.1/aquaapp/ || exit 1
