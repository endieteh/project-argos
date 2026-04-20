# Project Argos

**A school life manager for families whose school hasn't built one.**

Most international and independent schools scatter information across 4–7 platforms: an academic portal, a parent app, an activities system, a transport booking tool, a news hub, and a weekly email newsletter. None of them talk to each other. No single place tells you what your kids have tomorrow, what forms are due, or that the bus is cancelled.

Project Argos is a Claude-powered school life manager that runs on your Mac. It connects to your school's platforms, ingests everything, and delivers structured daily briefs to your phone. You describe your family and school once; it does the rest.

---

## What it does

- **Morning Sync** (weekdays, e.g. 06:30) — checks Gmail, your school portals, parent apps, and activity platforms for anything new; updates a structured data store; sends a morning brief to your phone via Discord
- **Evening Brief** (Sun–Thu, e.g. 19:00) — previews tomorrow's schedule with a packing/preparation checklist
- **Weekly Digest** (Fridays) — full week summary and 5-week forward view
- **Action Reminder** (Tue/Thu) — surfaces forms, deadlines, and overdue items
- **On-demand queries** from your phone: "what does she have today?", "any overdue actions?", "when is the camp?"

---

## Requirements

- **Mac** (M1 or later recommended)
- **Claude Desktop** with **Cowork mode** (research preview)
- **Claude Pro or Max** subscription — scheduled tasks and computer use require this tier
- **School portal login credentials**
- **Discord account** (optional, for push notifications to your phone)

> Cowork is currently a research preview feature of the Claude desktop app. You will need access to it to run Argos.

---

## How it works

Argos is built on three things:

1. **Claude + Cowork** — Claude reads your school platforms via browser automation (computer use) and your Gmail via the Gmail connector. Cowork runs scheduled tasks so syncs happen automatically.
2. **A structured data store** — everything Argos finds is classified and written to `master.json`. A rolling 7-week `window.json` is rebuilt each morning. Your data stays on your Mac only.
3. **Discord delivery** — briefs are pushed to your phone as Discord DMs from a bot you control.

---

## Getting started

**Step 1 — Download this repo**

```bash
git clone https://github.com/endieteh/project-argos.git
```

Or download as a ZIP from the green "Code" button above.

**Step 2 — Create your Argos folder**

Move the downloaded files to a permanent folder on your Mac (e.g. `~/Documents/Project Argos`). This will be your Cowork workspace.

**Step 3 — Complete the four manual pre-steps**

These must be done in the Cowork UI before anything else:

- Paste the project instructions text from `project-instructions.md` into Claude Desktop → Cowork → Project Settings
- Select your Argos folder as the Cowork workspace
- Connect the Gmail connector (authenticate with your school email account)
- Enable computer use

**Step 4 — Run the guided setup wizard**

Open `FIRST-RUN-PROMPT.md`. Copy the prompt block and paste it into Cowork. It will walk you through everything else: asking about your family and school, generating all your config files, setting up scheduled tasks, and optionally walking you through Discord push notifications. At the end it runs a first sync.

That's it. Full detail in `SETUP-GUIDE.md`.

---

## File overview

| File | What it is |
|---|---|
| `FIRST-RUN-PROMPT.md` | **Start here.** The guided setup wizard prompt. |
| `SETUP-GUIDE.md` | Full setup reference (manual steps, Discord bot setup, troubleshooting) |
| `project-instructions.md` | Text to paste into Cowork Project Settings |
| `argos-brief-template.md` | The AI operational brief — session logic, output formats, classification rules |
| `family-profile-template.json` | Your family data template (children, activities, transport) |
| `sources-template.json` | Your school platform registry template |
| `master-template.json` | Empty data store (Argos writes to this during syncs) |
| `window-template.json` | Empty rolling window (auto-rebuilt each morning) |
| `credentials-template.md` | Portal login credentials template (stays on your Mac only) |
| `scheduled-tasks.md` | Scheduled task configuration reference |
| `dispatch-commands.md` | Phone command quick reference |
| `send_discord_dm.sh` | Discord delivery script (edit with your bot token and user ID) |

> After setup, your Argos folder will also contain `argos-brief.md`, `family-profile.json`, `sources.json`, `master.json`, `window.json`, and `credentials.md` — these are personal to your family and are excluded from this repo by `.gitignore`.

---

## What Argos can and can't do

**Can do:**
- Read emails, portal messages, and announcements from school platforms
- Classify and store events, action items, assessments, and announcements
- Surface upcoming deadlines and action items
- Answer questions about your kids' schedules from your phone

**Can't do:**
- Submit forms or make bookings on your behalf (it flags them for you to confirm)
- Solve CAPTCHAs on first portal login (you need to log in manually once)
- Work with platforms using unsupported authentication methods
- Run on Windows or Linux (macOS Keychain and Cowork are Mac-only)

---

## Adapting for your school

Argos is designed to be school-agnostic. The guided setup wizard asks you which platforms your school uses and their URLs. Common platforms it knows how to work with include SEQTA, ManageBac, iSAMS, PowerSchool, Toddle, Seesaw, ClassDojo, SchoolsBuddy, and any public school news website.

If your school uses a platform not in that list, you can add it manually to `sources.json` and describe it in `argos-brief.md`. Argos will attempt to read it via browser automation.

---

## Privacy and data

- All family data (`master.json`, `window.json`, `family-profile.json`) stays on your Mac
- Cowork conversation history is stored locally, not on Anthropic's servers
- `credentials.md` and `.discord_token` are excluded from this repo — never commit them
- Argos does not submit forms, make payments, or take actions on your behalf without your confirmation

---

## Contributing

If you've adapted Argos for a different school system, platform, or country and want to share your configuration — pull requests and issues are welcome. Particularly useful contributions:

- Platform-specific setup notes (login quirks, URL patterns, known issues)
- argos-brief templates adapted for specific school types (IB, UK, Australian curriculum, etc.)
- Fixes to the setup wizard prompt for edge cases

---

*Project Argos — When the school hasn't structured its data, you structure it for them.*
