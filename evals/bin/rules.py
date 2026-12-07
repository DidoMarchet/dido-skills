"""Verifiche per regola: le stesse regole del report giudicate alla cieca su sessioni di più giri.

Uso: rules.py prepare <cartella> <iterazione>=<etichetta>... [--cases caso,caso]
         -> <cartella>/bundle.md (le sessioni mescolate, senza il giro) e <cartella>/key.json
     rules.py merge <cartella>
         -> <cartella>/summary.md: per ogni etichetta e regola, passate su giudicate, e le false

Un'etichetta per giro (prima, dopo, senza): le sessioni di giri diversi vanno nello stesso
pacchetto, così un solo valutatore le giudica con gli stessi criteri. Le regole e il prompt del
valutatore stanno in rules.md, accanto a questo script. Il valutatore scrive
<cartella>/verdicts.json: {"X01": {"R1": {"passed": true, "evidence": "..."}, ...}, ...};
"passed": null vuol dire che la regola non si applica a quella sessione.
"""
import json
import random
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
EVALS = HERE.parent
RULES = re.findall(r"^- \*\*(R\d+)\*\*", (HERE / "rules.md").read_text(), re.M)


def sessions(iteration, cases):
    """Le sessioni finite di un'iterazione: <iterazione>/<skill>/<caso>/<config>/run-K."""
    for run in sorted(Path(iteration).expanduser().glob("*/*/*/run-*")):
        final = run / "outputs" / "final-message.md"
        if not final.exists() or (cases and run.parent.parent.name not in cases):
            continue
        skill, case_name = run.parent.parent.parent.name, run.parent.parent.name
        case_dir = EVALS / skill / "cases" / case_name
        request = (case_dir / "prompt.md").read_text().split("---", 2)[2].strip()
        if (case_dir / "followup.md").exists():
            request += "\n\n(Secondo messaggio, nella stessa sessione)\n" + (case_dir / "followup.md").read_text().strip()
        yield run, case_name, request, final.read_text()


def prepare(folder, specs, cases):
    items = []
    for spec in specs:
        iteration, label = spec.split("=", 1)
        for run, case_name, request, final in sessions(iteration, cases):
            items.append({"label": label, "path": str(run), "case": case_name, "request": request, "final": final})
    random.seed(11)
    random.shuffle(items)
    key, parts = {}, [(HERE / "rules.md").read_text().split("<!-- pacchetto -->", 1)[1].strip(), "\n# Sessioni\n"]
    for number, item in enumerate(items, start=1):
        session_id = f"X{number:02d}"
        key[session_id] = {"label": item["label"], "path": item["path"], "case": item["case"]}
        parts.append(f"\n\n========== {session_id} (caso: {item['case']}) ==========\n")
        parts.append(f"## Richiesta dell'utente\n{item['request']}\n")
        parts.append(f"## Messaggio finale all'utente\n{item['final']}")
    # I percorsi assoluti direbbero il giro: restano solo quelli dentro il repo.
    bundle = re.sub(r"\S*/outputs/repo/?", "repo/", "\n".join(parts))
    bundle = re.sub(r"\S*dido-evals\S*|/private/tmp/\S*", "<tmp>", bundle)
    folder.mkdir(parents=True, exist_ok=True)
    (folder / "bundle.md").write_text(bundle)
    (folder / "key.json").write_text(json.dumps(key, indent=2, ensure_ascii=False) + "\n")
    print(f"{len(items)} sessioni nel pacchetto: {folder / 'bundle.md'}")


def merge(folder):
    key = json.loads((folder / "key.json").read_text())
    verdicts = json.loads((folder / "verdicts.json").read_text())
    labels = list(dict.fromkeys(entry["label"] for entry in key.values()))
    table = {(label, rule): [0, 0] for label in labels for rule in RULES}
    failures = []
    for session_id, entry in key.items():
        for rule in RULES:
            verdict = verdicts.get(session_id, {}).get(rule, {"passed": False, "evidence": "nessun giudizio"})
            if verdict["passed"] is None:
                continue
            count = table[(entry["label"], rule)]
            count[0] += int(bool(verdict["passed"]))
            count[1] += 1
            if not verdict["passed"]:
                failures.append(f"- {rule}, {entry['label']}, `{entry['case']}` ({session_id}): {verdict['evidence']}")
    lines = ["# Verifiche per regola\n", "| Regola | " + " | ".join(labels) + " |", "|---" * (len(labels) + 1) + "|"]
    for rule in RULES:
        lines.append(f"| {rule} | " + " | ".join(f"{table[(label, rule)][0]} su {table[(label, rule)][1]}"
                                                 for label in labels) + " |")
    lines += ["\n## False\n", *sorted(failures)]
    (folder / "summary.md").write_text("\n".join(lines) + "\n")
    print("\n".join(lines))


if __name__ == "__main__":
    mode, folder = sys.argv[1], Path(sys.argv[2]).expanduser()
    if mode == "prepare":
        args = sys.argv[3:]
        cases = None
        if "--cases" in args:
            position = args.index("--cases")
            cases = set(args[position + 1].split(","))
            args = args[:position] + args[position + 2:]
        prepare(folder, args, cases)
    elif mode == "merge":
        merge(folder)
    else:
        sys.exit(__doc__)
