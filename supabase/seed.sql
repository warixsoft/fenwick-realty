insert into public.listings (id, title, suburb, beds, baths, price_cents, status, notes) values
  ('aaaa1111-1111-4111-8111-111111111111', '12 Lordship Lane', 'East Dulwich', 3, 2, 87500000, 'listed', 'Garden. Original floors. The kitchen is fine.'),
  ('bbbb2222-2222-4222-8222-222222222222', 'Studio, Camberwell Grove', 'Camberwell', 1, 1, 42500000, 'listed', 'Quiet building. Second floor.'),
  ('cccc3333-3333-4333-8333-333333333333', 'Terrace, Peckham Rye', 'Peckham', 4, 2, 115000000, 'under_offer', 'Offers in. Still taking viewings this week.'),
  ('dddd4444-4444-4444-8444-444444444444', 'Flat above the bakery', 'Herne Hill', 2, 1, 51000000, 'listed', 'Smells like bread in the morning. Not a joke.');

insert into auth.users (
  instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token
) values
(
  '00000000-0000-0000-0000-000000000000',
  '77777777-7777-4777-8777-777777777777',
  'authenticated', 'authenticated', 'mara@fenwick.test',
  crypt('fenwick-mara', gen_salt('bf')),
  '2024-04-15 09:00:00+00',
  '{"provider":"email","providers":["email"]}',
  '{"full_name":"Mara Ellison"}',
  '2024-04-15 09:00:00+00', '2024-04-15 09:00:00+00', '', ''
),
(
  '00000000-0000-0000-0000-000000000000',
  '88888888-8888-4888-8888-888888888888',
  'authenticated', 'authenticated', 'board@fenwick.test',
  crypt('fenwick-board', gen_salt('bf')),
  '2024-04-15 09:02:00+00',
  '{"provider":"email","providers":["email"]}',
  '{"full_name":"Board","role":"agent"}',
  '2024-04-15 09:02:00+00', '2024-04-15 09:02:00+00', '', ''
)
on conflict (id) do nothing;
