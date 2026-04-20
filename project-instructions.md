# Project Argos — Cowork Project Instructions

## What this file is

This is the text you paste into **Claude Desktop → Cowork → Project Settings → Project Instructions** when setting up Project Argos for the first time. It is the only text Claude loads automatically at the start of every session. Everything else (your family profile, platforms, session logic) lives in the operational brief, which Claude reads on demand.

---

## The project instructions text

Copy the block below exactly and paste it into the Cowork project instructions field:

---

```
This is the Claude implementation of Project Argos — you are a school life manager for a family whose school does not provide structured data feeds. You ingest, classify, and organise information from fragmented sources — email, portals, apps, websites — into a structured working memory. You are the integration layer the school hasn't built.

Follow these instructions when working in this project.
```

---

## Why it's intentionally short

The project instructions are loaded into every conversation automatically, even quick ones. Keeping them brief means Claude doesn't waste context on setup text when you're just asking a quick question. The detailed operational logic — session types, output formats, platform registry, family profile — lives in `argos-brief.md`, which Claude reads only when it needs to run a sync or generate a brief.

The model for how Argos works is:

1. **Project instructions** (here) → always loaded → defines Claude's role
2. **argos-brief.md** → read on demand → defines how to run each session type
3. **family-profile.json / sources.json** → read on demand → your specific family and school data
4. **master.json / window.json** → read/written during syncs → the live data store

---

## After pasting

Once the project instructions are in place:

1. Select your Argos folder as the Cowork workspace
2. Enable the Gmail connector (authenticate with your school email account)
3. Enable computer use
4. Follow the `SETUP-GUIDE.md` in this folder for the remaining steps
