# ATN Architecture

## Stack choice
- **Frontend**: Next.js (App Router) + PWA.
- **Backend**: NestJS (Node.js) for modular services and WebSocket integration.
- **Database**: Postgres.
- **Cache/Queue**: Redis (rate limiting, entitlements cache, BullMQ jobs).
- **Search**: Postgres full-text for MVP (upgrade to Typesense later).
- **Storage**: S3-compatible object storage.
- **Streaming**: Managed streaming (Mux/Cloudflare Stream) for MVP; LiveKit for V1.
- **Observability**: Structured logs, metrics, tracing (OpenTelemetry).

## Services
- **web**: Next.js PWA client.
- **api**: NestJS core API.
- **realtime**: WebSocket gateway (NestJS module).
- **worker**: BullMQ workers for webhooks, media processing, notifications.

## Data flow (high-level)
1. Client requests gated feed → API checks entitlement cache → Postgres fallback → response.
2. Checkout creates PaymentIntent → provider redirect/USSD → webhook → payment update → order fulfillment.
3. Media upload uses pre-signed URL → storage event → worker creates variants → updates MediaAsset.
4. Chat messages via WebSocket → stored in Postgres → fan-out to members via Redis pub/sub.

## Diagram (text)
Client (Next.js PWA)
  → API Gateway (NestJS)
    → Postgres (core data)
    → Redis (cache + queue)
    → Storage (media)
    → Streaming provider (live)
  → WebSocket Gateway (chat/reactions)
Worker (BullMQ)
  → Webhooks, emails, exports, media processing
