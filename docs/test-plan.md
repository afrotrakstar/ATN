# Test Plan

## Unit tests
- Entitlement checks (active, expired, grace period).
- Moderation actions create audit logs.
- Payment webhook signature verification.

## Integration tests
- Webhook idempotency for payment intents.
- Media access control for non-members.

## E2E tests
- Subscribe → access community → post → buy merch → receive receipt.
