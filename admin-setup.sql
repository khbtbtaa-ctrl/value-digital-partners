-- Value Digital Partners admin access
-- Run this in Supabase SQL Editor after creating the admin Auth user.
alter table public.partner_applications
  add column if not exists referral_code text;

alter table public.partner_applications
  drop constraint if exists partner_applications_status_check;
alter table public.partner_applications
  add constraint partner_applications_status_check
  check (status in ('pending','approved','rejected'));

grant select, update on public.partner_applications to authenticated;

drop policy if exists "Admin can view partner applications" on public.partner_applications;
create policy "Admin can view partner applications"
on public.partner_applications
for select to authenticated
using ((auth.jwt() ->> 'email') = 'khbtbtaa@gmail.com');

drop policy if exists "Admin can update partner applications" on public.partner_applications;
create policy "Admin can update partner applications"
on public.partner_applications
for update to authenticated
using ((auth.jwt() ->> 'email') = 'khbtbtaa@gmail.com')
with check ((auth.jwt() ->> 'email') = 'khbtbtaa@gmail.com');
