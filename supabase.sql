-- À coller dans Supabase > SQL Editor > Run
create table public.relance_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.relance_data enable row level security;
create policy "lecture perso" on public.relance_data for select using (auth.uid() = user_id);
create policy "ajout perso" on public.relance_data for insert with check (auth.uid() = user_id);
create policy "maj perso" on public.relance_data for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "suppression perso" on public.relance_data for delete using (auth.uid() = user_id);
