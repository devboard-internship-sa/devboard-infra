# DevBoard — Infrastructure Setup

This repo contains everything needed to run the full DevBoard stack:
Docker Compose configuration, database backups, and a setup script.

The service repos are cloned automatically next to this one:

```
some-folder/
├── devboard-infra/          ← this repo
├── devboard-auth/
├── devboard-files/
├── devboard-email/
├── devboard-integrations/
├── devboard-analytics/
├── devboard-issue-tracker/
├── devboard-docs/
└── devboard-frontend/
```

---

## Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) running
- [Git](https://git-scm.com/) with access to the `devboard-internship-sa` GitHub organisation

---

## Setup

### 1. Clone this repo

```bash
git clone https://github.com/devboard-internship-sa/devboard-infra
cd devboard-infra
```

### 2. Run the script

Open **Git Bash** and run from inside `devboard-infra/`:

```bash
DEVBOARD_ORG=devboard-internship-sa bash setup.sh
```

The script will:
- Clone all 8 service repos as siblings of this folder
- Generate secrets and create `.env` files for each service
- Start all infrastructure containers (Postgres, MongoDB, Redis, MinIO)
- Restore all databases from the backups included in this repo
- Build and start all service containers

### 3. Create the MinIO bucket

```bash
docker exec sma-minio mc alias set local http://localhost:9000 admin password.intern --api S3v4
docker exec sma-minio mc mb --ignore-existing local/file-uploads
```

### 4. Add SMTP credentials

The script cannot fill in email credentials. Edit the generated file:

```
../devboard-email/.env
```

Set `SMTP_USER` and `SMTP_PASSWORD`, then restart:

```bash
docker compose restart email
```

### 5. Verify

Open http://localhost:8000 — the issue tracker should respond.

---

## Service URLs

| Service | URL |
|---|---|
| Frontend | http://localhost:3000 |
| Issue Tracker | http://localhost:8000 |
| Files | http://localhost:8001 |
| Integrations | http://localhost:8002 |
| Auth | http://localhost:8003 |
| Email | http://localhost:8004 |
| Analytics | http://localhost:8005 |
| MinIO console | http://localhost:9001 |

MinIO console login: `admin` / `password.intern`

Postgres: `localhost:5433` — user `postgres`, password `postgres`

MongoDB: `localhost:27017` — user `admin`, password `password.intern`

---

## Common commands

```bash
# Stop everything
docker compose down

# Stop and delete all data (volumes)
docker compose down -v

# Restart one service after editing its code
docker compose restart auth

# View logs for a service
docker compose logs -f issue-tracker

# Rebuild one service after changing its Dockerfile or requirements
docker compose up -d --build auth
```
