FROM dart:3.3.0 AS build

WORKDIR /app
COPY pubspec.yaml pubspec.lock ./
RUN dart pub get

COPY . .
RUN dart pub get
RUN dart compile exe bin/main.dart -o bin/server

FROM debian:bookworm-slim

RUN apt-get update \
  && apt-get install -y --no-install-recommends ca-certificates curl \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY --from=build /app/bin/server /app/server
COPY --from=build /app/config /app/config
COPY --from=build /app/web /app/web
COPY --from=build /app/migrations /app/migrations
# Serverpod 2.x only allows development|staging|production modes.
# Use docker.yaml as the development config inside the container.
COPY config/docker.yaml /app/config/development.yaml
COPY config/passwords.docker.yaml /app/config/passwords.yaml

ENV runmode=development
ENV serverid=default
ENV logging=normal
ENV role=monolith

EXPOSE 8080
EXPOSE 8081
EXPOSE 8082

ENTRYPOINT ["/app/server", "--mode", "development", "--server-id", "default", "--logging", "normal", "--role", "monolith", "--apply-migrations"]
