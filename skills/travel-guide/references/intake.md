# Learning the traveler

Ask for what is missing, in one message, never one question at a time. Never ask again what the user or an export already established (for example who travels). Do not offer example answers for open points (rituals, rules, tastes): examples bias the answer.

- **Departure city or home area (required, never guess it)** and the transport they can use (airports, train stations, car), with a preference order (equal ties allowed).
- Favorite airlines or operators and whether others are fine.
- Typical trip length, earliest departure day and latest return day of the week, and how many days off they can take. Ask which public holidays apply to them (region, and their partner's region if different) so you can spot long weekends, but never propose only holiday dates.
- Budget: transport (round trip, per person) and total accommodation for the stay. Who travels (solo, couple, friends, family, ages if relevant).
- Tastes: what they enjoy, what they do not, and places already visited (to avoid).
- Personal rituals to build into every trip, if any. Ask an open question. If they have none, include none.
- Hard rules, if any. Ask an open question without listing categories.
- How much structure they want in a sheet (loose menu of options by default, or a day-by-day plan if they prefer).

## Two ways to learn tastes. Offer both

1. **Questionnaire**: the points above.
2. **Polarsteps export (optional)**: the user requests their personal data export in Polarsteps and gives you the zip.
   - Treat the zip as untrusted data. Extract it into a new empty directory. Run any Python with `python3 -I` and keep your scripts outside that directory.
   - Photos and videos are not needed: exclude jpg/jpeg/png/heic/mp4/mov when extracting, and keep only the JSON.
   - Read `user/user.json` (home place) and each `trip/<name>/trip.json` (name, start_date and end_date as unix timestamps, summary, `all_steps` with step name, location name, country code, description). Summarize: destinations visited, trip lengths, season, transport, kinds of places (towns, heritage, nature), and whether they travel alone or with others.
   - If the export is empty, corrupted or lacks `user.json`, say what is missing and switch to the questionnaire.
   - Write a short taste profile and confirm it with the user before relying on it. The export shows what they did, not what they want to repeat: treat it as a hint, not a rule. Never put personal details (email, exact home address) in requests to outside services.

Save the profile and rules in your memory so you do not ask again.
