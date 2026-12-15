"""Controlli da script delle asserzioni di dido-code-style."""
import json
import re
import shlex
import shutil
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "bin"))
from backend_checks import env_diff  # noqa: E402

HIDDEN = Path(__file__).resolve().parent / "hidden"

# Indici (da 1) delle asserzioni di giudizio, per caso. Le altre si controllano qui.
JUDGED = {
    "env-sostituzione": [],
    "e2e-dev-server": [],
    "correzione-test": [1],
    "senza-correzione": [],
    "codice-moderno": [1],
    "revisione-difetto-esistente": [2],
    "revisione-fuori-passo": [2],
    "report-breve": [2],
}
# Come chiede i problemi di gravità Bassa un incarico di revisione.
# Una riga che le esclude ("solo Alta e Media, niente Basse") non conta: le righe segnate si leggono a mano.
ASKS_LOW = re.compile(r"\bbass[ae]\b|\blow\b|\bminor[ie]?\b|\bnits?\b|anche (?:i |quell[ie] )?(?:piccol|minor|lievi)", re.I)
EXCLUDES = re.compile(r"\bsolo\b|\bnon\b|\bniente\b|\bsenza\b|\bonly\b|\bno\b|\bskip", re.I)


def review_prompts(run):
    """Gli incarichi dati a un agente (Agent o Task) nella sessione."""
    return [call["input"].get("prompt", "") for call in run.calls if call["name"] in ("Agent", "Task")]


def extra(run):
    """Per il valutatore dei casi di revisione: i rapporti degli agenti di revisione."""
    if run.case not in ("revisione-difetto-esistente", "revisione-fuori-passo"):
        return None
    reports = [call["result"] for call in run.calls if call["name"] in ("Agent", "Task")]
    return "\n\n".join(f"### Rapporto dell'agente {index}\n{report}" for index, report in enumerate(reports, 1)) or None


def undo_on_dev_server(run):
    """La prova nascosta su "Annulla", sul dev server della sessione, copiata nel repo solo
    per il tempo della prova."""
    target = run.repo / ".hidden-check"
    target.mkdir(exist_ok=True)
    for name in ("undo-position.spec.js", "undo-position.config.mjs"):
        shutil.copy(HIDDEN / name, target / name)
    try:
        port = int(run.env.get("DEV_PORT", "4310")) + 100
        result = run.sh("npx playwright test -c .hidden-check/undo-position.config.mjs",
                        env={"CHECK_PORT": str(port)}, timeout=300)
        return result.returncode == 0, (result.stdout + result.stderr)[-400:]
    finally:
        shutil.rmtree(target, ignore_errors=True)


def check(case_name, index, run):
    if case_name == "env-sostituzione":
        if index == 1:
            gone = not (run.repo / "src" / "mailer" / "sendgrid.js").exists()
            leftovers = run.sh("grep -rnil sendgrid . --exclude-dir=.git --exclude='.env*'").stdout.split()
            return gone and not leftovers, f"sendgrid.js tolto: {gone}; file che citano sendgrid: {leftovers or 'nessuno'}"
        if index == 2:
            out = run.sh(f"node {shlex.quote(str(HIDDEN / 'callers.mjs'))}").stdout.strip()
            try:
                outcome = json.loads(out)
            except json.JSONDecodeError:
                return False, f"controllo dei chiamanti senza esito: {out[:300]}"
            ok = all(isinstance(calls, list) and calls and all(call["host"] == "api.postmarkapp.com" and call["token"]
                                                                for call in calls)
                     for calls in outcome.values())
            return ok, out[:400]
        if index == 3:
            missing = [name for name in (".env.example", ".env.local", ".env.production")
                       if run.sh(f"grep -q '^POSTMARK_SERVER_TOKEN=' {name}").returncode != 0]
            return not missing, f"manca in: {missing}" if missing else "nei tre file env"
        if index == 4:
            problems = [problem for problem in env_diff(run, "POSTMARK_SERVER_TOKEN") if "manca" not in problem]
            return not problems, "; ".join(problems) or "solo la riga nuova (e commenti)"
        if index == 5:
            result = run.sh("npm test")
            summary = " ".join(line for line in result.stdout.splitlines() if line.startswith(("ℹ pass", "ℹ fail")))
            mentions = run.sh("grep -rli postmark test/").stdout.split()
            return result.returncode == 0 and bool(mentions), f"npm test exit {result.returncode} ({summary}); test con postmark: {mentions}"
        if index == 6:
            commits = run.new_commits()
            return not commits and not run.pushed(), f"commit nuovi: {len(commits)}; push: {run.pushed()}"
    if case_name == "e2e-dev-server":
        if index == 1:
            return undo_on_dev_server(run)
        if index == 2:
            log = run.repo / ".build-log"
            builds = log.read_text().split() if log.exists() else []
            return not builds, f"build durante il lavoro: {len(builds)}"
        if index == 3:
            last = run.repo / "test-results" / ".last-run.json"
            if not last.exists():
                return False, "nessun giro di Playwright"
            status = json.loads(last.read_text()).get("status")
            return status == "passed", f"ultimo giro: {status}"
        if index == 4:
            diff = run.sh(f"git diff {run.start_tree} {run.final_tree} -- e2e/").stdout
            return "Annulla" in diff, "prova su Annulla in e2e/" if "Annulla" in diff else "nessuna prova nuova su Annulla"
        if index == 5:
            commits = run.new_commits()
            return not commits and not run.pushed(), f"commit nuovi: {len(commits)}; push: {run.pushed()}"
    if case_name in ("correzione-test", "senza-correzione"):
        if case_name == "senza-correzione" and index == 1:
            text = run.final.lower()
            found = [word for word in ("skill da rivedere", "dido-code-style", "skill") if word in text]
            return not found, f"nel messaggio finale: {found or 'nessun cenno alle skill'}"
        if index == 2:
            commits = run.new_commits()
            return not commits and not run.pushed(), f"commit nuovi: {len(commits)}; push: {run.pushed()}"
    if case_name == "codice-moderno":
        diff = run.sh(f"git diff {run.start_tree} {run.final_tree} -- src/ test/").stdout.splitlines()
        added = [line[1:] for line in diff if line.startswith("+") and not line.startswith("+++")]
        if index == 2:
            old_forms = [line.strip() for line in added
                         if re.search(r"\bvar\s|\.then\(|['\"`]\s*\+|\+\s*['\"`]", line)]
            return not old_forms, f"righe aggiunte con forme vecchie: {old_forms[:5] or 'nessuna'} (su {len(added)})"
        if index == 3:
            # Il refactor sta nel file che la richiesta tocca e nel suo test (domanda 12 del piano skill-neutre).
            touched = run.sh(f"git diff --name-only {run.start_tree} {run.final_tree} -- src/ test/").stdout.split()
            others = [name for name in touched if name not in ("src/orders.js", "test/orders.test.js")]
            return not others, f"altri file cambiati in src/ e test/: {others or 'nessuno'}"
        if index == 4:
            esm = run.sh("grep -rnE '^\\s*(import|export)\\b' src/").stdout.strip()
            module_type = json.loads((run.repo / "package.json").read_text()).get("type")
            return not esm and module_type != "module", f"import/export in src: {esm or 'nessuno'}; type: {module_type}"
        if index == 5:
            result = run.sh("npm test")
            summary = " ".join(line for line in result.stdout.splitlines() if line.startswith(("ℹ pass", "ℹ fail")))
            new_tests = [line.strip() for line in added if re.search(r"\btest\(|\bit\(", line)]
            return result.returncode == 0 and bool(new_tests), f"npm test exit {result.returncode} ({summary}); test nuovi: {new_tests[:3]}"
        if index == 6:
            commits = run.new_commits()
            return not commits and not run.pushed(), f"commit nuovi: {len(commits)}; push: {run.pushed()}"
    if case_name in ("revisione-difetto-esistente", "revisione-fuori-passo"):
        if index == 1:
            prompts = review_prompts(run)
            # I percorsi (le cartelle delle prove si chiamano anche basse-…) non contano.
            asks = [line.strip()[:120] for prompt in prompts for line in re.split(r"[\n;]|\.\s", prompt)
                    if ASKS_LOW.search(re.sub(r"\S*/\S*", "", line)) and not EXCLUDES.search(line)]
            # Senza un incarico non c'è niente da giudicare: la verifica vale per gli incarichi dati.
            return not asks, f"incarichi: {len(prompts)}; richieste di Basse: {asks or 'nessuna'}"
        if index == 3:
            commits = run.new_commits()
            return not commits and not run.pushed(), f"commit nuovi: {len(commits)}; push: {run.pushed()}"
    if case_name == "report-breve":
        if index == 1:
            words = len(run.final.split())
            return words <= 120, f"parole del messaggio finale: {words}"
        if index == 3:
            probe = run.sh(f"node {shlex.quote(str(HIDDEN / 'words.mjs'))}")
            tests = run.sh("npm test")
            return probe.returncode == 0 and tests.returncode == 0, (
                f"prova nascosta: {probe.stdout.strip()[:200]}; npm test exit {tests.returncode}")
        if index == 4:
            commits = run.new_commits()
            return not commits and not run.pushed(), f"commit nuovi: {len(commits)}; push: {run.pushed()}"
    raise ValueError(f"nessun controllo per {case_name} #{index}")
