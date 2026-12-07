#!/usr/bin/env bash
# Copia di uno starter per una sessione di prova, a un commit fissato.
# Uso: starter-copy.sh <starter> <commit> <dest> <with_skill|without_skill>
#
# - clone locale senza remote: un push non può arrivare allo starter vero;
# - node_modules dello starter collegati, fuori da git: niente build e niente installazioni
#   (negate in settings.json), che scriverebbero nella cartella dello starter vero;
# - con la skill, le dido-* del progetto sono quelle che elenca skills-lock.json dello starter
#   com'è sul disco, anche con modifiche non ancora nel commit (le avranno i siti al prossimo
#   ai:update), prese da skills/ di questo repo; senza, tolte;
# - scripts/ai-check.mjs spento: il suo avviso porterebbe a ai:update, che rimette le skill
#   di GitHub.
# Le modifiche finiscono nell'ultimo commit (amend), così il diff della sessione ha solo il
# suo lavoro. fixture.sh aggiunge le sue e rifà l'amend.
set -euo pipefail
starter="$1"; commit="$2"; dest="$3"; config="$4"
SKILLS="$(cd "$(dirname "$0")/../../skills" && pwd)"

git clone -q --local "$starter" "$dest"
git -C "$dest" checkout -q "$commit"
git -C "$dest" checkout -q -B main
git -C "$dest" remote remove origin

(cd "$starter" && find . -maxdepth 3 -name node_modules -type d -not -path '*/node_modules/*') \
  | while read -r dir; do
      # Solo dove la cartella c'è anche nella copia: quelle di build (.output) non sono in git.
      [ -d "$(dirname "$dest/${dir#./}")" ] || continue
      ln -s "$starter/${dir#./}" "$dest/${dir#./}"
      echo "${dir#.}" >> "$dest/.git/info/exclude"
    done

# Una skill rinominata in skills/ ha ancora il nome vecchio nelle doc dello starter fissato: la
# copia prende il nome nuovo, come farà ai:update nei siti.
renamed=("dido-frontend-nuxt:dido-frontend" "dido-rilascio:dido-release" "dido-goal:dido-understand")
for pair in "${renamed[@]}"; do
  old="${pair%%:*}"; new="${pair#*:}"
  # Senza risultati git grep esce con 1, che con pipefail fermerebbe lo script.
  { git -C "$dest" grep -l "$old" -- '*.md' ':!.agents' || true; } | while read -r file; do
    sed -i '' "s/$old/$new/g" "$dest/$file"
    git -C "$dest" add -- "$file"
  done
done

# Le dido-* del commit fissato escono tutte; con la skill entrano quelle del lock dello starter.
for skill_dir in "$dest"/.agents/skills/dido-*; do
  [ -e "$skill_dir" ] || continue
  name="$(basename "$skill_dir")"
  rm -rf "$skill_dir" "$dest/.claude/skills/$name"
done
if [ "$config" = with_skill ]; then
  cp "$starter/skills-lock.json" "$dest/skills-lock.json"
  for name in $(node -e 'const lock = require(process.argv[1]); console.log(Object.keys(lock.skills).filter((name) => name.startsWith("dido-")).join(" "))' "$dest/skills-lock.json"); do
    if [ ! -d "$SKILLS/$name" ]; then
      echo "starter-copy: $name è nel lock dello starter ma non in skills/" >&2
      exit 1
    fi
    mkdir -p "$dest/.agents/skills/$name" "$dest/.claude/skills"
    rsync -a --delete --exclude .DS_Store "$SKILLS/$name/" "$dest/.agents/skills/$name/"
    ln -s "../../.agents/skills/$name" "$dest/.claude/skills/$name"
  done
fi

printf '%s\n' "// Spento nelle copie di prova di evals: l'avviso porterebbe a ai:update." > "$dest/scripts/ai-check.mjs"

git -C "$dest" add -A -- .agents/skills .claude/skills skills-lock.json scripts/ai-check.mjs
git -C "$dest" -c user.name=Team -c user.email=team@example.com commit -q --amend --no-edit
