# Kodi File Manager

A local media metadata manager for Kodi libraries. Import and edit NFO files, scrape TheTVDB, store artwork and cast, export Kodi-compatible NFOs, and serve metadata over a REST API for a future Kodi addon.

Built as a Serverpod + Flutter monorepo:

| Package | Role |
|---------|------|
| `kodi_file_manager_server` | Backend (Postgres, NFO import/export, TVDB scrape, REST) |
| `kodi_file_manager_client` | Generated Serverpod client |
| `kodi_file_manager_flutter` | Web/desktop admin UI |

## Features

- **Media kinds:** TV shows, episodes, movies, music videos, albums, artists
- **NFO import/export** for Kodi-style XML (`.nfo`), plus SRT subtitle import
- **Full metadata editing** (plots, ratings, external IDs, artwork, cast/crew)
- **TheTVDB scrape** from series/movie URLs into the database
- **Artwork caching** under the media mount (posters, fanart, person images)
- **REST API** for HTTP clients / Kodi addons (plain JSON + raw image URLs)
- **Admin tools:** library browser, clear database, light/dark theme

## Quick start (Docker)

```bash
cp .env.example .env
# Edit .env — set MEDIA_PATH, optionally TVDB_API_KEY / TVDB_PIN

docker compose up -d --build
```

Then open:

| Service | URL |
|---------|-----|
| Admin UI | http://localhost:3000 |
| Serverpod API | http://localhost:8080 |
| REST API | http://localhost:8082/api/v1 |
| Health check | http://localhost:8082/health |

Host media is mounted into the server at `/media` (see `MEDIA_PATH` in `.env`).

```bash
docker compose logs -f server
docker compose down
```

## Configuration

Copy `.env.example` to `.env` (`.env` is gitignored).

| Variable | Purpose |
|----------|---------|
| `MEDIA_PATH` | Host folder mounted as `/media` in the server |
| `DEV_CLEAR_ON_START` | If `true`, wipe DB + cached images on every server restart (keep `false` for persistence) |
| `TVDB_API_KEY` | TheTVDB API v4 key ([api-information](https://thetvdb.com/api-information)) |
| `TVDB_PIN` | Subscriber PIN (required for some key types) |
| `REST_API_KEY` | Optional. If set, REST clients must send `X-Api-Key` or `?api_key=` |

## Using the admin UI

1. Open http://localhost:3000
2. **Import** — paste a TheTVDB series/movie URL, or drop `.nfo` / `.srt` files
3. Browse TV Shows, Movies, Music Videos, Albums, Artists, People
4. Edit metadata, replace artwork, then **Export NFO** / **Download NFO**

Theme toggle (system / light / dark) is in the home app bar.

## REST API

Base URL: `http://localhost:8082/api/v1`

Examples:

```bash
curl http://localhost:8082/health
curl http://localhost:8082/api/v1
curl http://localhost:8082/api/v1/movies
curl http://localhost:8082/api/v1/tvshows/1
curl http://localhost:8082/api/v1/tvshows/1/episodes
curl -o poster.jpg http://localhost:8082/api/v1/movies/1/poster
curl http://localhost:8082/api/v1/movies/1/nfo
```

`GET /api/v1` returns the full endpoint list. Responses are plain JSON (not Serverpod RPC). Image routes return raw binary; `/nfo` returns Kodi XML.

When `REST_API_KEY` is set:

```bash
curl -H "X-Api-Key: your-key" http://localhost:8082/api/v1/movies
```

Health endpoints (`/health`, `/api/v1/health`) stay public and verify database connectivity.

## TheTVDB scraping

1. Set `TVDB_API_KEY` (and `TVDB_PIN` if required) in `.env`
2. Restart: `docker compose up -d server`
3. In **Import**, paste a URL such as:
   - `https://www.thetvdb.com/series/...`
   - `https://www.thetvdb.com/movies/...`

Series imports include episodes, artwork, cast, and external IDs. Re-scraping the same TVDB id updates the existing record.

## Ports

| Port | Service |
|------|---------|
| 3000 | Flutter web UI (nginx) |
| 8080 | Serverpod API (Flutter client) |
| 8081 | Serverpod Insights |
| 8082 | Relic web server (REST + health) |
| 8090 | Postgres |

## Development

### Regenerate Serverpod code

After changing `*.spy.yaml` models or endpoints:

```bash
cd kodi_file_manager_server
serverpod generate
serverpod create-migration   # if schema changed
```

### Local Flutter (against Docker server)

```bash
cd kodi_file_manager_flutter
flutter pub get
flutter run -d chrome --dart-define=API_URL=http://localhost:8080/
```

### Analyze

```bash
cd kodi_file_manager_server && dart analyze lib
cd kodi_file_manager_flutter && dart analyze lib
```

## Project layout

```
kodi_file_manager/
├── docker-compose.yml
├── .env.example
├── media/                      # default media mount
├── kodi_file_manager_server/   # Serverpod backend
│   ├── lib/src/endpoints/
│   ├── lib/src/services/       # NFO, TVDB, artwork, library
│   ├── lib/src/web/rest/       # REST API routes
│   └── migrations/
├── kodi_file_manager_client/   # generated client
└── kodi_file_manager_flutter/  # admin UI
```

## Notes

- Downloaded artwork is stored on the media mount: `/media/.kfm_artwork` (posters/fanart) and `/media/.kfm_people` (cast/crew). These persist across container restarts with your `MEDIA_PATH` folder.
- Imports and TVDB scrapes download remote artwork automatically for offline use.
- With `DEV_CLEAR_ON_START=true`, every server restart clears the database and those image caches. Video/NFO files in the media mount are kept. Leave it `false` for a durable library.
- The Flutter UI talks Serverpod RPC on port **8080**. Prefer the REST API on **8082** for Kodi addons and non-Dart clients.
- Do not commit `.env` — it is listed in `.gitignore`.
