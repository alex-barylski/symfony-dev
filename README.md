# symfony-dev — Symfony development container

A lightweight Docker image for Symfony development. This container bundles PHP (CLI), Composer and the Symfony CLI with an entrypoint that will auto‑bootstrap a minimal Symfony skeleton if `/app` is empty.

Short Docker Hub repo overview

A compact development image named `symfony-dev` that lets you start or work on a Symfony project in one command. Pull the image from Docker Hub (e.g. `abarylski/symfony-dev:latest`) and run it with a bind mount to your project directory. The container is intended for development only.

---

## Features

- PHP CLI (development-focused)
- Composer preinstalled
- Symfony CLI included
- Auto‑boots a minimal Symfony skeleton when `/app` has no `composer.json`
- Multi‑arch friendly (amd64 and arm64 via Docker Buildx)

---

## Quick overview (useful commands)

- Pull image:

```bash
docker pull abarylski/symfony-dev:latest
```

- Run and allow external access on a custom port (example: 8000):

```bash
docker run --rm -it \
  -p 8000:8000 \
  -v $(pwd):/app \
  abarylski/symfony-dev \
  symfony serve --no-tls --port=8000 --allow-all-ip
```

---

## Build & Push (multi‑arch) — example workflow

1. (Optional) Create and use a buildx builder:

```bash
# only required once
docker buildx create --use --name mybuilder
docker buildx inspect --bootstrap
```

2. Build and push for linux/amd64 and linux/arm64 in one step:

```bash
docker buildx build \
  --platform linux/amd64,linux/arm64 \
  -t abarylski/symfony-dev:latest \
  --push .
```

3. Verify the manifest list (after push):

```bash
docker buildx imagetools inspect abarylski/symfony-dev:latest
```

---

## Login to Docker Hub

Log in before pushing. If you use 2FA, create an access token on Docker Hub and use it as your password.

```bash
docker login -u abarylski
# enter password or access token when prompted
```

---

## Example: tag & push an existing local image

If you already built an image locally and want to tag & push it to Docker Hub:

```bash
# tag the local image
docker tag symfony-dev abarylski/symfony-dev:latest

# log in
docker login -u abarylski

# push
docker push abarylski/symfony-dev:latest
```

---

## Running: common scenarios

- Auto‑bootstrap in empty directory

```bash
mkdir myapp && cd myapp
docker run --rm -it -p 8000:8000 -v $(pwd):/app abarylski/symfony-dev
```

This will create a minimal Symfony skeleton in `./myapp` if no `composer.json` exists and start the Symfony dev server.

- Using an existing Symfony project

```bash
cd existing-project
docker run --rm -it -p 8000:8000 -v $(pwd):/app abarylski/symfony-dev
```

If `composer.json` is present, the entrypoint will not overwrite your project and will simply start the supplied command.

---

## Notes & recommendations

- The Symfony CLI `symfony serve` is intended for development only. For production, run PHP-FPM + Nginx/Caddy or a proper production stack.
- For production, use Dunglas Symfony Docker or Nginx/Caddy/FrankenPHP.

- Use a Docker Hub access token if your account requires two‑factor authentication.

---

## Troubleshooting

- If ports are already in use, change the left side of `-p HOSTPORT:CONTAINERPORT` to a free host port (for example `-p 8001:8001`).
- On macOS M1/M2 (arm64), pull the appropriate platform image or use the multi‑arch manifest built with `buildx` so Docker selects the correct architecture automatically.
