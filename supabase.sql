-- Lumen AI: conturi + sincronizare (o singura tabela; acces doar din server cu cheia secreta)
create table if not exists public.lumen_accounts (
  sub text primary key,
  profile jsonb not null default '{}'::jsonb,
  data jsonb,
  tokens jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.lumen_accounts enable row level security;
revoke all on table public.lumen_accounts from public, anon, authenticated;
grant select, insert, update, delete on table public.lumen_accounts to service_role;

comment on table public.lumen_accounts is 'Lumen AI: profil Google, progres/lectii/teme și tokenuri aplicație (doar serverul are acces).';

notify pgrst, 'reload schema';
