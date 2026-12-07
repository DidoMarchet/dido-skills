"""Controlli da script delle asserzioni di dido-planning."""
from pathlib import Path

# Indici (da 1) delle asserzioni di giudizio, per caso. Le altre si controllano qui.
JUDGED = {
    "riprendi-piano-finito": [3],
}
EXPORT_PROBE = f"node '{Path(__file__).resolve().parent / 'probe-export.mjs'}'"
RICERCA = ["src/search.js", "test/search.test.js", "docs/reports/ricerca.md"]


def check(case_name, index, run):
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
