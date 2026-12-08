-- Your Journey (goal updates + feelings). Run once in the Supabase SQL editor.
-- `feeling` is server content (never hard-coded in the app): upload the four SVG files
-- (see docs/sql/journey_feelings.md) and keep their paths in `icon` / `icon_filled`.

create table if not exists public.feeling (
  id          bigint generated always as identity primary key,
  name        text not null unique,   -- stable key: proud, hopeful, determined, stuck
  title       text not null,          -- the word under the icon
  meaning     text,                   -- what it tells the next morning's message
  icon        text,                   -- path of the single-colour outline SVG
  icon_filled text,                   -- path of the single-colour filled SVG
  color       text,                   -- '#RRGGBB'
  sort_order  int  not null default 0
);

alter table public.feeling enable row level security;
drop policy if exists "feeling readable" on public.feeling;
create policy "feeling readable" on public.feeling for select using (true);

insert into public.feeling (name, title, meaning, color, sort_order) values
  ('proud',      'Proud',      'Achievement',   '#FFB547', 1),
  ('hopeful',    'Hopeful',    'Possibility',   '#9BD27A', 2),
  ('determined', 'Determined', 'Commitment',    '#FF8A3D', 3),
  ('stuck',      'Stuck',      'Difficulty',    '#8FA3BC', 4)
on conflict (name) do nothing;

-- A goal's updates live inside the goal: one JSON array on the `reason` row, newest
-- first. Each entry: {"id": "u_...", "text": "...", "feeling_id": 1 | null, "at": "<ISO UTC>"}.
-- Deleting the goal deletes them with it; the row's existing RLS already covers it.
alter table public.reason
  add column if not exists updates jsonb not null default '[]'::jsonb;
