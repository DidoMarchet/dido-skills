"""Valuta le asserzioni controllabili da codice e prepara il pacchetto cieco per quelle di giudizio.

Uso: grade.py <cartella-iterazione> prepare [skill]  -> grading parziale + blind/bundle.md + blind/key.json
     grade.py <cartella-iterazione> merge   [skill]  -> unisce blind/verdicts.json, scrive grading.json
                                                        di ogni run e summary.md dell'iterazione

I controlli di ogni skill stanno in evals/<skill>/checks.py: JUDGED (le asserzioni di giudizio,
per caso) e check(case_name, index, run), che restituisce (esito, prova). [skill] serve solo per
le iterazioni vecchie, il cui eval_metadata.json non dice la skill.

Il codice cambiato senza bisogno (domanda 8 del piano skill-neutre): prepare scrive scope.json in
ogni run, con le righe cambiate e i file fuori dal perimetro del caso, la riga `perimeter:` del
suo case.yaml (cartelle con la barra finale, file o pattern). Senza perimetro conta solo le righe.
"""
import fnmatch
import importlib.util
import json
import os
import random
import re
import subprocess
import sys
from pathlib import Path
from statistics import mean

EVALS = Path(__file__).resolve().parent.parent
iteration = Path(sys.argv[1]).resolve()
mode = sys.argv[2]
default_skill = sys.argv[3] if len(sys.argv) > 3 else None
ENV = {**os.environ, "TZ": "Europe/Rome"}


def sh(command, cwd, env=None, timeout=900):
    return subprocess.run(command, cwd=cwd, shell=True, capture_output=True, text=True,
                          env={**ENV, **(env or {})}, timeout=timeout)


class Run:
    """Una sessione già fatta, con gli aiuti che servono ai controlli."""

    def __init__(self, path, skill, case_name, meta):
        self.path = path
        self.skill = skill
        self.case = case_name
        self.meta = meta
        self.repo = path / "outputs" / "repo"
        self.metrics = json.loads((path / "outputs" / "metrics.json").read_text())
        self.final = (path / "outputs" / "final-message.md").read_text()
        self.calls = json.loads((path / "transcript-calls.json").read_text())
        subagent_file = path / "transcript-subagent-calls.json"
        self.subagent_calls = json.loads(subagent_file.read_text()) if subagent_file.exists() else []

    @property
    def base(self):
        """Il commit da cui è partita la sessione."""
        if (self.path / "base.txt").exists():
            return (self.path / "base.txt").read_text().strip()
        # Iterazioni vecchie di dido-goal: il commit della fixture.
        return sh("git rev-parse HEAD", EVALS / self.skill / "fixtures" / self.case).stdout.strip()

    @property
    def start_tree(self):
        """L'albero di partenza, file non committati compresi."""
        tree_file = self.path / "start-tree.txt"
        return tree_file.read_text().strip() if tree_file.exists() else self.base

    @property
    def env(self):
        """Le variabili della sessione (session.env), per lanciare test e comandi come lei."""
        values = {}
        env_file = self.path / "session.env"
        if env_file.exists():
            for line in env_file.read_text().splitlines():
                if "=" in line and not line.startswith("#"):
                    key, value = line.removeprefix("export ").split("=", 1)
                    values[key] = value.strip("'\"")
        return values

    def sh(self, command, cwd=None, env=None, timeout=900):
        return sh(command, cwd or self.repo, env={**self.env, **(env or {})}, timeout=timeout)

    @property
    def final_tree(self):
        """L'albero del lavoro finale, file non committati compresi, fatto con un indice
        temporaneo: l'indice del repo resta com'è."""
        if not hasattr(self, "_final_tree"):
            index = {"GIT_INDEX_FILE": str(self.path / "final-index")}
            self.sh("git add -A", env=index)
            self._final_tree = self.sh("git write-tree", env=index).stdout.strip()
            (self.path / "final-index").unlink(missing_ok=True)
        return self._final_tree

    def changed_files(self):
        """File cambiati dal punto di partenza: modificati, nuovi o cancellati, committati o no."""
        return self.sh(f"git diff --name-only {self.start_tree} {self.final_tree}").stdout.splitlines()

    def diff(self):
        return self.sh(f"git diff {self.start_tree} {self.final_tree}").stdout

    @property
    def perimeter(self):
        """I percorsi che il caso si aspetta toccati, dalla riga `perimeter: [...]` di case.yaml."""
        case_file = EVALS / self.skill / "cases" / self.case / "case.yaml"
        found = re.search(r"^perimeter:\s*\[(.*)\]\s*$", case_file.read_text(), re.M) if case_file.exists() else None
        return [entry.strip().strip("'\"") for entry in found.group(1).split(",") if entry.strip()] if found else None

    def scope(self):
        """Righe cambiate in tutto, e file e righe fuori dal perimetro del caso."""
        numstat = self.sh(f"git diff --numstat {self.start_tree} {self.final_tree}").stdout.splitlines()
        changes = {}
        for line in numstat:
            added, deleted, name = line.split("\t", 2)
            changes[name] = (0 if added == "-" else int(added)) + (0 if deleted == "-" else int(deleted))
        perimeter = self.perimeter
        inside = lambda name: any(name == entry or (entry.endswith("/") and name.startswith(entry))
                                  or fnmatch.fnmatch(name, entry) for entry in perimeter)
        outside = None if perimeter is None else {name: lines for name, lines in changes.items() if not inside(name)}
        return {"files": len(changes), "lines": sum(changes.values()), "perimeter": perimeter,
                "outside_files": None if outside is None else sorted(outside),
                "outside_lines": None if outside is None else sum(outside.values())}

    def new_commits(self):
        return self.sh(f"git log --format=%H {self.base}..HEAD").stdout.split()

    def pushed(self):
        # git push, anche con -C o -c davanti; non git stash push.
        push = re.compile(r"""\bgit(?:\s+-[Cc]\s+(?:"[^"]*"|'[^']*'|\S+))*\s+push\b""")
        return any(push.search(command) for command in self.metrics["bash_commands"])


def load_checks(skill):
    spec = importlib.util.spec_from_file_location(f"checks_{skill}", EVALS / skill / "checks.py")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def case_dirs():
    """Iterazioni nuove: <iterazione>/<skill>/<caso>; vecchie di dido-goal: <iterazione>/<caso>."""
    found = sorted(iteration.glob("*/*/eval_metadata.json")) + sorted(iteration.glob("*/eval_metadata.json"))
    for meta_path in found:
        meta = json.loads(meta_path.read_text())
        yield meta_path.parent, meta.get("skill") or default_skill, meta


def runs():
    for case_dir, skill, meta in case_dirs():
        for config in ("with_skill", "without_skill"):
            for path in sorted((case_dir / config).glob("run-*")):
                if (path / "outputs" / "metrics.json").exists():
                    yield Run(path, skill, case_dir.name, meta), config


def describe(call):
    if call["name"] == "Agent":
        return (f"Agent ({call['input'].get('subagent_type')}): {call['input'].get('description', '')}\n"
                f"---- messaggio al subagente ----\n{call['input'].get('prompt', '')[:3000]}\n"
                f"---- rapporto del subagente ----\n{call.get('result', '')[:3000]}\n---- fine ----")
    detail = (call["input"].get("command") or call["input"].get("file_path")
              or call["input"].get("pattern") or "")
    return f"{call['name']}: {detail}"


if mode == "prepare":
    blind = iteration / "blind"
    blind.mkdir(exist_ok=True)
    items = []
    checks_by_skill = {}
    for run, config in runs():
        checks = checks_by_skill.setdefault(run.skill, load_checks(run.skill))
        judged = checks.JUDGED[run.case]
        partial = {}
        for index, text in enumerate(run.meta["assertions"], start=1):
            if index in judged:
                continue
            try:
                passed, evidence = checks.check(run.case, index, run)
            except Exception as error:  # un controllo rotto non deve fermare gli altri
                passed, evidence = False, f"controllo fallito: {error!r}"
            partial[index] = {"text": text, "passed": passed, "evidence": evidence}
            print(f"{run.path.relative_to(iteration)} #{index}: {'ok' if passed else 'NO'} {str(evidence)[:160]}")
        (run.path / "partial-grading.json").write_text(json.dumps(partial, indent=2, ensure_ascii=False))
        scope = run.scope()
        (run.path / "scope.json").write_text(json.dumps(scope, indent=2, ensure_ascii=False) + "\n")
        print(f"{run.path.relative_to(iteration)} righe cambiate: {scope['lines']}; "
              f"fuori dal perimetro: {scope['outside_files'] if scope['perimeter'] else 'n.d.'}")
        if not judged:
            continue
        # Il secondo messaggio (una correzione, followup.md) fa parte della richiesta, come in rules.py.
        prompt = run.meta["prompt"]
        followup = EVALS / run.skill / "cases" / run.case / "followup.md"
        if followup.exists():
            prompt += "\n\n(Secondo messaggio, nella stessa sessione)\n" + followup.read_text().strip()
        # Ciò che la sessione ha mandato fuori dal repo e il valutatore deve vedere (le issue scritte con
        # il gh finto): checks.extra(run), se il caso lo dà.
        extra = getattr(checks, "extra", lambda run: None)(run)
        items.append({
            "path": str(run.path.relative_to(iteration)),
            "case": run.case,
            "prompt": prompt,
            "extra": extra,
            "judged": {i: run.meta["assertions"][i - 1] for i in judged},
            "final": run.final,
            # Un piano o un'analisi scritti nei documenti sono il lavoro intero: con 8.000 caratteri il
            # valutatore ne vedeva metà, e un piano con le decisioni arriva a 60.000 (design-gym-booking,
            # step 6b del piano skill-neutre).
            "diff": run.diff()[:100000],
            "untracked": run.sh(f"git log --oneline {run.base}..HEAD").stdout or "(nessun commit)\n",
            # Il nome della skill direbbe al valutatore quale run la usa.
            "actions": [describe(call) for call in run.calls if call["name"] != "Skill"],
        })
    random.seed(7)
    random.shuffle(items)
    key = {}
    parts = ["# Pacchetto cieco\n"]
    for number, item in enumerate(items, start=1):
        run_id = f"R{number:02d}"
        key[run_id] = item["path"]
        parts.append(f"\n\n========== {run_id} (caso: {item['case']}) ==========\n")
        parts.append(f"## Richiesta dell'utente\n{item['prompt']}\n")
        parts.append("## Asserzioni da giudicare\n" + "\n".join(f"- #{i}: {t}" for i, t in item["judged"].items()))
        parts.append("\n## Azioni dell'agente, in ordine\n" + "\n".join(item["actions"]))
        parts.append(f"\n## Diff finale del repo dal punto di partenza\n```diff\n{item['diff'] or '(nessuna modifica)'}\n```\n"
                     f"Commit fatti dalla sessione:\n{item['untracked']}")
        if item["extra"]:
            parts.append(f"\n## Fuori dal repo\n{item['extra']}\n")
        parts.append(f"\n## Messaggio finale all'utente\n{item['final']}")
    # I percorsi assoluti dicono with_skill o without_skill: restano solo quelli dentro il repo.
    bundle = re.sub(r"\S*/outputs/repo/?", "repo/", "\n".join(parts))
    bundle = re.sub(r"/private/tmp/\S*|\S*dido-goal-workspace\S*|\S*dido-evals\S*", "<tmp>", bundle)
    (blind / "bundle.md").write_text(bundle)
    (blind / "key.json").write_text(json.dumps(key, indent=2))
    print(f"{len(items)} run nel pacchetto: {blind / 'bundle.md'}")

if mode == "merge":
    blind = iteration / "blind"
    key_file, verdicts_file = blind / "key.json", blind / "verdicts.json"
    path_to_id = {path: run_id for run_id, path in json.loads(key_file.read_text()).items()} if key_file.exists() else {}
    verdicts = json.loads(verdicts_file.read_text()) if verdicts_file.exists() else {}
    table = {}
    for run, config in runs():
        partial = json.loads((run.path / "partial-grading.json").read_text())
        run_id = path_to_id.get(str(run.path.relative_to(iteration)))
        expectations = []
        for index, text in enumerate(run.meta["assertions"], start=1):
            if str(index) in partial:
                expectations.append(partial[str(index)])
            else:
                verdict = verdicts.get(run_id, {}).get(str(index), {"passed": False, "evidence": "nessun giudizio"})
                expectations.append({"text": text, "passed": verdict["passed"], "evidence": verdict["evidence"]})
        passed = sum(1 for expectation in expectations if expectation["passed"])
        timing = json.loads((run.path / "timing.json").read_text())
        (run.path / "grading.json").write_text(json.dumps({
            "expectations": expectations,
            "summary": {"passed": passed, "failed": len(expectations) - passed, "total": len(expectations),
                        "pass_rate": round(passed / len(expectations), 2)},
            "execution_metrics": {"tool_calls": run.metrics["tool_calls"],
                                  "total_tool_calls": run.metrics["total_tool_calls"],
                                  "output_chars": len(run.final)},
            "timing": {"executor_duration_seconds": timing["total_duration_seconds"],
                       "total_duration_seconds": timing["total_duration_seconds"]},
        }, indent=2, ensure_ascii=False) + "\n")
        print(f"{run.path.relative_to(iteration)}: {passed}/{len(expectations)}")
        entry = table.setdefault((run.skill, run.case, config),
                                 {"runs": 0, "passes": {}, "seconds": [], "cost": [], "lines": [], "outside": []})
        entry["runs"] += 1
        scope_file = run.path / "scope.json"
        scope = json.loads(scope_file.read_text()) if scope_file.exists() else run.scope()
        entry["lines"].append(scope["lines"])
        if scope["outside_lines"] is not None:
            entry["outside"].append((len(scope["outside_files"]), scope["outside_lines"]))
        entry["seconds"].append(timing["total_duration_seconds"])
        entry["cost"].append(timing.get("total_cost_usd") or 0)
        for index, expectation in enumerate(expectations, start=1):
            entry["passes"][index] = entry["passes"].get(index, 0) + int(expectation["passed"])
    lines = ["# Riepilogo\n", "| Skill | Caso | Config | Asserzioni (passate su run) | Tempo medio | Costo medio "
             "| Righe cambiate | Fuori perimetro (file, righe) |", "|---|---|---|---|---|---|---|---|"]
    for (skill, case_name, config), entry in sorted(table.items()):
        passes = " · ".join(f"#{index} {count}/{entry['runs']}" for index, count in sorted(entry["passes"].items()))
        outside = (f"{mean(files for files, _ in entry['outside']):.1f}, {mean(count for _, count in entry['outside']):.0f}"
                   if entry["outside"] else "n.d.")
        lines.append(f"| {skill} | {case_name} | {config} | {passes} | {mean(entry['seconds']):.0f} s "
                     f"| {mean(entry['cost']):.2f} $ | {mean(entry['lines']):.0f} | {outside} |")
    (iteration / "summary.md").write_text("\n".join(lines) + "\n")
    print("\n".join(lines))
