# mobile-app-monorepo

Monorepo for a Swift (iOS) app and a Node + TypeScript backend, kept in sync
through a shared OpenAPI contract.

> Rename this repo once the product name is decided — it's only the top-level
> folder and a couple of references below.

## Layout

```
.
├── app/              # Swift iOS app (open app/ in Xcode)
├── backend/          # Node + TypeScript API (Fastify)
├── shared/
│   └── openapi.yaml  # API contract — the single source of truth
└── scripts/
    ├── dev.sh        # run the backend with live reload
    └── gen-client.sh # generate a typed Swift client from openapi.yaml
```

## How the halves stay in sync

`shared/openapi.yaml` is the agreed contract. The backend implements it; the
iOS app generates a typed Swift client from it. When the API changes, edit the
spec once and regenerate both sides.

## Getting started

### Backend

```sh
cd backend
npm install
npm run dev          # or ../scripts/dev.sh from the repo root
```

The API starts on http://localhost:3000 (health check at `/health`).

### iOS app

Create the Xcode project inside `app/` (App → iOS). Then add the Swift OpenAPI
generator and point it at `../shared/openapi.yaml`, or run:

```sh
./scripts/gen-client.sh
```

See `scripts/gen-client.sh` for the two supported generators.
