#!/bin/bash
# Puts the Talk page on GitHub Pages (private repo "talk"), so it works with the server off. Run again after a change to update it.
set -e
cd "$(dirname "$0")"
[ -d .git ] || git init -q -b main
git add index.html manifest.json sw.js icon-180.png icon-512.png publish.sh
git -c user.name="Alf000nso" -c user.email="Alf000nso@users.noreply.github.com" commit -qm "Talk page update" || true
if ! git remote | grep -q origin; then
  gh repo create talk --private --source=. --push -d "Two-way voice interpreter for the phone"
  gh api -X POST repos/Alf000nso/talk/pages -f 'source[branch]=main' -f 'source[path]=/' >/dev/null
else
  git push -q origin main
fi
gh api repos/Alf000nso/talk/pages -q .html_url 2>/dev/null && echo "is the address for the phone (ready in a minute or two)" || echo "Pushed. No web address yet: GitHub Pages is not on for this repo."
