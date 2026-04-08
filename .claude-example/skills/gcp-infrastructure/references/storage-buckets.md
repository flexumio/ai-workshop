# Cloud Storage Buckets

## Buckets

| Bucket (staging)                | Bucket (prod)                        | Purpose                                 |
| ------------------------------- | ------------------------------------ | --------------------------------------- |
| `distribute-storage`            | `distribute-production-storage`      | Static file uploads (images, documents) |
| `distribute-transcoder-storage` | `distribute-prod-transcoder-storage` | Video transcoding input/output          |
| `distribute-knowledge-storage`  | `distribute-prod-knowledge-storage`  | AI knowledge base files                 |

## CORS Configuration

```bash
# Set CORS policy
gsutil cors set storage/bucket-cors-staging.json gs://distribute-transcoder-storage

# Verify CORS policy
gsutil cors get gs://distribute-transcoder-storage
```

CORS config files are in `storage/` directory at project root.

## IAM & Service Accounts

Transcoder service account (`transcoder-service-account@<project>.iam.gserviceaccount.com`) has:

- Storage Object Creator
- Storage Object Viewer

Scoped to specific paths: `<bucket>/record` only.

Configure at: GCP Console → IAM & Admin → IAM → Edit Principal → IAM Condition

## HMAC Keys (for external transcoder services)

Created at: GCP Console → Cloud Storage → Settings → Interoperability

Used for Coconut Transcoder Service:

- `GOOGLE_TRANSCODER_ACCESS_KEY`
- `GOOGLE_TRANSCODER_SECRET_ACCESS_KEY`
