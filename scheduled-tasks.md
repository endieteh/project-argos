# Argos Scheduled Tasks — Cowork Configuration Guide

Configure these four tasks in Cowork's scheduled tasks interface (Claude Desktop → Cowork → Scheduled Tasks).

> **Prerequisites before setting up tasks:**
> - Mac must be awake and Claude Desktop running for scheduled tasks to execute
> - System Settings → Battery → Options: enable "Prevent automatic sleeping" or Power Nap
> - VPN must be OFF during Cowork sessions (known conflict with Cowork's sandbox)
> - Gmail connector must be authenticated in Cowork settings before first run
> - If using Discord delivery: `.discord_token` file must exist in your Argos folder and bot must be set up (see SETUP-GUIDE.md)

---

## Task 1: Morning Sync (weekdays)

| Setting | Value |
|---|---|
| Name | Argos Morning Sync |
| Schedule | Weekdays (Mon–Fri), [YOUR TIME — e.g. 06:30] [YOUR TIMEZONE] |
| Folder access | Your Argos folder |
| Connectors | Gmail |
| Computer use | Enabled |
| Notify on complete | Yes |

**Prompt to use:**
```
Read the argos-brief.md file in your workspace folder, then run a Morning Sync as defined in that file.

After completing the sync and generating the Morning Brief, send it via Discord by running this Bash command from your workspace folder (replace BRIEF_TEXT with the full brief):

bash send_discord_dm.sh "BRIEF_TEXT"

Format the message for Discord (use **bold** for section headers, plain text for body). If the script fails or is not found, output the brief to the conversation instead and skip Discord delivery silently.
```

> **Note on file paths:** Do not hardcode paths like `/sessions/abc123/mnt/...` — these are internal session paths that change each time Cowork starts. The prompt above uses relative references; Argos is instructed in argos-brief.md to locate files dynamically in the workspace folder.

---

## Task 2: Evening Brief (Sun–Thu)

| Setting | Value |
|---|---|
| Name | Argos Evening Brief |
| Schedule | Sunday–Thursday, [YOUR TIME — e.g. 19:00] [YOUR TIMEZONE] |
| Folder access | Your Argos folder |
| Connectors | Not needed |
| Computer use | Not needed |
| Notify on complete | Yes |

**Prompt to use:**
```
Read the argos-brief.md file in your workspace folder, then run an Evening Brief as defined in that file.

After generating the Evening Brief, send it via Discord by running this Bash command from your workspace folder (replace BRIEF_TEXT with the full brief):

bash send_discord_dm.sh "BRIEF_TEXT"

Format the message for Discord (use **bold** for section headers, plain text for body). If the script fails or is not found, output the brief to the conversation instead and skip Discord delivery silently.
```

---

## Task 3: Weekly Digest (Friday)

| Setting | Value |
|---|---|
| Name | Argos Weekly Digest |
| Schedule | Every Friday, [YOUR TIME — e.g. 15:00] [YOUR TIMEZONE] |
| Folder access | Your Argos folder |
| Connectors | Not needed |
| Computer use | Not needed |
| Notify on complete | Yes |

**Prompt to use:**
```
Read the argos-brief.md file in your workspace folder, then generate the Weekly Digest from window.json as defined in that file.

After generating the Weekly Digest, send it via Discord by running this Bash command from your workspace folder (replace BRIEF_TEXT with the full digest):

bash send_discord_dm.sh "BRIEF_TEXT"

Format the message for Discord (use **bold** for section headers, plain text for body). If the script fails or is not found, output the digest to the conversation instead and skip Discord delivery silently.
```

---

## Task 4: Action Item Reminder (Tue/Thu)

| Setting | Value |
|---|---|
| Name | Argos Action Reminder |
| Schedule | Tuesday and Thursday, [YOUR TIME — e.g. 07:00] [YOUR TIMEZONE] |
| Folder access | Your Argos folder |
| Connectors | Not needed |
| Computer use | Not needed |
| Notify on complete | Only if items found |

**Prompt to use:**
```
Read the argos-brief.md file in your workspace folder, then check window.json for action items due within 3 days or already overdue.

If any are found, format a short reminder list and send it via Discord by running this Bash command from your workspace folder (replace REMINDER_TEXT with the reminder content):

bash send_discord_dm.sh "REMINDER_TEXT"

Format the message for Discord (use **bold** for item titles). If no items are due or overdue, do nothing. If the script fails or is not found, output the reminder to the conversation instead and skip Discord delivery silently.
```

---

## Timing guide

Times are suggestions — adjust to your family's routine. The key constraint is that Morning Sync should run before school drop-off, and Evening Brief should run after you've put the younger kids to bed and before you go to sleep.

| Task | Suggested time | Why |
|---|---|---|
| Morning Sync | 06:30 | Before breakfast rush — brief is ready when you wake up |
| Evening Brief | 19:00 | After dinner — preview tomorrow before the evening ends |
| Weekly Digest | Friday 15:00 | School day ending — full forward view for the weekend |
| Action Reminder | Tue/Thu 07:00 | Mid-week nudge — things due before the weekend |

---

## After setting up

Test each task manually before relying on the schedule. In Cowork, you can trigger any task immediately using the "Run now" option. Review the output and check that master.json and window.json were updated correctly before enabling the automated schedule.
