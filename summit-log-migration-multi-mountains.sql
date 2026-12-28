-- Summit Log PH: tag several mountains in one post (twin hike, trilogy or more).
-- Run once in Supabase > SQL Editor. Safe to run again. Existing posts are not changed.
-- posts.mountain_id keeps the first mountain, so older versions of the app still show it.
-- Until this runs, a post can tag one mountain, as before.
alter table public.posts
  add column if not exists mountain_ids text[];

notify pgrst, 'reload schema';
