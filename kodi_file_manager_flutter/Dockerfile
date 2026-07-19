FROM ghcr.io/cirruslabs/flutter:3.22.0 AS build

WORKDIR /app
COPY kodi_file_manager_client ./kodi_file_manager_client
COPY kodi_file_manager_flutter ./kodi_file_manager_flutter

WORKDIR /app/kodi_file_manager_flutter
RUN flutter config --enable-web \
  && flutter pub get \
  && flutter build web --release \
    --dart-define=API_URL=http://localhost:8080/

FROM nginx:1.27-alpine

COPY --from=build /app/kodi_file_manager_flutter/build/web /usr/share/nginx/html
COPY kodi_file_manager_flutter/nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
