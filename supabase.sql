-- À coller dans Supabase > SQL Editor, puis « Run » (une seule fois)
create table public.chansons (
  video_id text primary key check (video_id ~ '^[A-Za-z0-9_-]{11}$'),
  titre text not null check (char_length(titre) <= 200),
  artiste text not null default '' check (char_length(artiste) <= 200),
  txt text not null check (char_length(txt) <= 200000),
  decalage real not null default 0
);
create table public.parties (
  id bigint generated always as identity primary key,
  cree timestamptz not null default now(),
  video_id text not null check (char_length(video_id) <= 40),
  titre text not null check (char_length(titre) <= 200),
  pseudo text not null check (char_length(pseudo) between 1 and 20),
  score int check (score between 0 and 1000000),
  precision real,
  rang text,
  combo int,
  serie real
);
create view public.populaires with (security_invoker = true) as
  select video_id, max(titre) as titre, count(*)::int as nombre
  from public.parties group by video_id;

-- Pas de comptes : toute personne ayant le site peut lire et ajouter
alter table public.chansons enable row level security;
alter table public.parties enable row level security;
create policy lire on public.chansons for select to anon using (true);
create policy ajouter on public.chansons for insert to anon with check (true);
create policy modifier on public.chansons for update to anon using (true) with check (true);
create policy lire on public.parties for select to anon using (true);
create policy ajouter on public.parties for insert to anon with check (true);
grant select, insert, update on public.chansons to anon;
grant select, insert on public.parties to anon;
grant select on public.populaires to anon;
