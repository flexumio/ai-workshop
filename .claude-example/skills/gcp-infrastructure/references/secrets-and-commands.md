# Secret Manager & Common GCP Commands

## Authentication

```bash
gcloud auth login
gcloud config set project distribute-staging    # or distribute-b4a4d for prod
```

## Secret Manager

```bash
# List all secrets
gcloud secrets list

# View a secret value
gcloud secrets versions access latest --secret=MY_SECRET

# Create a new secret
gcloud secrets create MY_SECRET --replication-policy="automatic"
gcloud secrets versions add MY_SECRET --data-file=./secret.txt

# Update a secret
gcloud secrets versions add MY_SECRET --data-file=./new-secret.txt
```

## Cloud Run

```bash
# List services
gcloud run services list --region=us-central1

# View logs
gcloud run services logs read backend --region=us-central1 --limit=50

# Describe a service (see env vars, instances, etc.)
gcloud run services describe backend --region=us-central1

# Manual deploy (normally done via Bitbucket Pipelines)
gcloud run deploy backend --region=us-central1 --image=<image-url>
```

## Local Development Secrets

```bash
pnpm get-secrets:dev     # Pull dev secrets to .env
pnpm get-secrets:stage   # Pull staging secrets
pnpm get-secrets:prod    # Pull production secrets
pnpm fill-envs           # Distribute envs across projects
```

## Key Non-Secret Environment Variables

Set in `project.json` deploy configurations under `envVars`:

- `APP_ENV` — `staging` | `production`
- `APP_ORIGIN` / `APP_HOST` — Domain names
- `FRONTEND_URL` / `BACKEND_URL` — Full URLs
- `FIREBASE_STORAGE_BUCKET` — GCS bucket name
- `BULLMQ_ACTIVE` — Enable/disable queue processing
- `GOOGLE_CLOUD_PROJECT` — GCP project ID

## Database (Cloud SQL)

PostgreSQL 14. Connection via Secret Manager (`POSTGRES_HOST`, `POSTGRES_PORT`, etc.).

Pool sizes: 30 (prod), 15 (dev).
