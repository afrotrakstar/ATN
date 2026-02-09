# Runbook

## Environment variables
- DATABASE_URL
- REDIS_URL
- JWT_SECRET
- STORAGE_BUCKET
- PAYMENT_PROVIDER_KEY
- WEBHOOK_SECRET

## Deploy
1. Apply migrations.
2. Start Redis + Postgres.
3. Build and deploy API + web.

## Rollback
- Re-deploy previous container image and revert migrations if needed.

## Monitoring
- Track error rate, payment failures, queue depth, and websocket disconnects.
