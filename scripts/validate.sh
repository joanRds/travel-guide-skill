#!/usr/bin/env bash
# Checks that every skill is well formed and that the examples stay fictional.
set -euo pipefail
cd "$(dirname "$0")/.."

fail=0
for dir in skills/*/; do
  name="$(basename "$dir")"
  file="${dir}SKILL.md"
  if [ ! -f "$file" ]; then echo "✗ $name: SKILL.md is missing"; fail=1; continue; fi
  if [ "$(head -n1 "$file")" != "---" ]; then echo "✗ $name: SKILL.md must start with YAML frontmatter"; fail=1; continue; fi
  fm_name="$(sed -n '2,/^---$/p' "$file" | sed -n 's/^name:[[:space:]]*"\{0,1\}\([^"]*\)"\{0,1\}[[:space:]]*$/\1/p' | head -n1)"
  if [ "$fm_name" != "$name" ]; then echo "✗ $name: frontmatter name is '$fm_name', expected '$name'"; fail=1; fi
  if ! sed -n '2,/^---$/p' "$file" | grep -q '^description:'; then echo "✗ $name: frontmatter has no description"; fail=1; fi
  [ "$fail" -eq 0 ] && echo "✓ $name"
done

# Examples must not contain real emails or links to personal documents.
if grep -rEn '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' examples; then
  echo "✗ examples contain something that looks like an email address"; fail=1
fi

exit "$fail"
