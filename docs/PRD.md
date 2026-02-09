# ATN PRD

## Assumptions
- MVP focuses on creator onboarding, memberships, gated community feed, basic chat, commerce checkout, and admin moderation workflows.
- Managed live streaming is used for MVP (Mux or Cloudflare Stream), with LiveKit reserved for V1.
- Payments prioritize mobile money + cards with async confirmation via webhooks.
- PWA offline cache is implemented for feed skeleton and last known posts; full offline posting is limited to queued draft posts in MVP.

## MVP (4–8 weeks)
### Features
- **Auth & RBAC**: Fans, creators, creator moderators, admin.
- **Creator onboarding**: Profile, storefront, verification workflow.
- **Memberships**: Tiered plans, subscription creation, entitlements, grace periods.
- **Community feed**: Posts, comments, reactions, mentions, hashtags, media upload.
- **Commerce**: Products (physical/digital), checkout, async payments, order tracking.
- **Chat**: Creator channels and community rooms, presence, rate limiting.
- **Notifications**: Email + push (basic), transactional order/membership updates.
- **Moderation**: Reports, content actions, bans, audit logs.
- **Admin console**: Creator approval, refunds, moderation queue, audit log browsing.

### Acceptance criteria
- Fan can sign up, subscribe, access gated feed, post/comment/react, join chat, and buy merch/digital product with receipt confirmation.
- Creator can configure membership tiers, post media, moderate content, create products, and schedule a live event placeholder.
- Admin can approve creators, issue refunds, manage reports, and review audit logs.
- All gated endpoints check entitlements and block non-members.
- Webhooks are idempotent and payment state transitions are consistent.

### Edge cases
- Membership expires mid-session; user loses access on next entitlement check.
- Payment webhook arrives after order cancellation; system ignores or refunds.
- Media URLs accessed without membership; return 403 and do not expose storage URLs.

## V1 (8–16 weeks)
- Live streaming with interactive chat, polls, reactions, and VOD.
- Translation toggle for chat and feed content.
- Badges, missions, and leaderboards.
- Ticketing and QR check-in.

## V2 (16+ weeks)
- Licensing marketplace.
- Advanced CRM and recommendations.
- Automated payouts and revenue splits.

## MVP Acceptance Tests
- Subscribe → entitlement cache hit → access feed.
- Post + comment + react → visible in feed.
- Checkout with pending payment → webhook success → order fulfilled.
- Admin report action → audit log entry created.
