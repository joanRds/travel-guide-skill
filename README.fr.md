<div align="center">

# Travel Guide Skill pour Claude

**Votre guide de voyage personnel, sous forme de skill [Claude](https://claude.ai).**<br>
Vols directs low-cost, dates adaptées à votre vie, fourchettes de prix d'hébergement et activités, dans une fiche claire par destination.

[![Licence : MIT](https://img.shields.io/badge/licence-MIT-ff7900?style=flat-square&labelColor=0b0b0c)](LICENSE)
[![Validation](https://img.shields.io/github/actions/workflow/status/joanRds/travel-guide-skill/validate.yml?branch=main&style=flat-square&label=validation&labelColor=0b0b0c)](https://github.com/joanRds/travel-guide-skill/actions/workflows/validate.yml)
![Skill Claude](https://img.shields.io/badge/Claude-skill-ff7900?style=flat-square&labelColor=0b0b0c)

[English](README.md) · **Français**

</div>

---

Vous lui dites comment vous aimez voyager. Il apprend vos goûts une seule fois, puis trouve des **vols directs low-cost, des dates adaptées à votre vie, des fourchettes de prix d'hébergement et des activités**, et rédige une fiche par destination.

Pas besoin d'être technique : si vous savez envoyer un fichier à Claude et cliquer sur « connecter » pour quelques connecteurs, vous pouvez l'utiliser.

## Sommaire

- [Ce que fait le skill](#ce-que-fait-le-skill)
- [Exemple de conversation](#exemple-de-conversation-inventé)
- [Installation](#installation)
- [Connecter les connecteurs](#connecter-les-connecteurs)
- [Renseigner vos goûts](#renseigner-vos-goûts)
- [Limites, en toute honnêteté](#limites-en-toute-honnêteté)
- [Organisation du dépôt](#organisation-du-dépôt)
- [Contribuer](#contribuer) · [Licence](#licence)

## Ce que fait le skill

- **Apprend vos goûts une seule fois**, avec un court questionnaire ou, en option, à partir de votre propre export Polarsteps.
- **Propose environ trois destinations à la fois** qui correspondent à vos goûts, en évitant celles que vous connaissez déjà.
- **Vérifie que des vols directs existent bien** les jours où vous pouvez partir (si un connecteur de vols est branché).
- **Respecte votre rythme :** durée du séjour, jours de départ et de retour autorisés, jours de congé, jours fériés.
- **Rédige une fiche par destination** en « package à la carte » : quartiers à explorer, durées, coûts, vos rituels personnels (uniquement ceux que vous indiquez), repas, transports, activités et budget total. Pas de planning minute par minute.
- **Donne l'hébergement uniquement sous forme de fourchette de prix**, jamais un hôtel précis sauf si vous le demandez.
- **Sépare ce qui est confirmé de ce qui est estimé**, à chaque fois.

Ce que vous y gagnez : des heures de comparaison de vols, de calendriers et d'articles de blog remplacées par une conversation, des idées qui vous ressemblent plutôt que des listes génériques « top 10 », et des réponses honnêtes (d'abord ce qui est possible, puis pourquoi le reste ne marche pas).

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
> **Claude :** C'est fait. La fiche regroupe les choses par quartier (vieille ville, bord de rivière, collines), avec durées, coûts, vos rituels personnels, les activités, une fourchette d'hébergement pour deux et un budget total où le confirmé et l'estimé sont bien distingués.

Une fiche fictive complète est disponible dans [`examples/destination-sheet-example.md`](examples/destination-sheet-example.md) (en anglais).

## Installation

Le skill se trouve dans [`skills/travel-guide/`](skills/travel-guide/SKILL.md).

### Dans Claude (web et application de bureau)

1. **Obtenez le ZIP.** Soit en lançant `./scripts/package.sh` (il crée `dist/travel-guide.zip`), soit en compressant vous-même le dossier `skills/travel-guide`. Le ZIP doit contenir le dossier `travel-guide` avec `SKILL.md` à l'intérieur :
   ```bash
   cd skills && zip -r travel-guide.zip travel-guide
   ```
2. **Envoyez-le dans Claude.** Selon la [page d'aide officielle sur les skills](https://support.claude.com/en/articles/12512180-use-skills-in-claude) : cliquez sur **Plugins** dans la barre latérale (ou allez sur claude.ai/plugins), cliquez sur **Add**, puis **Upload plugin**, et choisissez votre ZIP. Si votre barre latérale affiche encore **Customize**, allez dans **Customize → Skills**, cliquez sur **+**, puis **+ Create skill**, puis **Upload a skill**.
3. **Activez l'exécution de code et la création de fichiers** dans Settings → Capabilities. Les skills en ont besoin. Sur les offres Team et Enterprise, un administrateur peut devoir activer les skills.

Les noms de menus changent de temps en temps. Si l'affichage est différent, consultez la [page d'aide officielle](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

### Dans Claude Code

Copiez le dossier du skill, relancez Claude Code, puis tapez `/skills` pour vérifier qu'il apparaît :

```bash
cp -R skills/travel-guide ~/.claude/skills/
```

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
- Vos rituels à inclure (facultatif, uniquement ce que vous faites vraiment)
- Vos règles strictes (par exemple pas d'auberge de jeunesse)

Répondez avec vos mots. Claude enregistre le profil pour ne plus reposer les questions. Voir [`examples/profile-example.md`](examples/profile-example.md) pour un exemple de profil (en anglais).

### Option 2 (facultative) : votre export Polarsteps

Si vous avez utilisé [Polarsteps](https://www.polarsteps.com) pour consigner vos voyages, Claude peut lire votre export pour déduire vos goûts (destinations, durées, saisons, types de lieux) et vous proposer un profil à valider.

**Comment obtenir votre export** (d'après le [centre d'aide Polarsteps](https://support.polarsteps.com/hc/en-us/articles/24266264821138-How-can-I-export-a-copy-of-my-data)) :

- **Dans l'application :** Settings → Account → **Download my data**, puis attendez un e-mail contenant un lien de téléchargement.
- **Sur le site (ordinateur uniquement) :** connectez-vous sur polarsteps.com, cliquez sur votre nom, puis **Account settings**, trouvez **Download my data** dans la section confidentialité, cliquez sur **Start My Archive**, entrez votre mot de passe et attendez l'e-mail.

L'archive contient un dossier `user_data` avec un dossier `trip` (un dossier par voyage) et un dossier `user`, surtout des fichiers JSON et vos photos.

**Ensuite :** retirez les photos et vidéos (le skill n'a besoin que des fichiers JSON), compressez le reste en ZIP et joignez-le à votre conversation avec Claude.

> [!WARNING]
> **Confidentialité.** Votre export contient des données personnelles : nom, e-mail, lieu de résidence, positions exactes, dates et récits de voyage. **Ne le publiez jamais et ne le mettez jamais sur GitHub.** Le [`.gitignore`](.gitignore) de ce dépôt bloque les ZIP et les dossiers d'export courants, mais restez vigilant. Ne le partagez que dans votre propre conversation avec Claude, et retirez d'abord les photos.

## Limites, en toute honnêteté

- **Les prix et les horaires sont des instantanés.** Ils changent souvent. Reconfirmez toujours sur le site de la compagnie ou du vendeur avant de réserver.
- **Les calendriers des compagnies ne sont pas toujours lisibles.** Les horaires low-cost changent au passage été/hiver : une date après le changement peut ne pas être encore confirmée.
- **Les connecteurs varient.** Toutes les lignes, compagnies et hébergements ne sont pas couverts, et un connecteur peut être indisponible selon votre offre ou votre pays.
- **Une estimation reste une estimation.** Repas, transports et activités sont approximatifs sauf source indiquée.
- **Claude peut se tromper.** Si vous repérez un vol ou un fait oublié, dites-le : il vérifiera et se corrigera.
- **Ce projet est indépendant.** Il n'est ni affilié ni approuvé par Anthropic, Polarsteps, SlickTrip, Booking.com ou GetYourGuide.

## Organisation du dépôt

```text
.
├── skills/
│   └── travel-guide/
│       ├── SKILL.md              # le skill lui-même (vue d'ensemble courte)
│       └── references/           # questionnaire, format de fiche, repli sans connecteurs
├── evals/
│   └── scenarios.md              # vérifications de comportement après un changement
├── examples/
│   ├── destination-sheet-example.md
│   └── profile-example.md        # exemples fictifs
├── scripts/
│   ├── package.sh                # crée dist/<skill>.zip
│   └── validate.sh               # vérifie le skill et les exemples
├── .github/workflows/validate.yml
├── CONTRIBUTING.md
├── LICENSE
├── README.md                     # English
└── README.fr.md                  # Français
```

## Contribuer

Les idées et corrections sont les bienvenues, voir [CONTRIBUTING.md](CONTRIBUTING.md). En bref : ouvrez une issue pour signaler un problème ou proposer une fonctionnalité, et gardez tous les exemples fictifs.

## Licence

[MIT](LICENSE). Utilisez-le, modifiez-le, partagez-le.
