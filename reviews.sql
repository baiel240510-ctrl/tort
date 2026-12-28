create table public.reviews (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  approved boolean not null default true,
  name text not null check (char_length(name) between 1 and 40),
  stars int not null check (stars between 1 and 5),
  text text not null check (char_length(text) between 1 and 500),
  photo text check (photo is null or (char_length(photo) <= 400000 and photo like 'data:image/jpeg;base64,%'))
);

alter table public.reviews enable row level security;
create policy "read reviews" on public.reviews for select to anon using (approved);
create policy "add reviews" on public.reviews for insert to anon with check (true);

revoke all on table public.reviews from anon, authenticated;
grant select on table public.reviews to anon;
grant insert (name, stars, text, photo) on table public.reviews to anon;
