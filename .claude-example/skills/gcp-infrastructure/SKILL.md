---
name: gcp-infrastructure
description: Working with Google Cloud Platform infrastructure — Cloud Run deployments, Secret Manager, Cloud Storage buckets, Cloud SQL. Use when modifying deploy configs, managing GCP resources, or troubleshooting infrastructure.
---

# GCP Infrastructure

## Environments

| Environment | GCP Project          | Domains                                                |
| ----------- | -------------------- | ------------------------------------------------------ |
| Staging     | `distribute-staging` | `distribute-staging.com`, `api.distribute-staging.com` |
| Production  | `distribute-b4a4d`   | `app.distribute.so`, `api.distribute.so`               |

## Service Deployments

| Service         | Platform              | Dockerfile        | Memory (staging/prod) |
| --------------- | --------------------- | ----------------- | --------------------- |
| `backend`       | Cloud Run             | `Dockerfile.nest` | 1Gi / 2Gi             |
| `cron-jobs`     | Cloud Run             | `Dockerfile.nest` | 512Mi / 2Gi           |
| `publishing`    | Cloud Run             | Next.js           | 512Mi / 2Gi           |
| `frontend`      | Firebase Hosting      | —                 | —                     |
| `collaboration` | Cloudflare (PartyKit) | —                 | —                     |

Deploy configs live in each app's `project.json` under `targets.deploy.configurations`.

## Additional Resources

- For Secret Manager workflow and common GCP commands, see [references/secrets-and-commands.md](references/secrets-and-commands.md)
- For Cloud Storage bucket setup and CORS, see [references/storage-buckets.md](references/storage-buckets.md)

## Adding a New Secret

1. Add secret in GCP Console → Secret Manager
2. Add to `secrets.config.json`
3. Add to `project.json` deploy target:
   ```json
   "secrets": ["MY_SECRET=MY_SECRET:1"]
   ```
   Format: `ENV_VAR_NAME=SECRET_NAME:VERSION`
4. Access in code: `configService.get('MY_SECRET')`

## Adding a New Cloud Run Service

1. Create `Dockerfile` (use `Dockerfile.nest` as template for NestJS)
2. Add `deploy` target in `project.json` with staging/production configurations
3. Configure env vars and secrets per environment
4. `nx affected` will pick it up automatically in CI
5. Add any new pipeline variables in Bitbucket repository settings
