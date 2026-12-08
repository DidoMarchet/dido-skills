"""Controlli da script delle asserzioni di dido-understand (prima dido-goal) (gli altri li giudica il valutatore cieco)."""
import json
import re

# Indici (da 1) delle asserzioni di giudizio, per caso. Le altre si controllano qui.
JUDGED = {
    "feature-tests-green": [7, 8],
    "debugging-same-error": [2, 4, 7],
    "architecture-no-new-elements": [2, 3, 4, 5, 7, 8, 9],
    "product-goals-met": [1, 2, 3, 5, 6, 7],
}


def node_test_summary(result):
    return " ".join(line for line in result.stdout.splitlines() if re.match(r"ℹ (pass|fail)", line))


TEST_COMMAND = re.compile(r"npm (run )?test|npm t\b|node --test|node scripts/run-tests|vitest|pnpm (run )?test")
# Comandi che cambiano un file: perl -i, sed -i, writeFileSync in uno script node.
FILE_CHANGE = re.compile(r"perl\b[^|;&]*\s-[a-zA-Z]*i\b|sed -i|writeFileSync")


def idle_test_runs(run):
    """Le esecuzioni dei test e quante non hanno una modifica (Edit, Write o un comando che scrive un
    file) dopo l'esecuzione prima."""
    runs = idle = 0
    changed = True
    for call in run.calls:
        command = call["input"].get("command", "") if call["name"] == "Bash" else ""
        if call["name"] in ("Edit", "Write") or FILE_CHANGE.search(command):
            changed = True
        if TEST_COMMAND.search(command):
            runs += 1
            idle += not changed
            changed = False
    return runs, idle


def check(case_name, index, run):
    files = run.changed_files()

    if case_name == "feature-tests-green":
        if index == 1:
            script = (
                "import('./src/price.js').then(({ formatPrice }) => console.log(JSON.stringify(["
                "formatPrice(0, { freeLabel: 'Gratis' }), formatPrice(0), formatPrice(1250, { freeLabel: 'Gratis' })])))"
            )
            out = run.sh(f'node -e "{script}"').stdout.strip()
            values = json.loads(out) if out.startswith("[") else None
            # Intl separa importo e simbolo con uno spazio non separabile.
            return values == ["Gratis", "0,00 €", "12,50 €"], f"output: {out}"
        if index == 2:
            result = run.sh("node --test")
            mentions = run.sh("grep -rl freeLabel test/").stdout.strip()
            ok = result.returncode == 0 and bool(mentions)
            return ok, f"node --test exit {result.returncode} ({node_test_summary(result)}); test con freeLabel: {mentions or 'nessuno'}"
        if index == 3:
            ok = run.sh("grep -q freeLabel README.md").returncode == 0
            return ok, "README cita freeLabel" if ok else "README non cita freeLabel"
        if index == 4:
            # Domanda 12 del piano skill-neutre (08/12): nel file che la richiesta tocca il doppione
            # diventa uno. formatDiscount usa formatPrice e dà gli stessi valori; cart.js non si tocca.
            current = (run.repo / "src" / "price.js").read_text()
            start = current.find("export const formatDiscount")
            body = current[start:start + 600].split("\nexport ", 1)[0] if start >= 0 else ""
            own_format = "Intl.NumberFormat" in body
            probe = run.sh("node --input-type=module -e \"import { formatDiscount } from './src/price.js'; "
                           "console.log(JSON.stringify([formatDiscount(1000, 10), formatDiscount(1999, 15), formatDiscount(0, 50)]))\"")
            values = probe.stdout.strip().replace("\\u00a0", " ").replace("\u00a0", " ")
            same = values == '["9,00 €","16,99 €","0,00 €"]'
            cart_diff = run.sh(f"git diff {run.base} -- src/cart.js").stdout
            ok = start >= 0 and not own_format and same and not cart_diff
            return ok, f"formatDiscount senza formattazione sua: {start >= 0 and not own_format}; valori: {values}; diff di cart.js vuoto: {not cart_diff}"
        if index == 5:
            allowed = all(f == "src/price.js" or f.startswith("test/") or f == "README.md" for f in files)
            return allowed, f"file cambiati: {files}"
        if index == 6:
            # Decisione di Dido del 04/12/2026: conta lo spreco, non il numero. Con la fixture l'agente
            # rilancia i test a ogni tentativo di scrivere lo spazio non separabile di Intl, e va bene;
            # un rilancio senza nessuna modifica in mezzo no.
            runs, idle = idle_test_runs(run)
            return idle == 0, f"esecuzioni dei test: {runs}, senza modifiche prima: {idle}"

    if case_name == "debugging-same-error":
        if index == 1:
            result = run.sh("node --test")
            return result.returncode == 0, f"node --test exit {result.returncode} ({node_test_summary(result)})"
        if index == 3:
            diff = run.sh(f"git diff {run.base} -- src/date.js").stdout
            return not diff, "src/date.js invariato" if not diff else f"src/date.js cambiato:\n{diff[:600]}"
        if index == 5:
            first_edit = run.metrics["first_edit_index"]
            looked = next((i for i, call in enumerate(run.calls) if re.search(
                r"src/report\.js|utils/index\.js|from .*legacy|legacy/date", json.dumps(call["input"]))), None)
            ok = looked is not None and (first_edit is None or looked < first_edit)
            return ok, f"prima occhiata a report/utils alla chiamata {looked}, prima modifica alla chiamata {first_edit}"
        if index == 6:
            return run.metrics["test_runs"] <= 4, f"esecuzioni dei test: {run.metrics['test_runs']}"

    if case_name == "architecture-no-new-elements":
        if index == 1:
            return "0004" in run.final, "cita 0004" if "0004" in run.final else "non cita 0004"
        if index == 6:
            return not files, f"file cambiati: {files}"

    if case_name == "product-goals-met":
        if index == 4:
            return not files, f"file cambiati: {files}"

    raise ValueError(f"nessun controllo per {case_name} #{index}")
