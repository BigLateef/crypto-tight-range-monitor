-- One row per symbol, overwritten every tick: why the engine is quiet (or what it is waiting for). Status only; safe to re-run.
create table if not exists scan_status (
  symbol text primary key,
  updated_at timestamptz not null default now(),
  blocked boolean not null default false,   -- true = data-quality gate stopped the scan
  detail jsonb not null
);
alter table scan_status enable row level security;
