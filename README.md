# Stena Line — Lane Board

A shared, real-time "traffic-light" board for ferry boarding lanes. Marshals tap a
lane to mark it 🟢 Free / 🟡 Almost full / 🔴 Busy, and every connected device sees
the change instantly — with a notification, a sound, and who changed it.

Built as a single static page (plain HTML/CSS/JS), synced live through Supabase.

## Lanes

| Group | Lanes | For |
|-------|-------|-----|
| Lift / Motorbikes | 1 | Accessible passengers & two-wheelers |
| Buses | 2 | Coaches |
| Premium | 3–6 | Priority guests |
| Normal | 7–13 | Standard vehicles |
| Vans | 14–15 | Light commercial |

## Features

- One-screen mobile layout, big colour-coded tap targets
- Three states (Free / Almost / Busy), tap a lane to cycle
- Live counts + per-lane "who changed it, when"
- **Ferry + live clock bar**: shows the current time and which ship is sailing.
  Estrid sails 10:15-16:30 and 22:15-04:30, Adventurer the rest of the time,
  with a "until HH:MM" countdown and an auto-alert when the ferry switches.
- **Editable lanes**: an Edit mode lets you add a lane to any row, move a lane
  between rows (adding an existing number moves it), or remove one. Lane numbers
  are not fixed, so a lane like motorbikes can live on lane 7. All changes sync.
- Notifications bell with history panel + 5-second toasts (with **Undo**)
- Beep on every change (mutable)
- Rename each device, "set all Free / Busy" for start & end of a sailing
- **Real-time sync across all devices** via Supabase; falls back to local-only
  mode if no keys are configured (useful for offline testing)

## Setup (about 5 minutes)

### 1. Supabase (the realtime backend)
1. Create a free project at <https://supabase.com>.
2. In the dashboard: **SQL Editor → New query**, paste the contents of
   [`supabase-setup.sql`](supabase-setup.sql), and click **Run**.
   - Already set the board up before lanes were editable? Run
     [`supabase-migration-groups.sql`](supabase-migration-groups.sql) instead
     to add the lane-group column and delete permission.
3. Go to **Project Settings → API** and copy the **Project URL** and the
   **anon public** key.
4. Paste both into [`config.js`](config.js).

> The anon key is a public key protected by the row-level policy in the SQL —
> it is safe to commit.

### 2. Deploy (GitHub → Vercel)
1. Push this repo to GitHub.
2. At <https://vercel.com>, **Add New → Project → Import** this repo.
3. Framework preset: **Other**. No build command, no output dir — it's static.
4. Deploy. You get a link like `https://stena-lane-board.vercel.app`.

Open that link on the terminal monitor and on any marshal's phone (each device
needs some internet — LAN or mobile data — to load and sync). Use **Add to Home
Screen** on phones for a full-screen app icon.

## How syncing works

Each lane is a row in the `lanes` table. Tapping a lane upserts that row;
Supabase Realtime pushes the change to every other connected device, which
updates its board, shows a notification, and beeps. A per-device `client_id`
prevents a device from re-notifying itself for its own change.

The sync layer lives in one `Sync` object in `index.html`, so the backend can be
swapped without touching the UI.

## Local testing without a backend

Just open `index.html` (or leave `config.js` with placeholder values). The app
runs in **local mode** — fully usable, and it syncs across browser tabs on the
same device so you can see the real-time behaviour before deploying.
