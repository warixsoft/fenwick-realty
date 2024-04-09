-- Fenwick: listings and viewing inquiries.

create extension if not exists "pgcrypto";

create table public.profiles (
  id uuid primary key references auth.users on delete cascade,
  full_name text not null,
  email text,
  role text not null default 'buyer' check (role in ('buyer', 'agent')),
  created_at timestamptz not null default now()
);

create table public.listings (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  suburb text not null,
  beds integer not null,
  baths integer not null,
  price_cents integer not null,
  status text not null default 'listed' check (status in ('listed', 'under_offer', 'sold')),
  notes text
);

create table public.inquiries (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles (id) on delete cascade,
  listing_id uuid not null references public.listings (id),
  message text not null,
  status text not null default 'open' check (status in ('open', 'closed')),
  created_at timestamptz not null default now()
);

create index inquiries_user_idx on public.inquiries (user_id);
create index inquiries_listing_idx on public.inquiries (listing_id);

alter table public.profiles enable row level security;
alter table public.listings enable row level security;
alter table public.inquiries enable row level security;

create or replace function public.is_agent()
returns boolean language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.profiles where id = auth.uid() and role = 'agent');
$$;

create policy "profiles self or agent" on public.profiles for select using (id = auth.uid() or public.is_agent());
create policy "profiles self update" on public.profiles for update using (id = auth.uid());
create policy "listings readable" on public.listings for select using (true);
create policy "inquiries self or agent" on public.inquiries for select
  using (user_id = auth.uid() or public.is_agent());
create policy "inquiries insert self" on public.inquiries for insert
  with check (user_id = auth.uid());

create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, full_name, email, role)
  values (
    new.id,
    coalesce(new.raw_user_meta_data->>'full_name', split_part(new.email, '@', 1)),
    new.email,
    coalesce(new.raw_user_meta_data->>'role', 'buyer')
  );
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
  for each row execute procedure public.handle_new_user();

create or replace function public.send_inquiry(
  listing uuid,
  body text
) returns uuid language plpgsql security definer set search_path = public as $$
declare
  uid uuid := auth.uid();
  iid uuid;
begin
  if uid is null then raise exception 'Not signed in'; end if;
  if length(trim(body)) < 8 then raise exception 'Write a bit more than that'; end if;
  insert into public.inquiries (user_id, listing_id, message)
  values (uid, listing, trim(body))
  returning id into iid;
  return iid;
end;
$$;

grant execute on function public.send_inquiry(uuid, text) to authenticated;
grant execute on function public.is_agent() to authenticated;
