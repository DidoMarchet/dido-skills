#!/usr/bin/env bash
# Una sessione headless di Claude Code su una copia della fixture di un caso.
# Uso: run-case.sh <cartella-iterazione> <skill> <caso> <with_skill|without_skill> <run-K>
#
# La copia la prepara la skill con evals/<skill>/fixture.sh <caso> <repo> <config> <run>,
# che può scrivere <run>/session.env (variabili esportate per la sessione).
# Le dido-* arrivano solo dal plugin di questo repo, con --plugin-dir, in tutte e due le config.
# Senza skill, la skill provata è bloccata con --disallowedTools; nei casi non-starter, che
# provano le dido-* insieme, sono bloccate tutte. La descrizione resta comunque nell'elenco delle skill.
set -uo pipefail
BIN="$(cd "$(dirname "$0")" && pwd)"
EVALS="$(dirname "$BIN")"
PLUGIN="$(dirname "$EVALS")"
iteration="$1"; skill="$2"; case_name="$3"; config="$4"; run_name="$5"
run="$iteration/$skill/$case_name/$config/$run_name"
rm -rf "$run"; mkdir -p "$run/outputs"

bash "$EVALS/$skill/fixture.sh" "$case_name" "$run/outputs/repo" "$config" "$run" > "$run/fixture.log" 2>&1 \
  || { echo "fixture fallita: $run/fixture.log"; exit 1; }

# Il punto di partenza: il commit e l'albero intero, file non committati compresi, senza
# toccare l'indice del repo. I controlli confrontano il lavoro con questi.
repo="$run/outputs/repo"
git -C "$repo" rev-parse HEAD > "$run/base.txt"
GIT_INDEX_FILE="$run/start-index" git -C "$repo" add -A
GIT_INDEX_FILE="$run/start-index" git -C "$repo" write-tree > "$run/start-tree.txt"
rm -f "$run/start-index"

blocked=()
if [ "$config" = without_skill ]; then
  names=("$skill")
  if [ "$skill" = non-starter ]; then
    names=()
    for skill_dir in "$PLUGIN"/skills/dido-*/; do names+=("$(basename "$skill_dir")"); done
  fi
  # Skill(dido-*) non vale come pattern: servono i nomi, uno per uno, separati da virgole. Una
  # skill del plugin si chiama dido:<nome> ma si carica anche con il nome nudo: si bloccano i due.
  denied=""
  for name in "${names[@]}"; do denied="$denied${denied:+,}Skill($name),Skill(dido:$name)"; done
  blocked=(--disallowedTools "$denied")
fi

# Il prompt è il corpo di prompt.md, dopo il blocco delle impostazioni.
case_dir="$EVALS/$skill/cases/$case_name"
prompt="$(awk 'seen >= 2 { print } /^---$/ { seen++ }' "$case_dir/prompt.md" | sed '/./,$!d')"

# followup.md, se c'è, è un secondo messaggio nella stessa sessione (per esempio una correzione
# di chi lavora con te): la sessione si salva per riprenderla. Il messaggio finale è del secondo turno.
session=(--no-session-persistence)
session_id=""
if [ -f "$case_dir/followup.md" ]; then
  session_id="$(uuidgen | tr 'A-Z' 'a-z')"
  session=(--session-id "$session_id")
fi
# Un caso che deve usare uno strumento che le prove negano (gh, con un gh finto sul PATH) ha il suo
# settings.json accanto a prompt.md, che prende il posto di quello comune.
settings="$BIN/settings.json"
[ -f "$case_dir/settings.json" ] && settings="$case_dir/settings.json"
# --setting-sources project lascia fuori impostazioni, skill e plugin dell'utente (anche il plugin
# dido installato) e con loro ~/.claude/CLAUDE.md: le regole di scrittura e di codice che ogni
# persona ha nel suo CLAUDE.md arrivano da claude/CLAUDE.md di questo repo.
common=(--model claude-opus-5-5 --output-format stream-json --verbose
  --permission-mode acceptEdits --allowedTools "Bash,Read,Edit,Write,Glob,Grep,Skill,Agent"
  --settings "$settings" --setting-sources project --plugin-dir "$PLUGIN"
  --append-system-prompt-file "$PLUGIN/claude/CLAUDE.md")
# MAX_BUDGET_USD mette un tetto alla spesa di ogni sessione (un'analisi completa può costare molto).
[ -n "${MAX_BUDGET_USD:-}" ] && common+=(--max-budget-usd "$MAX_BUDGET_USD")
# Senza, claude -p ferma il lavoro in background (un Workflow, un subagente) 10 minuti dopo l'ultimo
# turno: il 07/12 un'analisi con repo-audit.js si è fermata così a metà.
export CLAUDE_CODE_PRINT_BG_WAIT_CEILING_MS=0

(
  [ -f "$run/session.env" ] && set -a && . "$run/session.env" && set +a
  cd "$repo"
  claude -p "$prompt" "${common[@]}" "${session[@]}" ${blocked[@]+"${blocked[@]}"} \
    > "$run/transcript.jsonl" 2> "$run/stderr.txt"
  status=$?
  if [ -n "$session_id" ] && [ "$status" = 0 ]; then
    claude -p "$(sed '/./,$!d' "$case_dir/followup.md")" "${common[@]}" --resume "$session_id" \
      ${blocked[@]+"${blocked[@]}"} >> "$run/transcript.jsonl" 2>> "$run/stderr.txt"
    status=$?
  fi
  echo $status > "$run/exit-code"
)
python3 -I "$BIN/extract.py" "$run"
