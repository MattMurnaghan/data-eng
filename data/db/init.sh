#!/bin/sh
set -eu

POSTGRES_SERVICE_PASSWORD=$(cat "$DB_PASSWORD_FILE")
export POSTGRES_SERVICE_PASSWORD

psql -X --set=ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<'SQL'
\getenv service_user POSTGRES_SERVICE_USER
\getenv service_password POSTGRES_SERVICE_PASSWORD
\getenv database POSTGRES_DB

BEGIN;

CREATE ROLE :"service_user" LOGIN PASSWORD :'service_password';

CREATE TABLE public.players (
    player_id text PRIMARY KEY,
    display_name text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.events (
    event_id text PRIMARY KEY,
    player_id text REFERENCES public.players (player_id),
    bet_id text NOT NULL,
    event_type text NOT NULL,
    stake_cents bigint CHECK (stake_cents >= 0),
    payout_cents bigint CHECK (payout_cents >= 0),
    currency text NOT NULL,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX events_bet_id_idx ON public.events (bet_id);
CREATE INDEX events_player_occurred_at_idx ON public.events (player_id, occurred_at);

GRANT CONNECT ON DATABASE :"database" TO :"service_user";
GRANT USAGE ON SCHEMA public TO :"service_user";
GRANT SELECT, INSERT ON public.players, public.events TO :"service_user";

COMMIT;
SQL
