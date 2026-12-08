# Journey: feelings setup

1. Run `docs/sql/journey.sql` in the Supabase SQL editor.
2. Upload the eight files in `docs/sql/feelings/` to the same storage the other icons use
   (e.g. `icons/feelings/proud.svg`, `icons/feelings/proud_filled.svg`, ...).
3. Set the paths (replace the folder with the one you used):

```sql
update public.feeling set
  icon        = 'icons/feelings/' || name || '.svg',
  icon_filled = 'icons/feelings/' || name || '_filled.svg';
```
