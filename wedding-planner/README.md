# Wedding planner

One page (`index.html`) that saves to Supabase, so Ryan and Morgan share one copy and see each other's changes live. No logins: anyone with the web address can view and edit.

## Set up (about 10 minutes)

1. **Supabase.** Use your existing project (the budget app's is fine: this only adds a `planner` table) or create a new one.
   - SQL Editor → paste `schema.sql` → Run.
   - Project Settings → API: copy the **Project URL** and **anon public** key into `config.js`.
2. **GitHub.** Create a new private repo (e.g. `WEDDING`) and upload `index.html`, `config.js`, `schema.sql` and this README.
3. **Vercel.** Add New → Project → import the repo → Deploy. No build settings needed.
4. Open the site and send Morgan the link. Both of you can edit straight away.

## Notes
- If you both edit the same field at the same moment, the last save wins.
- Keep the link between you two: whoever has it can edit.
