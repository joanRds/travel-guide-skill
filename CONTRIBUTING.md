# Contributing

Ideas and fixes are welcome. Les idées et corrections sont les bienvenues.

## Ways to help

- **Report a problem or suggest a feature:** open an [issue](https://github.com/joanRds/travel-guide-skill/issues).
- **Change something:** open a pull request.

## Rules

1. **Keep examples fictional.** No real names, emails, home cities, trips or links to personal documents. Never commit a Polarsteps export.
2. **Keep `SKILL.md` short, clear and in plain language.** The skill replies in the user's language, so write its instructions once, in English.
3. **The folder name must match the `name` in the frontmatter** of `SKILL.md`.
4. **Keep both READMEs in sync** (`README.md` and `README.fr.md`).

## Check your changes

```bash
./scripts/validate.sh   # checks the skill frontmatter and scans the examples
./scripts/package.sh    # builds dist/<skill>.zip to try it in Claude
```

The same validation runs on every push and pull request.
