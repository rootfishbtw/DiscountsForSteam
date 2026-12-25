CREATE EXTENSION IF NOT EXISTS pg_trgm;

CREATE TABLE IF NOT EXISTS games (
    steam_app_id integer NOT NULL,
    name text NOT NULL,
    price numeric(10, 2) NOT NULL,
    discounted_price numeric(10, 2) NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    url text NOT NULL,
    discount_percent smallint NOT NULL,
    steam_rating_percent smallint NOT NULL,
    CONSTRAINT games_pkey PRIMARY KEY (steam_app_id)
);

CREATE INDEX IF NOT EXISTS idx_games_name_trgm
    ON games
    USING gin (name gin_trgm_ops);
