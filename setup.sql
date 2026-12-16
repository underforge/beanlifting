-- BeanLifting: run once in Supabase > SQL Editor.
-- Creates one table for the app. Each row belongs to one signed-in user,
-- and row level security means people can only read and write their own rows.
-- It does not touch any other table in your project.

create table if not exists public.beanlifting_docs (
  user_id    uuid        not null default auth.uid() references auth.users(id) on delete cascade,
  path       text        not null,
  data       jsonb       not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, path)
);

alter table public.beanlifting_docs enable row level security;

drop policy if exists "beanlifting read own"   on public.beanlifting_docs;
drop policy if exists "beanlifting insert own" on public.beanlifting_docs;
drop policy if exists "beanlifting update own" on public.beanlifting_docs;
drop policy if exists "beanlifting delete own" on public.beanlifting_docs;

create policy "beanlifting read own"   on public.beanlifting_docs for select to authenticated using (auth.uid() = user_id);
create policy "beanlifting insert own" on public.beanlifting_docs for insert to authenticated with check (auth.uid() = user_id);
create policy "beanlifting update own" on public.beanlifting_docs for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "beanlifting delete own" on public.beanlifting_docs for delete to authenticated using (auth.uid() = user_id);

-- Live updates between your phone and iPad.
do $$ begin
  alter publication supabase_realtime add table public.beanlifting_docs;
exception when duplicate_object then null; end $$;
