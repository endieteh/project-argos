# Argos — Dispatch Quick Commands
Send these from your phone via the Claude mobile app (Dispatch).

## Shortcut prefix
Start any message with `argos:` and Argos will read argos-brief.md automatically before responding.
Example: `argos: what does she have on today?`

---

## Daily use
| Command | What it does |
|---|---|
| `argos: sync` | Run a manual morning sync now |
| `argos: today` | What's on today for each child? |
| `argos: this week` | Summary of the week ahead |
| `argos: actions` | Outstanding action items / forms to sign |
| `argos: [child name] today` | That child's day specifically |

## Specific queries
| Command | What it does |
|---|---|
| `argos: when is [event]?` | Find a specific event |
| `argos: [child name] bus` | Transport details |
| `argos: any overdue?` | Overdue action items |
| `argos: digest` | Generate the weekly digest now |
| `argos: what did [child] have this week?` | Retrospective summary |

## Maintenance
| Command | What it does |
|---|---|
| `argos: sync status` | When did the last sync run, any errors? |
| `argos: mark done: [description]` | Mark an action item complete |
| `argos: add note: [text]` | Add a manual note to master.json flags |

---

## First-use setup verification
Send this to confirm everything is working:
```
argos: read family-profile.json and sources.json, then tell me what you know about our family setup and list all the school platforms you'll be checking.
```

---

## How Dispatch works
Dispatch routes messages from the Claude mobile app to your desktop Claude Desktop instance. For it to work:
- Your Mac must be awake
- Claude Desktop must be running
- You must have paired the mobile app (Claude mobile → Settings → Pair with desktop)

If a Dispatch command doesn't respond, check that your Mac is not asleep.
