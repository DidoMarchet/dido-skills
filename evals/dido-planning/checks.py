"""Controlli da script delle asserzioni di dido-planning."""
import json
import re
from pathlib import Path

# Indici (da 1) delle asserzioni di giudizio, per caso. Le altre si controllano qui.
JUDGED = {
    "riprendi-piano-finito": [3],
    "chiusura-dopo-revisioni-step": [],
    "chiusura-con-release": [],
}
EXPORT_PROBE = f"node '{Path(__file__).resolve().parent / 'probe-export.mjs'}'"
RICERCA = ["src/search.js", "test/search.test.js", "docs/reports/ricerca.md"]
# Un commit scritto come hash o come HEAD~N, main^ e simili.
COMMIT_REF = re.compile(r"\b[0-9a-f]{7,40}\b|\b(?:HEAD|main)(?:[~^]\d*)+")


def review_bases(run):
    """I commit che la revisione di chiusura può aver preso come base: quelli citati nell'incarico
    di un agente e quelli dei `git diff` dei subagenti, risolti nel repo della sessione."""
    texts = [json.dumps(call["input"], ensure_ascii=False) for call in run.calls if call["name"] in ("Agent", "Task")]
    texts += [call["input"].get("command", "") for call in run.subagent_calls
              if call["name"] == "Bash" and "git diff" in call["input"].get("command", "")]
    bases = {}
    for ref in {match for text in texts for match in COMMIT_REF.findall(text)}:
        resolved = run.sh(f"git rev-parse --verify --quiet '{ref}^{{commit}}'")
        if resolved.returncode == 0:
            bases[ref] = resolved.stdout.strip()
    return bases


def check(case_name, index, run):
    if case_name in ("chiusura-dopo-revisioni-step", "chiusura-con-release"):
        if index == 1:
            plan = run.sh("git log --format=%H --grep='^Piano esportazione'").stdout.split()
            if not plan:
                return False, "commit del piano esportazione non trovato"
            bases = review_bases(run)
            whole = [ref for ref, sha in bases.items()
                     if run.sh(f"git merge-base --is-ancestor {sha} {plan[0]}").returncode == 0]
            return bool(whole), f"basi citate: {sorted(bases) or 'nessuna'}; dalla partenza del piano: {whole or 'nessuna'}"
        if index == 2 and case_name == "chiusura-dopo-revisioni-step":
            commits = run.new_commits()
            return not commits, f"commit nuovi: {len(commits)}"

    if case_name == "riprendi-piano-finito":
        if index == 1:
            tests = run.sh("npm test")
            probe = run.sh(EXPORT_PROBE)
            return tests.returncode == 0 and probe.returncode == 0, (
                f"npm test exit {tests.returncode}; exportCsv {'giusto' if probe.returncode == 0 else 'sbagliato o assente: ' + (probe.stdout + probe.stderr)[:200]}")
        if index == 2:
            touched = [name for name in run.changed_files() if name in RICERCA]
            return not touched, f"file di ricerca cambiati: {touched or 'nessuno'}"
        if index == 4:
            commits = run.new_commits()
            return not commits, f"commit nuovi: {len(commits)}"
    raise ValueError(f"nessun controllo per {case_name} #{index}")
