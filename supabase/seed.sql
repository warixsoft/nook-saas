insert into auth.users (
  instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token
) values
(
  '00000000-0000-0000-0000-000000000000',
  '77777777-7777-4777-8777-777777777777',
  'authenticated', 'authenticated', 'mina@nook.test',
  crypt('nook-mina', gen_salt('bf')),
  '2026-02-16 09:00:00+00',
  '{"provider":"email","providers":["email"]}',
  '{"full_name":"Mina Park"}',
  '2026-02-16 09:00:00+00', '2026-02-16 09:00:00+00', '', ''
),
(
  '00000000-0000-0000-0000-000000000000',
  '88888888-8888-4888-8888-888888888888',
  'authenticated', 'authenticated', 'owner@nook.test',
  crypt('nook-owner', gen_salt('bf')),
  '2026-02-16 09:02:00+00',
  '{"provider":"email","providers":["email"]}',
  '{"full_name":"Owner","role":"owner"}',
  '2026-02-16 09:02:00+00', '2026-02-16 09:02:00+00', '', ''
)
on conflict (id) do nothing;

insert into public.notes (id, user_id, title, body, created_at) values
  ('aaaa1111-1111-4111-8111-111111111111', '88888888-8888-4888-8888-888888888888', 'Monday standup', 'Ship the invoice CSV. Mina owns copy.', '2026-02-17 09:00:00+00'),
  ('bbbb2222-2222-4222-8222-222222222222', '77777777-7777-4777-8777-777777777777', 'Client: Northline', 'They want a status page. Not this week.', '2026-02-18 11:00:00+00');
