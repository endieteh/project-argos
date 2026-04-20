# Project Argos — Setup Guide

School life manager for families whose school doesn't provide structured data feeds. Argos ingests, classifies, and organises information from fragmented sources — email, portals, apps, websites — into a structured working memory. You are the integration layer the school hasn't built.

---

## Recommended approach — guided setup

Rather than editing config files manually, the fastest way to get set up is to let Cowork walk you through it. Once you've completed the four manual pre-steps below, a single prompt (in `FIRST-RUN-PROMPT.md`) kicks off a guided wizard that asks you questions, fills in all the config files, creates your scheduled tasks, optionally sets up Discord, and runs a first sync — all in one session.

**Read `FIRST-RUN-PROMPT.md` first.** This guide documents the full setup in detail for reference, but `FIRST-RUN-PROMPT.md` is your actual starting point.

---

## What you need before starting

- A Mac (M1 or later recommended) — Argos uses macOS Keychain for credential storage
- Claude Desktop app (latest version)
- A Claude **Pro** or **Max** subscription — scheduled tasks and computer use require this tier
- Your school portal login credentials (you'll need these during setup)
- A Discord account (optional, but needed for push notifications to your phone)

> **VPN users:** Cowork has a known conflict with VPN. Turn VPN off before each Argos session.

---

## Folder structure

Create a folder anywhere on your Mac — the name doesn't matter but something like `Project Argos` is clear. Select this folder as your Cowork workspace. All files live flat inside it:

```
Project Argos/
├── SETUP-GUIDE.md               ← This file
├── argos-brief.md               ← AI brief (rename from argos-brief-template.md after editing)
├── family-profile.json          ← Your family (rename from template after editing)
├── sources.json                 ← Platform registry (rename from template after editing)
├── credentials.md               ← Your portal logins (fill in, never share this file)
├── master.json                  ← Full-year data store (Argos writes this — start from template)
├── window.json                  ← Rolling 7-week view (Argos writes this — start from template)
├── dispatch-commands.md         ← Phone command quick reference
├── scheduled-tasks.md           ← Cowork scheduled task configuration reference
├── send_discord_dm.sh           ← Discord delivery script (edit with your IDs before use)
└── .discord_token               ← Your Discord bot token (create this file, never share it)
```

---

## Step-by-step setup (manual — for reference)

> If you're using the guided setup via `FIRST-RUN-PROMPT.md`, skip to Step 7 — the wizard handles Steps 1–6 for you.

### Step 1 — Edit your family profile

Rename `family-profile-template.json` → `family-profile.json` and fill in your family details:
- Family name, school name, timezone
- Each child's name, grade, division, activities with schedules
- Transport details (bus route, stop, departure time)

Child IDs (`child_001`, `child_002` etc.) are used as references throughout master.json. Choose them once and don't change them.

### Step 2 — Edit your platform registry

Rename `sources-template.json` → `sources.json` and update:
- Your school's portal URL (check your school's parent handbook or IT helpdesk)
- Parent communication app URL (Toddle, Seesaw, ClassDojo, ManageBac, etc.)
- School news/blog URL
- Activities platform URL (SchoolsBuddy, iSAMS, etc.)
- School email domain (the `@school.edu.xx` part)

> **Tip:** If you're unsure of a portal URL, log into it manually in a browser first, copy the URL from the address bar.

### Step 3 — Fill in your credentials file

Open `credentials-template.md`, rename it to `credentials.md`, and fill in your login details for each platform. This file stays on your Mac only. Do not share it or put it in cloud storage.

> ⚠️ **Security note:** This file contains plaintext passwords. Keep it in your local Argos folder only. Do not sync to iCloud, Dropbox, or Google Drive.

### Step 4 — Edit your operational brief

Rename `argos-brief-template.md` → `argos-brief.md`. Fill in all the `[BRACKETED]` fields:
- Family name, school name, timezone
- Child IDs and names (must match family-profile.json exactly)
- Platform list in the Morning Sync steps (match what you have in sources.json)
- Preferred sync and brief times
- Platform Registry Summary table at the bottom

Leave all session logic, output formats, and the classification table unchanged.

### Step 5 — Set up Discord notifications (optional but recommended)

Argos sends briefs to your phone via a Discord bot. If you skip this step, Argos will still run syncs and generate briefs — they'll just appear in the Cowork conversation window instead of being pushed to your phone.

If you want push notifications, follow the Discord Bot Setup section below before continuing.

### Step 6 — Initialise your data files

Rename `master-template.json` → `master.json`. Fill in the `meta` block and `children` array with your family details (must match family-profile.json).

Leave `window-template.json` as `window.json` — Argos will populate it on first sync.

### Step 7 — Configure Cowork (required — cannot be automated)

In Claude Desktop → Cowork:
- [ ] Paste the project instructions text from `project-instructions.md` into Project Settings
- [ ] Grant folder access: select your Argos folder
- [ ] Enable Gmail connector → authenticate with your school-monitoring email account
- [ ] Enable computer use
- [ ] Disable VPN if active

> These four steps must be done manually in the Cowork UI — they can't be done from a prompt. Everything after this can be handled by the guided setup wizard in `FIRST-RUN-PROMPT.md`.

### Step 8 — Set up scheduled tasks

Follow `scheduled-tasks.md` to configure four automated tasks in Cowork:
- Morning Sync: weekdays at your chosen time (e.g. 06:30)
- Evening Brief: Sun–Thu at your chosen time (e.g. 19:00)
- Weekly Digest: Fridays at your chosen time (e.g. 15:00)
- Action Reminder: Tue/Thu at your chosen time (e.g. 07:00)

> **Mac sleep setting:** Scheduled tasks only run if your Mac is awake and Claude Desktop is open. Go to System Settings → Battery → Options → "Enable Power Nap" or "Prevent automatic sleeping" to keep your Mac awake overnight.

### Step 9 — Pair Dispatch on your phone

Claude mobile app → Settings → Pair with desktop. This lets you send commands to Argos from your phone. The Mac must be awake and running Claude Desktop for Dispatch to work.

### Step 10 — Run your first manual sync

In Cowork, send:
```
Read argos-brief.md, then run a Morning Sync.
```

Review the Morning Brief carefully. Check that master.json was updated. Fix any platform access issues before trusting the automated schedule.

Send this from your phone to confirm Dispatch is working:
```
argos: read family-profile.json and sources.json, then tell me what you know about our family setup and list all the school platforms you'll be checking.
```

---

## Discord Bot Setup

*Skip this section if you don't want phone push notifications.*

Discord is used to push briefs directly to your phone. You need a Discord account, a Discord server (even a private one-person server works), and a bot with permission to send messages.

### Create a Discord bot

1. Go to [discord.com/developers/applications](https://discord.com/developers/applications) and sign in
2. Click **New Application** → name it "Argos" (or anything you like)
3. Click **Bot** in the left sidebar → **Add Bot** → confirm
4. Under **Token**, click **Reset Token** → copy the token. This is your bot token — treat it like a password.
5. Save the token to a plain text file called `.discord_token` in your Argos folder. The file should contain only the token, nothing else.

> ⚠️ The `.discord_token` file should never be shared or synced to cloud storage.

### Get your Discord user ID

1. In Discord (desktop or web), go to Settings → Advanced → enable **Developer Mode**
2. Right-click your own username anywhere in Discord → **Copy User ID**
3. This is your `RECIPIENT_ID` — paste it into `send_discord_dm.sh` (see below)

### Get your server channel ID (optional — for a shared family channel)

1. Right-click the channel you want Argos to post in → **Copy Channel ID**
2. This is your `SERVER_CHANNEL_ID` — paste it into `send_discord_dm.sh`
3. If you only want DMs (no channel), set `SERVER_CHANNEL_ID=""` in the script

### Invite the bot to your server

1. In the Developer Portal → your app → **OAuth2** → **URL Generator**
2. Scopes: check `bot`
3. Bot permissions: check `Send Messages`, `Read Messages/View Channels`
4. Copy the generated URL → open it in your browser → invite the bot to your server

### Edit send_discord_dm.sh

Open `send_discord_dm.sh` and update the two ID lines near the top:
```bash
RECIPIENT_ID="YOUR_DISCORD_USER_ID_HERE"
SERVER_CHANNEL_ID="YOUR_CHANNEL_ID_HERE"   # or "" to disable channel posting
```

Test it by running in Terminal:
```bash
bash /path/to/your/argos-folder/send_discord_dm.sh "Test message from Argos"
```

You should receive a DM in Discord within a few seconds.

---

## Troubleshooting

| Problem | Fix |
|---|---|
| Scheduled sync not running | Check Mac is awake; Claude Desktop must be open and not in sleep mode |
| Portal login failing | Log in manually in the browser first to clear any CAPTCHA; re-check credentials.md |
| CAPTCHA blocking portal access | Log in manually to clear it; Argos will retry on next sync |
| Cowork VM error | Disable VPN; restart Claude Desktop |
| Discord DM not arriving | Check `.discord_token` file exists and contains only the token; check bot is in your server |
| master.json growing very large | Archive prior school year data; initialise a new master.json for the new year |
| "File not found" errors in sync | Make sure all files are in the root of your Argos folder (not in subfolders) |

---

## Data & privacy notes

- All family data stays in your Argos folder on your local Mac
- Cowork conversation history is stored locally, not on Anthropic's servers
- Never store plaintext passwords anywhere except `credentials.md` — and keep that local only
- Argos does not auto-submit forms or make bookings — it surfaces action items for your manual confirmation
- The `.discord_token` file must never be shared; it gives anyone who has it the ability to send messages as your bot

---

## Known gaps in this setup kit

The following require manual steps that couldn't be fully automated or documented generically:

- **Portal URLs vary by school** — your school's IT team or parent handbook is the source of truth
- **SchoolsBuddy URL pattern** — if your school uses SchoolsBuddy, the URL is typically `[schoolname].schoolsbuddy.net`, not `app.schoolsbuddy.com` (which redirects)
- **Some portals use SSO** (single sign-on via Google or Microsoft) rather than username/password — if yours does, computer-use login may require different handling; test manually first
- **CAPTCHA on first login** — some portals require a manual first login to set a trusted device cookie; Argos cannot solve CAPTCHAs

---

*Project Argos — When the school hasn't structured its data, you structure it for them.*
