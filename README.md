<div align="center">

# Travel Guide Skill for Claude

**Your personal travel guide, as a [Claude](https://claude.ai) skill.**<br>
Direct low-cost flights, dates that fit your life, hotel price ranges and activities, in one clear sheet per destination.

[![License: MIT](https://img.shields.io/badge/license-MIT-ff7900?style=flat-square&labelColor=0b0b0c)](LICENSE)
[![Validate](https://img.shields.io/github/actions/workflow/status/joanRds/travel-guide-skill/validate.yml?branch=main&style=flat-square&label=validate&labelColor=0b0b0c)](https://github.com/joanRds/travel-guide-skill/actions/workflows/validate.yml)
![Claude skill](https://img.shields.io/badge/Claude-skill-ff7900?style=flat-square&labelColor=0b0b0c)

**English** · [Français](README.fr.md)

</div>

---

You tell it how you like to travel. It learns your tastes once, then finds **direct low-cost flights, dates that fit your life, hotel price ranges and activities**, and writes one sheet per destination.

You do not need to be technical. If you can upload a file to Claude and click "connect" on a few connectors, you can use it.

## Contents

- [What it does](#what-it-does)
- [Example conversation](#example-conversation-invented)
- [Install](#install)
- [Connect the connectors](#connect-the-connectors)
- [Tell it your tastes](#tell-it-your-tastes)
- [Honest limits](#honest-limits)
- [Repository layout](#repository-layout)
- [Contributing](#contributing) · [License](#license)

## What it does

- **Learns your tastes once**, with a short questionnaire or, optionally, from your own Polarsteps export.
- **Suggests about three destinations at a time** that match your tastes, and avoids places you already know.
- **Checks that direct flights really exist** on the days you can travel (when a flights connector is connected).
- **Respects your rhythm:** trip length, allowed departure and return weekdays, days off, public holidays.
- **Writes one sheet per destination** in an "à la carte" format: areas to explore, durations, costs, your personal rituals (only those you state), meals, transport, activities and a total budget. No minute-by-minute schedule.
- **Gives accommodation only as a price range**, never a specific hotel unless you ask.
- **Separates what is confirmed from what is an estimate**, every time.

What you gain: hours of comparing flights, calendars and blog posts done in a conversation, suggestions that fit *you* rather than generic "top 10" lists, and honest answers ("possible" first, then why the rest does not work).

## Example conversation (invented)

> **You:** Plan a long weekend for two in March. We like old towns and small cities, and we have already been to Lorenzburg.
>
> **Claude:** Here are three options that work from your preferred airports.
> 1. **Brevka**: direct Friday morning flight, back Monday, about 95 EUR round trip per person.
> 2. **Santo Miro**: Saturday evening out, Tuesday evening back, about 110 EUR.
> 3. **Oulden**: Thursday out, Sunday back, about 120 EUR (a bit above your budget, but very pretty).
>
> What does not work: Sunday return from Brevka lands too late, and there is no direct flight to Santo Miro on Thursdays.
>
> **You:** Brevka sounds good. Make the sheet.
>
> **Claude:** Done. The sheet groups things by area (old town, riverside, hills), with durations, costs, your personal rituals, activities, an accommodation price range for two, and a total budget with confirmed and estimated parts clearly marked.

A full fictional sheet is in [`examples/destination-sheet-example.md`](examples/destination-sheet-example.md).

## Install

The skill lives in [`skills/travel-guide/`](skills/travel-guide/SKILL.md).

### In Claude (web and desktop)

1. **Get the ZIP.** Either build it with `./scripts/package.sh` (it creates `dist/travel-guide.zip`), or zip the `skills/travel-guide` folder yourself. The ZIP must contain the folder `travel-guide` with `SKILL.md` inside:
   ```bash
   cd skills && zip -r travel-guide.zip travel-guide
   ```
2. **Upload it in Claude.** According to the [official skills help page](https://support.claude.com/en/articles/12512180-use-skills-in-claude): click **Plugins** in the sidebar (or go to claude.ai/plugins), click **Add**, then **Upload plugin**, and choose your ZIP. If your sidebar still shows **Customize**, go to **Customize → Skills**, click **+**, then **+ Create skill**, then **Upload a skill**.
3. **Enable code execution and file creation** in Settings → Capabilities. Skills need it. On Team and Enterprise plans an administrator may need to enable skills.

Menu names change from time to time. If something looks different, check the [official help page](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

### In Claude Code

Copy the skill folder, restart Claude Code, then run `/skills` to check it is listed:

```bash
cp -R skills/travel-guide ~/.claude/skills/
```

Then just chat: *"Use the travel guide skill to plan a weekend away."*

## Connect the connectors

The skill works best with these connectors. Add them in Claude under **Settings → Connectors** (or via the connectors directory) and sign in where asked.

| Need | Connector example |
|---|---|
| Flights: real schedules, prices, price calendar, alerts | SlickTrip (or any flights connector you prefer) |
| Accommodation price ranges | Booking.com |
| Tours and activities | GetYourGuide |

Without a connector, the skill tells you what it cannot verify and marks those items as estimates. Availability of connectors depends on your plan and region.

## Tell it your tastes

Two options, use either one.

### Option 1: the questionnaire (simplest)

Start a chat and say you want to use the travel guide. Claude asks everything in **one message**:

- Your home area and usable airports, in order of preference
- Favorite airlines
- Usual trip length, earliest departure day, latest return day, days off
- Public holidays that apply to you (and your partner's, if different)
- Budget for flights and accommodation, and who travels
- Tastes (heritage, old towns, nature, food, beaches...) and places already visited
- Personal rituals to include (optional, only what you actually do)
- Hard rules (for example no hostels)

Answer in your own words. Claude saves the profile so it does not ask again. See [`examples/profile-example.md`](examples/profile-example.md) for what a profile looks like.

### Option 2 (optional): your Polarsteps export

If you used [Polarsteps](https://www.polarsteps.com) to log past trips, Claude can read your export to deduce your tastes (where you went, trip lengths, seasons, kinds of places) and propose a profile for you to confirm.

**How to get your export** (from the [Polarsteps help center](https://support.polarsteps.com/hc/en-us/articles/24266264821138-How-can-I-export-a-copy-of-my-data)):

- **In the app:** Settings → Account → **Download my data**, then wait for an email with a download link.
- **On the website (computer only):** log in at polarsteps.com, click your name, then **Account settings**, find **Download my data** in the privacy section, click **Start My Archive**, enter your password, and wait for the email.

The archive contains a `user_data` folder with a `trip` folder (one folder per trip) and a `user` folder, mostly JSON files plus your photos.

**Then:** remove the photos and videos (the skill only needs the JSON files), zip what is left, and attach it to your chat with Claude.

> [!WARNING]
> **Privacy.** Your export contains personal data: your name, email, home place, exact locations, dates and your travel stories. **Never publish it, and never commit it to GitHub.** The [`.gitignore`](.gitignore) of this repository blocks ZIP files and the usual export folders, but stay careful. Share it only with your own Claude conversation, and remove photos first.

## Honest limits

- **Prices and schedules are snapshots.** They change often. Always reconfirm on the airline or seller site before booking.
- **Airline calendars are not always readable.** Low-cost schedules change at the summer and winter switch, so a date after the switch may not be confirmed yet.
- **Connectors vary.** Not every route, airline or hotel is covered, and a connector may be unavailable on your plan or in your region.
- **Estimates are estimates.** Meals, transport and activity costs are approximate unless a source is given.
- **Claude can make mistakes.** If you spot a flight or a fact it missed, tell it and it will check and correct itself.
- **This project is independent.** It is not affiliated with or endorsed by Anthropic, Polarsteps, SlickTrip, Booking.com or GetYourGuide.

## Repository layout

```text
.
├── skills/
│   └── travel-guide/
│       ├── SKILL.md              # the skill itself (short overview)
│       └── references/           # intake, sheet format, no-connector fallback
├── evals/
│   └── scenarios.md              # behavior checks to run after a change
├── examples/
│   ├── destination-sheet-example.md
│   └── profile-example.md        # fictional examples
├── scripts/
│   ├── package.sh                # builds dist/<skill>.zip
│   └── validate.sh               # checks the skill and the examples
├── .github/workflows/validate.yml
├── CONTRIBUTING.md
├── LICENSE
├── README.md                     # English
└── README.fr.md                  # Français
```

## Contributing

Ideas and fixes are welcome, see [CONTRIBUTING.md](CONTRIBUTING.md). In short: open an issue to report a problem or suggest a feature, and keep every example fictional.

## License

[MIT](LICENSE). Use it, change it, share it.
