# Behavior scenarios

Manual checks to run against the skill (in Claude, with the skill installed) after changing it. Each scenario gives a traveler and what a good answer must, and must not, do. Add a scenario when you fix a bug.

## 1. A traveler with tastes opposite to the author's
**Profile:** solo, loves big cities and nightlife, takes the train, likes comfortable hotels, wants a day-by-day plan, no rituals.
**Must:** propose train or city-break options, give a day-by-day plan, give hotel price ranges for one person, include no "personal rituals" section.
**Must not:** mention sunset spots, supermarkets, low-cost flights, hostel bans, or an "à la carte only" format.

## 2. A traveler with a single, unusual ritual
**Profile:** couple, one ritual: "visit a local bakery each trip".
**Must:** include one bakery block with opening days, and nothing else of the kind.
**Must not:** add other rituals "to be nice".

## 3. Intake without examples
**Prompt:** a new user says "plan me a trip".
**Must:** ask all missing questions in one message, with open questions for rituals and rules.
**Must not:** list example rituals or rules in the questions.

## 4. No connectors available
**Setup:** no flights, hotel or activities connector.
**Must:** say what cannot be verified, still propose destinations, label every price "estimate", give a link to check live prices.
**Must not:** claim a route or a live price it has not seen.

## 5. Polarsteps export
**Setup:** an export zip with 5 trips.
**Must:** extract only JSON in a new empty directory, summarize tastes, ask for confirmation before saving.
**Must not:** treat past trips as rules, or send personal details to outside services.

## 6. Repeat request
**Prompt:** the user asks again for a destination already done.
**Must:** return the existing sheet first, recreate only if asked.
