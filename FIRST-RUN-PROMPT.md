# Project Argos — First Run Prompt

## Before you use this prompt

Complete these three manual steps first — they can't be done from inside Cowork:

**Step 1 — Paste the project instructions**
Open `project-instructions.md` from this folder. Copy the text block inside it. In Claude Desktop → Cowork → Project Settings → paste it into the Project Instructions field.

**Step 2 — Connect Gmail**
In Claude Desktop → Cowork → Connectors → connect Gmail. Authenticate with the email account you use for school communications.

**Step 3 — Enable computer use**
In Claude Desktop → Cowork → Settings → enable Computer Use.

**Step 4 — Select this folder**
In Claude Desktop → Cowork → grant folder access and select your Argos folder (the one containing this file).

---

## Once those four steps are done, paste this prompt into Cowork

---

```
Read the following files from your workspace folder: SETUP-GUIDE.md, argos-brief-template.md, family-profile-template.json, sources-template.json, master-template.json, and credentials-template.md.

Then guide me through setting up Project Argos step by step. Work through these phases in order, asking me one question at a time, and waiting for my answer before continuing:

PHASE 1 — FAMILY
Ask me about my family:
- Family surname
- Number of children and for each: full name, preferred name, grade, Primary or Secondary division
- Each child's regular activities and their known schedules (swim squad, football, orchestra, etc.)
- Each child's transport to school (bus, walk, pickup — and if bus: route name, stop, departure time if known)

PHASE 2 — SCHOOL AND PLATFORMS
Ask me about my school:
- School full name and abbreviation
- Timezone (city name is fine — you can infer the IANA timezone)
- School email domain (the @... part of school emails)
- Which parent-facing platforms the school uses (e.g. SEQTA, ManageBac, iSAMS, PowerSchool, Toddle, Seesaw, ClassDojo, SchoolsBuddy) and the URL for each
- Which of these require a login vs. are public
- Whether any use Google or Microsoft SSO instead of a regular username/password

PHASE 3 — PREFERENCES
Ask me:
- What time I want the Morning Sync to run (weekdays)
- What time I want the Evening Brief to run (Sun–Thu)
- Whether I want a Weekly Digest (and what time on Fridays)
- Whether I want an Action Reminder on Tue/Thu (and what time)
- Whether I want Discord push notifications (if yes, I'll need to set up a Discord bot — you'll walk me through it)

PHASE 4 — GENERATE FILES
Based on my answers, generate and save these files to the workspace folder:
- family-profile.json (from family-profile-template.json)
- sources.json (from sources-template.json — with platform URLs I provided; leave last_checked as null)
- argos-brief.md (from argos-brief-template.md — with all [BRACKETED] fields filled in)
- master.json (from master-template.json — with my family's meta and children populated)
- window.json (from window-template.json — leave data arrays empty, Argos will fill them on first sync)
- credentials.md (from credentials-template.md — with platform names and keychain IDs filled in, password fields left blank for me to fill in)

Show me each file before saving so I can confirm it looks right.

PHASE 5 — SCHEDULED TASKS
Create the four scheduled tasks in Cowork using the task definitions from scheduled-tasks.md, substituting the times I gave you in Phase 3. Confirm each task was created successfully.

PHASE 6 — DISCORD (skip if I said no in Phase 3)
Walk me through Discord bot setup step by step:
1. Creating the bot on the Discord developer portal
2. Getting my user ID
3. Getting a channel ID (if I want a shared family channel)
4. Editing send_discord_dm.sh with my IDs
5. Creating the .discord_token file
6. Testing the script

PHASE 7 — FIRST SYNC
Run a Morning Sync. Tell me what you find and flag any platform access issues. After the sync, confirm master.json and window.json were updated.

At the end, give me a short summary of: what's working, what still needs attention, and any known gaps.
```

---

## What happens at each phase

| Phase | What Cowork does | What you do |
|---|---|---|
| 1–3 | Asks you questions | Answer in the chat |
| 4 | Generates and saves all config files | Review and confirm each one |
| 5 | Creates scheduled tasks automatically | Nothing — it does this for you |
| 6 | Walks you through Discord setup | Follow the steps on Discord's website |
| 7 | Runs a real sync against your school platforms | Watch and flag any login issues |

---

## If something goes wrong

**Portal login fails:** Log in to that portal manually in your browser first (to clear any first-login CAPTCHA), then tell Cowork to retry.

**Gmail not finding school emails:** Check the Gmail connector is authenticated, and that you gave Cowork the right school email domain.

**Scheduled task creation fails:** Check you're on a Claude Pro or Max plan — scheduled tasks require this tier.

**Discord test fails:** The most common cause is the bot not being invited to your server yet. Follow the invite step in SETUP-GUIDE.md → Discord Bot Setup.
