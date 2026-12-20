create table public.posts (
  id     uuid primary key default gen_random_uuid(),
  parent uuid references public.posts (id) on delete cascade,
  name   text not null default '名無し' check (char_length(name) between 1 and 40),
  title  text check (char_length(title) between 1 and 80),
  body   text not null check (char_length(body) between 1 and 2000),
  at     timestamptz not null default now(),
  check ((parent is null) = (title is not null))
);
create index on public.posts (at desc);

-- 誰でも読める・書ける。変更と削除は管理者(Supabaseの画面)だけ。
alter table public.posts enable row level security;
revoke all on public.posts from anon, authenticated;
grant select on public.posts to anon, authenticated;
grant insert (parent, name, title, body) on public.posts to anon, authenticated;
create policy posts_read  on public.posts for select to anon, authenticated using (true);
create policy posts_write on public.posts for insert to anon, authenticated with check (true);
