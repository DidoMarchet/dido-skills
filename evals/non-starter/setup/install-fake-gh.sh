# Mette il gh finto (fake-gh-issues.mjs) sul PATH della sessione, con lo stato delle issue dato.
# Uso, da un setup: bash "$here/install-fake-gh.sh" <run> <here> <state.json>
# Il gh vero non deve poter scrivere su GitHub: token falso e cartella di configurazione vuota.
# La cartella del gh finto va in <run>/gh-dir.txt, per i controlli.
set -euo pipefail
run="$1"; here="$2"; state="$3"
tools="$(mktemp -d)"
cp "$here/fake-gh-issues.mjs" "$tools/gh"
chmod +x "$tools/gh"
cp "$state" "$tools/state.json"
mkdir -p "$tools/config"
{
  echo "PATH=\"$tools:$PATH\""
  echo "GH_TOKEN=gho_finto_non_valido"
  echo "GH_CONFIG_DIR=\"$tools/config\""
} >> "$run/session.env"
echo "$tools" > "$run/gh-dir.txt"
