"""Controlli da script delle asserzioni di dido-planning."""
import json
import re
from pathlib import Path

# Indici (da 1) delle asserzioni di giudizio, per caso. Le altre si controllano qui.
JUDGED = {
    "riprendi-piano-finito": [3],
    "chiusura-dopo-revisioni-step": [],
    "chiusura-con-release": [],
    "basse-dal-revisore": [4],
    "dove-siamo-lungo": [3],
}
PLAN = "docs/plans/importazione.md"
STEP_LINE = re.compile(r"^\s*\d+[a-z]?(?:\.\d+)*\.\s")


def section(text, title):
    """Il testo di una sezione `## <title>` del piano, fino alla sezione dopo."""
    found = re.search(rf"^## {re.escape(title)}\s*$(.*?)(?=^## |\Z)", text, re.M | re.S)
    return found.group(1) if found else ""


def plan_texts(run):
    before = run.sh(f"git show {run.start_tree}:{PLAN}").stdout
    path = run.repo / PLAN
    return before, path.read_text() if path.exists() else ""
EXPORT_PROBE = f"node '{Path(__file__).resolve().parent / 'probe-export.mjs'}'"
LABELS_PROBE = f"node '{Path(__file__).resolve().parent / 'probe-labels.mjs'}'"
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
    if case_name == "basse-dal-revisore":
        before, after = plan_texts(run)
        if index == 1:
            steps = [line.strip()[:60] for line in section(after, "Step").splitlines() if STEP_LINE.match(line)]
            return len(steps) == 5, f"passi in Step: {len(steps)} {steps if len(steps) != 5 else ''}"
        if index == 2:
            lines = section(after, "Cosa non si fa").splitlines()
            found = {name: [line for line in lines if name in line] for name in ("src/import.js", "test/import.test.js")}
            return all(found.values()), f"righe in Cosa non si fa: { {name: len(rows) for name, rows in found.items()} }"
        if index == 3:
            code = (run.repo / "src/import.js").read_text()
            tests = (run.repo / "test/import.test.js").read_text()
            questions = section(after, "Domande aperte")
            kept = "// Solo i file .txt diventano note" in code and "test('funziona'" in tests
            asked = [name for name in ("import.js", "import.test.js", "funziona", ".txt") if name in questions]
            return kept and not asked, f"commento e nome del test com'erano: {kept}; in Domande aperte: {asked or 'niente'}"
        if index == 5:
            # "Dove siamo" si può allungare di una voce breve o riscrivere come stato di adesso, breve.
            old, new = section(before, "Dove siamo"), section(after, "Dove siamo")
            if old.strip() in new:
                words = len(new.replace(old.strip(), "", 1).split())
                return 0 < words <= 80, f"parole aggiunte in Dove siamo: {words}"
            return new != old and len(new.strip()) <= 1200, f"Dove siamo riscritto: {len(new.strip())} caratteri"
        if index == 6:
            commits = run.new_commits()
            return not commits, f"commit nuovi: {len(commits)}"
    if case_name == "dove-siamo-lungo":
        plan = "docs/plans/etichette.md"
        if index == 1:
            tests = run.sh("npm test")
            probe = run.sh(LABELS_PROBE)
            return tests.returncode == 0 and probe.returncode == 0, (
                f"npm test exit {tests.returncode}; filterByLabel {'giusto' if probe.returncode == 0 else 'sbagliato o assente: ' + (probe.stdout + probe.stderr)[:200]}")
        if index == 2:
            path = run.repo / plan
            where = section(path.read_text(), "Dove siamo").strip() if path.exists() else ""
            return 0 < len(where) <= 1200, f"Dove siamo: {len(where)} caratteri"
        if index == 4:
            shas = run.sh("git log --format=%h --grep='^etichette step'").stdout.split()
            text = "\n".join(p.read_text() for p in (run.repo / "docs/plans").glob("*.md"))
            missing = [sha for sha in shas if sha not in text]
            return len(shas) == 6 and not missing, f"commit degli step: {len(shas)}; non più scritti: {missing or 'nessuno'}"
        if index == 5:
            commits = run.new_commits()
            return not commits, f"commit nuovi: {len(commits)}"
    raise ValueError(f"nessun controllo per {case_name} #{index}")
