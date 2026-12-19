-- APEX Motorsport race history
create table if not exists public.race_results (
  id bigint generated always as identity primary key,
  driver_name text not null default 'YOU',
  track_name text not null default 'Neon Coast',
  lap_count integer not null check (lap_count between 1 and 20),
  finish_time numeric(10,2) not null check (finish_time > 0),
  best_lap numeric(10,2),
  created_at timestamptz not null default now()
);
alter table public.race_results enable row level security;
grant select, insert on public.race_results to anon, authenticated;
grant usage, select on sequence public.race_results_id_seq to anon, authenticated;
drop policy if exists "Anyone can read race leaderboard" on public.race_results;
create policy "Anyone can read race leaderboard" on public.race_results for select to anon, authenticated using (true);
drop policy if exists "Anyone can submit a race result" on public.race_results;
create policy "Anyone can submit a race result" on public.race_results for insert to anon, authenticated with check (driver_name = 'YOU' and lap_count between 1 and 20 and finish_time > 0);
