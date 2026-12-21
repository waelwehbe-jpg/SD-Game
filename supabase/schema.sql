-- Skills Quest: run this once in Supabase -> SQL Editor -> New query -> Run.
-- Players (sign-up info + final score). The public key can only INSERT new rows;
-- it can never read, change or delete them. You read the data in the Supabase dashboard.

create table if not exists public.players (
  id          uuid primary key,
  created_at  timestamptz not null default now(),
  name        text not null check (char_length(name)    between 1 and 100),
  phone       text not null check (char_length(phone)   between 7 and 25),
  grade       text not null check (char_length(grade)   between 1 and 50),
  section     text not null check (char_length(section) between 1 and 50),
  program     text not null check (char_length(program) between 1 and 80),
  lang        text check (lang in ('en','ar')),
  score       int  check (score   between 0 and 5000),
  correct     int  check (correct between 0 and 15),
  finished_at timestamptz
);

alter table public.players enable row level security;

grant insert on public.players to anon, authenticated;

drop policy if exists "anyone can sign up" on public.players;
create policy "anyone can sign up" on public.players
  for insert to anon, authenticated
  with check (score is null and correct is null and finished_at is null);
-- (no select / update / delete policies: the public key cannot read or edit rows)

-- Save a player's final score once (cannot be changed after that).
create or replace function public.submit_score(p_id uuid, p_score int, p_correct int)
returns void
language sql
security definer
set search_path = public
as $$
  update players
     set score = p_score, correct = p_correct, finished_at = now()
   where id = p_id
     and score is null
     and p_score between 0 and 2625      -- 15 questions x max 175 points
     and p_correct between 0 and 15;
$$;

-- Public leaderboard: names, class and scores only (no phone numbers).
create or replace function public.leaderboard(lim int default 20)
returns table (id uuid, name text, grade text, section text, program text, score int)
language sql
stable
security definer
set search_path = public
as $$
  select id, name, grade, section, program, score
    from players
   where score is not null
   order by score desc, finished_at asc
   limit least(greatest(lim, 1), 100);
$$;

revoke all on function public.submit_score(uuid, int, int) from public;
revoke all on function public.leaderboard(int) from public;
grant execute on function public.submit_score(uuid, int, int) to anon, authenticated;
grant execute on function public.leaderboard(int) to anon, authenticated;
