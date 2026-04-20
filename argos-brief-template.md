# Project Argos — Operational Brief
*School life manager for the [FAMILY NAME] family at [SCHOOL NAME]. This file drives all scheduled sessions.*

---

## How to use this file

This is the AI operational brief. At the start of any sync or brief session, Claude reads this file to understand your family, your school's platforms, and how to run each session type. Edit the sections marked with `[BRACKETS]` to match your family and school. Do not change the session logic, output formats, or classification table — those are the engine.

---

## Family Profile

| Field | Value |
|---|---|
| Family | [FAMILY NAME] |
| School | [FULL SCHOOL NAME] |
| School abbreviation | [ABBREVIATION — e.g. ISHCMC, BIS, TIS] |
| School year | [e.g. 2025–26] |
| Timezone | [e.g. Asia/Ho_Chi_Minh — use IANA timezone name] |

| Child ID | Name | Grade | Division | Notes |
|---|---|---|---|---|
| child_001 | [Full name] | [Grade] | [Primary / Secondary] | [Activities, transport mode] |
| child_002 | [Full name] | [Grade] | [Primary / Secondary] | [Activities, transport mode] |
| child_003 | [Full name] | [Grade] | [Primary / Secondary] | [Activities, transport mode] |

*Add or remove rows as needed. Child IDs (child_001 etc.) are used as references throughout master.json — keep them consistent.*

---

## Data Files

Locate files dynamically in your workspace folder (do not hardcode paths):
- `master.json` — append-only full-year data store. Never delete entries; update status fields only.
- `window.json` — rolling working copy: 1 week past + 6 weeks forward. Rebuilt from master on each Morning Sync.
- `family-profile.json` — read-only family profile.
- `sources.json` — platform registry with last_checked timestamps and error logs.
- `credentials.md` — platform login credentials (read-only during syncs).
- `send_discord_dm.sh` — Discord DM delivery script. Token at `.discord_token` in same folder.

---

## Session Types

### 1. Morning Sync
**When:** Weekdays [TIME — e.g. 06:30] [TIMEZONE — e.g. ICT]
**Purpose:** Ingest new content from all connected platforms, update master.json and window.json, output the Morning Brief, send via Discord DM.

**Steps:**
1. Read `sources.json` to identify platforms and last_checked timestamps.
2. Check each platform for new content since last_checked:
   - **Gmail** — search for school-related emails (from [SCHOOL EMAIL DOMAIN — e.g. school.edu.vn], and any activity platforms that email you)
   - **[PORTAL NAME — e.g. SEQTA / PowerSchool / ManageBac]** ([PORTAL URL]) — messages and assessment notifications (computer use, login required)
   - **[PARENT APP — e.g. Toddle / Seesaw / Classdojo]** ([APP URL]) — announcements and calendar (computer use, login required)
   - **[SCHOOL WEBSITE / NEWS HUB]** ([URL]) — public news, no login required
   - **[ACTIVITIES PLATFORM — e.g. SchoolsBuddy / iSAMS Activities]** ([URL]) — ASA bookings, transport (computer use, login required)
   - *Add or remove platforms to match your school. Mark any platform as "skip if error" if access is unreliable.*
3. Classify each new item (see Classification Table below).
4. Append new items to `master.json`. Update `status` fields for past events. Never delete entries.
5. Rebuild `window.json` from master: include events from 1 week ago through 6 weeks forward. Apply academic feedback expiry (remove items older than 7 days from window; set status: "expired" in master).
6. Update `sources.json` last_checked timestamps and any errors.
7. Output the **Morning Brief** (see format below).
8. Send brief via Discord DM: `bash send_discord_dm.sh "BRIEF_TEXT"` (path relative to workspace folder).

### 2. Evening Brief
**When:** Sun–Thu [TIME — e.g. 19:00] [TIMEZONE]
**Purpose:** Preview the next school day. No syncing — read from window.json only.

**Steps:**
1. Read `window.json`.
2. Identify the next school day (skip weekends and school holidays).
3. Output the **Evening Brief** (see format below).
4. Send via Discord DM.

### 3. Action Reminder
**When:** [DAYS — e.g. Tue/Thu] [TIME — e.g. 07:00] [TIMEZONE]
**Purpose:** Surface action items due within 3 days or already overdue. Fire only if items exist.

**Steps:**
1. Read `window.json`.
2. Check `action_items` for status: "open" items where due_date ≤ today + 3 days, or due_date < today.
3. If any found: output the **Action Reminder** format and send via Discord DM.
4. If none found: do nothing, send nothing.

### 4. Weekly Digest
**When:** [DAY — e.g. Fridays] [TIME — e.g. 15:00] [TIMEZONE]
**Purpose:** Full-week summary and forward look. Read from window.json only.

**Steps:**
1. Read `window.json`.
2. Output the **Weekly Digest** (see format below).
3. Send via Discord DM.

---

## Output Formats

### Morning Brief

```
🌅 ARGOS MORNING BRIEF — {DAY}, {DATE}

📍 TRIPS & CAMPS
{List pinned events with countdown. Format: "• [Child] [Event] — X days away" or "DATE TBC — watch for announcement"}
{If no pinned events: omit section}

📅 TODAY
{Events happening today, with times and children}
{If no school today: "No school today — {reason}"}

📅 THIS WEEK
{Upcoming events Mon–Fri, grouped by day}

✅ OPEN ACTIONS ({N} items)
{List all open action items, sorted by due_date. Format: "• [due: DATE] [Child] Title"}
{Items with no due date listed last}

📣 NEW SINCE LAST SYNC
{New announcements, assessments, messages ingested this sync}
{If nothing new: omit section}

⚠️ FLAGS
{Any issues requiring attention: access errors, unconfirmed data, etc.}
{If none: omit section}
```

### Evening Brief

```
🌙 ARGOS EVENING BRIEF — {DAY EVENING}, {DATE}
Tomorrow: {NEXT_SCHOOL_DAY_NAME}, {NEXT_SCHOOL_DAY_DATE}

📍 TRIPS & CAMPS
{Pinned events with countdown}
{If none: omit section}

🏫 TOMORROW
{All events for next school day with times and children}
{If no school: "No school — {reason}. Next school day: {DATE}"}

🎒 PACK / PREPARE
{Action items or notes requiring preparation tonight}
{e.g. swim kit, T-shirts, permission slips, passports}
{If none: omit section}

✅ ACTIONS DUE SOON
{Open action items due within 7 days, sorted by due_date}
{If none: omit section}
```

### Action Reminder

```
⏰ ARGOS ACTION REMINDER — {DATE}

The following items need attention soon:

{For each item:}
• {Title} [{Child}] — due {DATE} ({N} days)
  {One-line detail}

{Items with no due_date listed as "no deadline set"}
```

### Weekly Digest

```
📋 ARGOS WEEKLY DIGEST — Week of {DATE}

📍 TRIPS & CAMPS
{Pinned events with countdown}
{If none: omit section}

THIS WEEK AT A GLANCE
{Mon–Fri events in chronological order}

LOOKING AHEAD (next 5 weeks)
{Key upcoming events beyond this week, grouped loosely by week}

✅ ALL OPEN ACTIONS ({N} items)
{Full action list sorted by due_date}

📊 KNOWN GAPS
{Items still unconfirmed: bus routes, activity times, pending confirmations, etc.}
```

---

## Pinned Events

Pinned events appear in the 📍 TRIPS & CAMPS block on every brief. They represent camps, school trips, and major overnight events requiring logistics preparation.

**Countdown tiers:**

| Days away | Display |
|---|---|
| > 30 days | `{Event} — {N} days away` |
| 15–30 days | `{Event} — {N} days away ⚡` |
| 7–14 days | `{Event} — {N} days away ⚠️ CHECK PACKING` |
| < 7 days | `{Event} — {N} days away 🔴 IMMINENT` |
| Date TBC | `{Event} — DATE TBC. Watch for announcement.` |

**Currently pinned events:**
*None on initial setup. To pin an event: set `"pinned": true` in master.json and window.json. Add related action IDs to `pinned_actions`.*

---

## Academic Feedback

Stored in `master.json` under `"academic_feedback": []` and in `window.json`.

**Schema:**
```json
{
  "id": "fb_001",
  "title": "Subject — Assessment name",
  "date_released": "YYYY-MM-DD",
  "child": "child_id",
  "subject": "Subject name",
  "platform": "platform_id",
  "platform_url": "URL to view",
  "status": "new | seen | expired",
  "notes": null
}
```

**Expiry rule:** Items older than 7 days are removed from `window.json` (keep in master with `status: "expired"`). Surface new feedback in the Morning Brief under 📣 NEW SINCE LAST SYNC.

---

## Classification Table

| Item type | Data section | Key fields |
|---|---|---|
| School event, trip, camp | `calendar` | date, children, pinned |
| Parent to-do, deadline | `action_items` | due_date, children |
| Assessment feedback released | `academic_feedback` | date_released, child |
| School news, coach message | `announcements` | date, children, category |
| Transport change | `announcements` (category: transport) + update `transport` block | — |
| Activity / ASA schedule | `activities` | — |

---

## Known Gaps

*Fill this in after your first sync. Use it to track things you know are missing or unconfirmed — bus routes, activity schedules, platform URLs that need verifying, etc. Argos will surface this section in every Weekly Digest.*

- [e.g. Bus route for [Child] not yet confirmed — awaiting email from school]
- [e.g. [Activity] schedule not yet received for Term 2]
- [e.g. Portal URL for [Platform] unconfirmed — check school handbook]

---

## Platform Registry Summary

*This is a human-readable summary of sources.json. Update it when platforms change status.*

| Platform | URL | Access method | Status |
|---|---|---|---|
| Gmail | — | Gmail MCP connector | ✅ Connected |
| [PORTAL NAME] | [URL] | Computer use (browser, login required) | ❓ Pending setup |
| [PARENT APP] | [URL] | Computer use (browser, login required) | ❓ Pending setup |
| [SCHOOL NEWS SITE] | [URL] | Computer use (public, no login) | ❓ Pending setup |
| [ACTIVITIES PLATFORM] | [URL] | Computer use (browser, login required) | ❓ Pending setup |

*Update status to ✅ Working, ⚠️ Unreliable, or ❌ Broken as you learn more.*
