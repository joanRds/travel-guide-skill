# Travel Guide Skill for Claude

**Languages / Langues:** [🇬🇧 English](#english) · [🇫🇷 Français](#français)

---

<a id="english"></a>

# 🇬🇧 English

A skill for [Claude](https://claude.ai) that acts as your personal travel guide. You tell it how you like to travel, and it finds **direct low-cost flights, dates that fit your life, hotel price ranges and activities**, then writes one clear sheet per destination.

You do not need to be technical. If you can upload a file to Claude and click "connect" on a few connectors, you can use it.

## What it does

- Learns your travel tastes once, with a short questionnaire (or, optionally, from your own Polarsteps export).
- Suggests about three destinations at a time that match your tastes, and avoids places you already know.
- Checks that direct flights really exist on the days you can travel (when a flights connector is connected).
- Respects your rhythm: trip length, allowed departure and return weekdays, days off, public holidays.
- Writes **one sheet per destination** in an "à la carte" format: areas to explore, durations, costs, a sunset spot, a local supermarket to taste snacks, meals, transport, activities and a total budget. No minute-by-minute schedule.
- Gives accommodation only as a **price range**, never a specific hotel unless you ask.
- Always separates what is **confirmed** from what is an **estimate**.

## What you gain

- Hours of comparing flights, calendars and blog posts done in a conversation.
- Suggestions that fit *you*, not generic "top 10" lists.
- Honest answers: "possible" first, then a short explanation of what does not work and why.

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
> **Claude:** Done. The sheet groups things by area (old town, riverside, hills), with durations, costs, a sunset viewpoint, the local supermarket and snacks to try, activities, an accommodation price range for two, and a total budget with confirmed and estimated parts clearly marked.

## Install the skill in Claude

The skill lives in [`skills/travel-guide-polarsteps/`](skills/travel-guide-polarsteps/SKILL.md).

1. **Download** this repository (green **Code** button on GitHub, then **Download ZIP**) and unzip it.
2. **Make a ZIP of the skill folder.** The ZIP must contain the folder `travel-guide-polarsteps` (with `SKILL.md` inside). From a terminal, in the `skills` folder:
   ```
   zip -r travel-guide-polarsteps.zip travel-guide-polarsteps
   ```
   On Windows or Mac you can also right-click the `travel-guide-polarsteps` folder and compress it.
3. **Upload it in Claude.** According to the [official skills help page](https://support.claude.com/en/articles/12512180-use-skills-in-claude): click **Plugins** in the sidebar (or go to claude.ai/plugins), click **Add**, then **Upload plugin**, and choose your ZIP. If your sidebar still shows **Customize**, go to **Customize → Skills**, click **+**, then **+ Create skill**, then **Upload a skill**.
4. Make sure **Code execution and file creation** is enabled in your settings (Settings → Capabilities). Skills need it. On Team and Enterprise plans an administrator may need to enable skills.

Menu names change from time to time. If something looks different, check the [official help page](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

**Using Claude Code instead?** Put the `travel-guide-polarsteps` folder in `~/.claude/skills/` and restart Claude Code. Run `/skills` to check it is listed.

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

You have two options and can use either one.

### Option 1: the questionnaire (simplest)

Start a chat and say you want to use the travel guide. Claude asks everything in **one message**:

- Your home area and usable airports, in order of preference
- Favorite airlines
- Usual trip length, earliest departure day, latest return day, days off
- Public holidays that apply to you (and your partner's, if different)
- Budget for flights and accommodation, and who travels
- Tastes (heritage, old towns, nature, food, beaches...) and places already visited
- Personal rituals to include (for example a sunset spot or a local supermarket)
- Hard rules (for example no hostels)

Answer in your own words. Claude saves the profile so it does not ask again. See [`examples/profile-example.md`](examples/profile-example.md) for what a profile looks like.

### Option 2 (optional): your Polarsteps export

If you used [Polarsteps](https://www.polarsteps.com) to log past trips, Claude can read your export to deduce your tastes (where you went, trip lengths, seasons, kinds of places) and propose a profile for you to confirm.

**How to get your export** (from the [Polarsteps help center](https://support.polarsteps.com/hc/en-us/articles/24266264821138-How-can-I-export-a-copy-of-my-data)):

- **In the app:** Settings → Account → **Download my data**, then wait for an email with a download link.
- **On the website (computer only):** log in at polarsteps.com, click your name, then **Account settings**, find **Download my data** in the privacy section, click **Start My Archive**, enter your password, and wait for the email.

The archive contains a `user_data` folder with a `trip` folder (one folder per trip) and a `user` folder, mostly JSON files plus your photos.

**Then:** remove the photos and videos (the skill only needs the JSON files), zip what is left, and attach it to your chat with Claude.

> ⚠️ **Privacy warning.** Your export contains personal data: your name, email, home place, exact locations, dates and your travel stories. **Never publish it, and never commit it to GitHub.** The `.gitignore` of this repository blocks zip files and common export folders, but stay careful. Share it only with your own Claude conversation, and remove photos first.

## Honest limits

- **Prices and schedules are snapshots.** They change often. Always reconfirm on the airline or seller site before booking.
- **Airline calendars are not always readable.** Low-cost schedules change at the summer and winter switch, so a date after the switch may not be confirmed yet.
- **Connectors vary.** Not every route, airline or hotel is covered, and a connector may be unavailable on your plan or in your region.
- **Estimates are estimates.** Meals, transport and activity costs are approximate unless a source is given.
- Claude can make mistakes. If you spot a flight or a fact it missed, tell it and it will check and correct itself.
- This project is independent. It is not affiliated with or endorsed by Anthropic, Polarsteps, SlickTrip, Booking.com or GetYourGuide.

## License

[MIT](LICENSE). Use it, change it, share it.

## Contributing

Ideas and fixes are welcome.

- Open an **issue** to report a problem or suggest a feature.
- Open a **pull request** for changes. Keep examples fictional: **no real names, emails, home cities, trips or links to personal documents**.
- If you improve the skill, keep `SKILL.md` short, clear and in plain language.

---

<a id="français"></a>

# 🇫🇷 Français

**[⬆️ Retour en haut / English](#english)**

Un skill pour [Claude](https://claude.ai) qui joue le rôle de votre guide de voyage personnel. Vous lui dites comment vous aimez voyager, et il trouve des **vols directs low-cost, des dates adaptées à votre vie, des fourchettes de prix d'hébergement et des activités**, puis rédige une fiche claire par destination.

Pas besoin d'être technique : si vous savez envoyer un fichier à Claude et cliquer sur « connecter » pour quelques connecteurs, vous pouvez l'utiliser.

## Ce que fait le skill

- Apprend vos goûts de voyage une seule fois, avec un court questionnaire (ou, en option, à partir de votre propre export Polarsteps).
- Propose environ trois destinations à la fois qui correspondent à vos goûts, en évitant celles que vous connaissez déjà.
- Vérifie que des vols directs existent bien les jours où vous pouvez partir (si un connecteur de vols est branché).
- Respecte votre rythme : durée du séjour, jours de départ et de retour autorisés, jours de congé, jours fériés.
- Rédige **une fiche par destination** en « package à la carte » : quartiers à explorer, durées, coûts, un spot de coucher de soleil, un supermarché local pour goûter des snacks, repas, transports, activités et budget total. Pas de planning minute par minute.
- Donne l'hébergement uniquement sous forme de **fourchette de prix**, jamais un hôtel précis sauf si vous le demandez.
- Sépare toujours ce qui est **confirmé** de ce qui est **estimé**.

## Ce que vous y gagnez

- Des heures de comparaison de vols, de calendriers et d'articles de blog remplacées par une conversation.
- Des idées qui vous ressemblent, pas des listes génériques « top 10 ».
- Des réponses honnêtes : d'abord ce qui est possible, puis une courte explication de ce qui ne marche pas et pourquoi.

## Exemple de conversation (inventé)

> **Vous :** Prépare-moi un long week-end à deux en mars. On aime les vieilles villes et les petites villes, et on a déjà fait Lorenzburg.
>
> **Claude :** Voici trois options qui fonctionnent depuis vos aéroports préférés.
> 1. **Brevka** : vol direct le vendredi matin, retour le lundi, environ 95 € l'aller-retour par personne.
> 2. **Santo Miro** : départ samedi soir, retour mardi soir, environ 110 €.
> 3. **Oulden** : départ jeudi, retour dimanche, environ 120 € (un peu au-dessus de votre budget, mais très joli).
>
> Ce qui ne marche pas : le retour du dimanche depuis Brevka arrive trop tard, et il n'y a pas de vol direct pour Santo Miro le jeudi.
>
> **Vous :** Brevka me plaît. Fais la fiche.
>
> **Claude :** C'est fait. La fiche regroupe les choses par quartier (vieille ville, bord de rivière, collines), avec durées, coûts, un point de vue pour le coucher de soleil, le supermarché local et les snacks à goûter, les activités, une fourchette d'hébergement pour deux et un budget total où le confirmé et l'estimé sont bien distingués.

## Installer le skill dans Claude

Le skill se trouve dans [`skills/travel-guide-polarsteps/`](skills/travel-guide-polarsteps/SKILL.md).

1. **Téléchargez** ce dépôt (bouton vert **Code** sur GitHub, puis **Download ZIP**) et décompressez-le.
2. **Créez un ZIP du dossier du skill.** Le ZIP doit contenir le dossier `travel-guide-polarsteps` (avec `SKILL.md` à l'intérieur). Dans un terminal, depuis le dossier `skills` :
   ```
   zip -r travel-guide-polarsteps.zip travel-guide-polarsteps
   ```
   Sous Windows ou Mac, vous pouvez aussi faire un clic droit sur le dossier `travel-guide-polarsteps` et le compresser.
3. **Envoyez-le dans Claude.** Selon la [page d'aide officielle sur les skills](https://support.claude.com/en/articles/12512180-use-skills-in-claude) : cliquez sur **Plugins** dans la barre latérale (ou allez sur claude.ai/plugins), cliquez sur **Add**, puis **Upload plugin**, et choisissez votre ZIP. Si votre barre latérale affiche encore **Customize**, allez dans **Customize → Skills**, cliquez sur **+**, puis **+ Create skill**, puis **Upload a skill**.
4. Vérifiez que **l'exécution de code et la création de fichiers** sont activées dans vos paramètres (Settings → Capabilities). Les skills en ont besoin. Sur les offres Team et Enterprise, un administrateur peut devoir activer les skills.

Les noms de menus changent de temps en temps. Si l'affichage est différent, consultez la [page d'aide officielle](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

**Vous utilisez Claude Code ?** Placez le dossier `travel-guide-polarsteps` dans `~/.claude/skills/` puis relancez Claude Code. Tapez `/skills` pour vérifier qu'il apparaît.

Ensuite, discutez simplement : *« Utilise le skill guide de voyage pour préparer un week-end. »*

## Connecter les connecteurs

Le skill fonctionne mieux avec ces connecteurs. Ajoutez-les dans Claude via **Settings → Connectors** (ou le répertoire de connecteurs) et connectez-vous quand c'est demandé.

| Besoin | Exemple de connecteur |
|---|---|
| Vols : horaires réels, prix, calendrier de prix, alertes | SlickTrip (ou tout autre connecteur de vols) |
| Fourchettes de prix d'hébergement | Booking.com |
| Visites et activités | GetYourGuide |

Sans connecteur, le skill vous dit ce qu'il ne peut pas vérifier et marque ces éléments comme estimations. La disponibilité des connecteurs dépend de votre offre et de votre pays.

## Renseigner vos goûts

Deux options, au choix.

### Option 1 : le questionnaire (le plus simple)

Lancez une conversation et dites que vous voulez utiliser le guide de voyage. Claude pose toutes ses questions **en un seul message** :

- Votre zone de départ et les aéroports utilisables, par ordre de préférence
- Vos compagnies préférées
- Durée habituelle du séjour, premier jour de départ, dernier jour de retour, jours de congé
- Les jours fériés qui vous concernent (et ceux de votre partenaire s'ils diffèrent)
- Budget vols et hébergement, et avec qui vous voyagez
- Vos goûts (patrimoine, vieilles villes, nature, cuisine, plages...) et les lieux déjà visités
- Vos rituels à inclure (par exemple un spot de coucher de soleil ou un supermarché local)
- Vos règles strictes (par exemple pas d'auberge de jeunesse)

Répondez avec vos mots. Claude enregistre le profil pour ne plus reposer les questions. Voir [`examples/profile-example.md`](examples/profile-example.md) pour un exemple de profil.

### Option 2 (facultative) : votre export Polarsteps

Si vous avez utilisé [Polarsteps](https://www.polarsteps.com) pour consigner vos voyages, Claude peut lire votre export pour déduire vos goûts (destinations, durées, saisons, types de lieux) et vous proposer un profil à valider.

**Comment obtenir votre export** (d'après le [centre d'aide Polarsteps](https://support.polarsteps.com/hc/en-us/articles/24266264821138-How-can-I-export-a-copy-of-my-data)) :

- **Dans l'application :** Settings → Account → **Download my data**, puis attendez un e-mail contenant un lien de téléchargement.
- **Sur le site (ordinateur uniquement) :** connectez-vous sur polarsteps.com, cliquez sur votre nom, puis **Account settings**, trouvez **Download my data** dans la section confidentialité, cliquez sur **Start My Archive**, entrez votre mot de passe et attendez l'e-mail.

L'archive contient un dossier `user_data` avec un dossier `trip` (un dossier par voyage) et un dossier `user`, surtout des fichiers JSON et vos photos.

**Ensuite :** retirez les photos et vidéos (le skill n'a besoin que des fichiers JSON), compressez le reste en ZIP et joignez-le à votre conversation avec Claude.

> ⚠️ **Avertissement de confidentialité.** Votre export contient des données personnelles : nom, e-mail, lieu de résidence, positions exactes, dates et récits de voyage. **Ne le publiez jamais et ne le mettez jamais sur GitHub.** Le `.gitignore` de ce dépôt bloque les ZIP et les dossiers d'export courants, mais restez vigilant. Ne le partagez que dans votre propre conversation avec Claude, et retirez d'abord les photos.

## Limites, en toute honnêteté

- **Les prix et les horaires sont des instantanés.** Ils changent souvent. Reconfirmez toujours sur le site de la compagnie ou du vendeur avant de réserver.
- **Les calendriers des compagnies ne sont pas toujours lisibles.** Les horaires low-cost changent au passage été/hiver : une date après le changement peut ne pas être encore confirmée.
- **Les connecteurs varient.** Toutes les lignes, compagnies et hébergements ne sont pas couverts, et un connecteur peut être indisponible selon votre offre ou votre pays.
- **Une estimation reste une estimation.** Repas, transports et activités sont approximatifs sauf source indiquée.
- Claude peut se tromper. Si vous repérez un vol ou un fait oublié, dites-le : il vérifiera et se corrigera.
- Ce projet est indépendant. Il n'est ni affilié ni approuvé par Anthropic, Polarsteps, SlickTrip, Booking.com ou GetYourGuide.

## Licence

[MIT](LICENSE). Utilisez-le, modifiez-le, partagez-le.

## Contribuer

Les idées et corrections sont les bienvenues.

- Ouvrez une **issue** pour signaler un problème ou proposer une fonctionnalité.
- Ouvrez une **pull request** pour proposer des changements. Gardez des exemples fictifs : **aucun vrai nom, e-mail, ville de résidence, voyage ou lien vers des documents personnels**.
- Si vous améliorez le skill, gardez `SKILL.md` court, clair et en langage simple.
