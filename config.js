// ============================================================
//  Stena Lane Board — Supabase connection settings
// ============================================================
//  1. Create a free project at https://supabase.com
//  2. Open  Project Settings → API
//  3. Copy the "Project URL" and the "anon public" key below
//  4. Run the SQL in  supabase-setup.sql  (SQL Editor → Run)
//
//  The anon key is SAFE to commit — it is a public key protected
//  by the database policy in supabase-setup.sql.
//  Until you fill these in, the app runs in local-only mode.
// ============================================================
window.STENA_CONFIG = {
  SUPABASE_URL: "https://kopaecgxorzawriwwcfz.supabase.co",
  SUPABASE_ANON_KEY: "sb_publishable_iefpeZJIhx6xBqdl-pHbHg_iRuyFwKg"
};
