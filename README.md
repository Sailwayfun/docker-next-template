# Docker Next.js Template

Opinionated Next.js template with local and Docker workflows.

## Prerequisites

- Node.js 20+ (for local dev)
- Docker Desktop (for containerized dev/prod)

## Quick Start (Local)

```bash
npm install
npm run dev
```

Open `http://localhost:3000`.

## Quick Start (Docker Dev)

```bash
npm run dev:docker
```

This starts the dev server in a container and binds to `http://localhost:3000`.

## Build and Preview (Docker Prod)

```bash
npm run build:docker
npm run preview
```

`build:docker` builds the production image and starts the container. `preview` runs the prod container without rebuilding.

## Project Structure

- `src/` app source
- `public/` static assets
- `docker-compose.dev.yml` local dev container
- `docker-compose.prod.yml` production image + runtime
- `Dockerfile` build and runtime stages

## Typical Customization

1. Update `package.json` name, version, and scripts if needed.
2. Replace `src/` and `public/` with your app.
3. Adjust Docker settings (ports, env vars) in the compose files.

## Useful Commands

```bash
npm run dev        # local dev
npm run dev:docker # docker dev
npm run build      # next build
npm run start      # next start
npm run preview    # docker prod run
```
