-- Summit Log PH: post reactions (Love, Summit, Strong, Respect).
-- Run once in Supabase > SQL Editor. Safe to run again. Existing likes become "heart" (Love).
-- Until this runs, the feed shows the plain like button.
alter table public.post_likes
  add column if not exists reaction text not null default 'heart';

alter table public.post_likes drop constraint if exists post_likes_reaction_check;
alter table public.post_likes
  add constraint post_likes_reaction_check check (reaction in ('heart', 'summit', 'fire', 'respect'));

notify pgrst, 'reload schema';
