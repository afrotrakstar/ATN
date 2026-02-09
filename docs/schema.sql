-- Core identity
CREATE TABLE users (
  id UUID PRIMARY KEY,
  email TEXT UNIQUE NOT NULL,
  password_hash TEXT NOT NULL,
  display_name TEXT,
  role TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE creator_profiles (
  id UUID PRIMARY KEY,
  user_id UUID REFERENCES users(id),
  handle TEXT UNIQUE NOT NULL,
  bio TEXT,
  status TEXT NOT NULL DEFAULT 'pending',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE membership_plans (
  id UUID PRIMARY KEY,
  creator_id UUID REFERENCES creator_profiles(id),
  name TEXT NOT NULL,
  price_cents INT NOT NULL,
  currency TEXT NOT NULL,
  benefits JSONB NOT NULL DEFAULT '[]',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE subscriptions (
  id UUID PRIMARY KEY,
  user_id UUID REFERENCES users(id),
  plan_id UUID REFERENCES membership_plans(id),
  status TEXT NOT NULL,
  current_period_end TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE entitlements (
  id UUID PRIMARY KEY,
  user_id UUID REFERENCES users(id),
  creator_id UUID REFERENCES creator_profiles(id),
  status TEXT NOT NULL,
  expires_at TIMESTAMPTZ
);

-- Community
CREATE TABLE posts (
  id UUID PRIMARY KEY,
  creator_id UUID REFERENCES creator_profiles(id),
  author_id UUID REFERENCES users(id),
  body TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE comments (
  id UUID PRIMARY KEY,
  post_id UUID REFERENCES posts(id),
  author_id UUID REFERENCES users(id),
  body TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE reactions (
  id UUID PRIMARY KEY,
  post_id UUID REFERENCES posts(id),
  user_id UUID REFERENCES users(id),
  emoji TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE media_assets (
  id UUID PRIMARY KEY,
  owner_id UUID REFERENCES users(id),
  creator_id UUID REFERENCES creator_profiles(id),
  media_type TEXT NOT NULL,
  storage_key TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Commerce
CREATE TABLE products (
  id UUID PRIMARY KEY,
  creator_id UUID REFERENCES creator_profiles(id),
  name TEXT NOT NULL,
  price_cents INT NOT NULL,
  currency TEXT NOT NULL,
  product_type TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE orders (
  id UUID PRIMARY KEY,
  user_id UUID REFERENCES users(id),
  creator_id UUID REFERENCES creator_profiles(id),
  status TEXT NOT NULL,
  total_cents INT NOT NULL,
  currency TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE payment_intents (
  id UUID PRIMARY KEY,
  order_id UUID REFERENCES orders(id),
  provider TEXT NOT NULL,
  status TEXT NOT NULL,
  amount_cents INT NOT NULL,
  currency TEXT NOT NULL,
  idempotency_key TEXT UNIQUE NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Moderation
CREATE TABLE reports (
  id UUID PRIMARY KEY,
  reporter_id UUID REFERENCES users(id),
  target_type TEXT NOT NULL,
  target_id UUID NOT NULL,
  status TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE audit_logs (
  id UUID PRIMARY KEY,
  actor_id UUID REFERENCES users(id),
  action TEXT NOT NULL,
  target_type TEXT NOT NULL,
  target_id UUID NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
