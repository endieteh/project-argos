# Project Argos — Credentials

> **Security:** Fill in your login details below. This file is stored locally in your Argos folder only. Never sync it to iCloud, Dropbox, or Google Drive. Never share it.
>
> The `credential_keychain` field in `sources.json` references the keychain IDs below by name. Argos reads this file during computer-use logins.

---

## Gmail
Gmail is accessed via the Gmail MCP connector in Cowork — no password is stored here. Authenticate by connecting the Gmail connector in Cowork settings using your Google account.

---

## [PORTAL NAME — e.g. SEQTA / ManageBac / PowerSchool]
**Keychain ID:** `argos-portal`
**URL:** [portal URL]

- **Username / Email:** `[your login email]`
- **Password:** `[your password]`

---

## [PARENT APP — e.g. Toddle / Seesaw / ClassDojo]
**Keychain ID:** `argos-parentapp`
**URL:** [app URL]

- **Username / Email:** `[your login email]`
- **Password:** `[your password]`

---

## [ACTIVITIES PLATFORM — e.g. SchoolsBuddy]
**Keychain ID:** `argos-activities`
**URL:** [activities URL]

- **Username / Email:** `[your login email]`
- **Password:** `[your password]`

---

## [ANY OTHER PLATFORM]
**Keychain ID:** `argos-[platformname]`
**URL:** [URL]

- **Username / Email:** `[your login email]`
- **Password:** `[your password]`

---

## SSO platforms (Google / Microsoft login)

Some school portals use single sign-on (SSO) and don't have a separate username/password — they redirect to Google or Microsoft to authenticate. If your portal does this:

1. Log into the portal manually in your browser first and stay logged in
2. Argos's computer use will find it already authenticated on subsequent visits
3. If the session expires, you'll need to log in manually again to refresh it
4. Note this in sources.json under the platform's `notes` field so Argos knows what to expect

*Note: Argos does not store or use SSO credentials — it relies on the browser session you've already established.*

---

*Argos reads this file during computer-use syncs to log into each platform. Gmail does not need credentials here — it uses the Gmail connector.*
