-- Tones as in the reference app: Gentle, Upbeat, Tough, Playful (in that order, by id).
-- Calm becomes Gentle and Encouraging becomes Upbeat; their rows swap ids (1 <-> 2) so
-- the list reads Gentle, Upbeat. Every reference swaps with them, so each saved goal
-- keeps the tone it had. Focused (3) goes: its goals and onboarding answers move to
-- Upbeat, and its unused quotes_of_sound rows are deleted. Challenge is renamed Tough.
-- Also sets the feeling icon paths; the files are `tones/` and `feelings/` here, in the
-- `icons` bucket.
begin;

-- Applied on 2026-12-08. The id swap below would undo itself if run again, so stop.
do $g$ begin
  if not exists (select 1 from public.sound_type where id = 3 and title = 'Focused') then
    raise exception 'reference_tones.sql has already been applied';
  end if;
end $g$;

-- The tone a new goal starts on (the reference starts on Upbeat).
alter table public.sound_type add column if not exists is_default boolean not null default false;

update public.reason set sound_type_id = case sound_type_id when 1 then 2 when 2 then 1 when 3 then 2 end
 where sound_type_id in (1, 2, 3);
update public.onboarding set sound_type_id = case sound_type_id when 1 then 2 when 2 then 1 when 3 then 2 end
 where sound_type_id in (1, 2, 3);
delete from public.quotes_of_sound where sound_id = 3;
update public.quotes_of_sound set sound_id = case sound_id when 1 then 2 when 2 then 1 end
 where sound_id in (1, 2);

update public.sound_type set title = 'Gentle', description = 'Calm, peaceful and reassuring.',
  icon = 'icons/tones/gentle.svg', color = '#A9B7C9', sound_track_id = 3,
  sample = $s$Take a slow breath. There’s no rush. One small, steady step is enough for today.$s$,
  updated_at = now()
 where id = 1;
update public.sound_type set title = 'Upbeat', description = 'Positive, warm and uplifting.',
  icon = 'icons/tones/upbeat.svg', color = '#F2B27A', sound_track_id = 2,
  sample = $s$You’ve already come further than you think. Keep going, one honest step at a time. You’ve got this.$s$,
  updated_at = now()
 where id = 2;
delete from public.sound_type where id = 3;
update public.sound_type set title = 'Tough', icon = 'icons/tones/tough.svg', updated_at = now() where id = 4;
update public.sound_type set icon = 'icons/tones/playful.svg', updated_at = now() where id = 5;

update public.sound_type set is_default = (id = 2);

update public.feeling set
  icon        = 'icons/feelings/' || name || '.svg',
  icon_filled = 'icons/feelings/' || name || '_filled.svg';

commit;
