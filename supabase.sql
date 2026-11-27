-- Run this in Supabase > SQL Editor > New query > Run.
-- Safe in an existing project: it only touches the portfolio_contacts table.

create table if not exists public.portfolio_contacts (
  id         bigint generated always as identity primary key,
  name       text not null check (char_length(name) between 1 and 100),
  email      text not null check (char_length(email) between 3 and 200),
  phone      text check (char_length(phone) <= 30),
  message    text not null check (char_length(message) between 1 and 2000),
  created_at timestamptz not null default now()
);

alter table public.portfolio_contacts enable row level security;

-- Visitors may only add a row. With no select/update/delete policy they cannot read or change anything.
drop policy if exists "visitors can send a contact request" on public.portfolio_contacts;
create policy "visitors can send a contact request"
  on public.portfolio_contacts
  for insert
  to anon
  with check (true);

revoke all on public.portfolio_contacts from anon;
grant insert (name, email, phone, message) on public.portfolio_contacts to anon;

-- Read the requests in Supabase > Table Editor > portfolio_contacts.
