-- Summit Log PH: lets a signed-in user delete their own account.
-- Run once in Supabase: SQL Editor -> New query -> paste -> Run.
--
-- Deleting the auth user removes the profile, and everything that points to the
-- profile (climbs, posts, comments, likes, follows, messages, group memberships,
-- reports) is removed automatically by "on delete cascade".
-- The app deletes the user's photo files from Storage before calling this.

create or replace function public.delete_my_account()
returns void
language plpgsql
security definer
set search_path = public, auth
as $$
declare
  uid uuid := auth.uid();
begin
  if uid is null then
    raise exception 'Not signed in';
  end if;

  -- mountains the user added stay in the list for everyone else
  update public.mountains set created_by = null where created_by = uid;

  delete from auth.users where id = uid;
end;
$$;

revoke all on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;
