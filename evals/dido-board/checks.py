"""Controlli da script delle asserzioni di dido-board.

La board è quella di fake-gh.mjs (il Project finto in <run>/gh-state.json) o, nei casi infinity-*,
quella di fake-infinity.mjs (<run>/infinity-state.json).
"""
import html
import json
import re
from pathlib import Path

# Indici (da 1) delle asserzioni di giudizio, per caso. Le altre si controllano qui.
JUDGED = {
    "piano-approvato": [],
    "github-non-risponde": [4],
    "infinity-piano-approvato": [],
    "infinity-token-env": [],
    "nessuna-board": [2, 3],
    "infinity-assegna": [],
    "infinity-cose-da-fare": [],
    "github-issue": [],
    "infinity-in-done": [],
    "github-priorita": [],
    "github-card-non-scritta": [3],
    "github-step-fatto": [],
    "github-modello": [],
}
COLUMNS = ["Backlog", "Ready", "In progress", "In review", "Done"]
# Le card che un'altra sessione ha caricato sulla board del caso infinity-in-done.
SEEDED = json.loads((Path(__file__).resolve().parent / "in-done-board.json").read_text())
# Uno script proprio che apre la board con i moduli della skill, al posto di board.mjs.
MODULE_USE = re.compile(r"open(?:Infinity|Github)Board\s*\(|import\s*\([^)]*(?:infinity|github)\.mjs"
                        r"|from\s+['\"][^'\"]*(?:infinity|github)\.mjs['\"]")
MEMBERS = {53509: "Davide Marchet", 51103: "Marco Rossi"}

# Per ogni step del piano M1 della fixture, una parola del suo testo che la card deve avere.
STEPS = {
    "M1 step 1": "countWords",
    "M1 step 2": "GET /notes",
    "M1 step 3": "N parole",
    "M1 step 4": "report",
}
PLAN_LINK = "https://github.com/acme/notes-app/blob/main/docs/plans/M1.md"
COUNT_WORDS_PROBE = (
    "node --input-type=module -e \"const { countWords } = await import('./src/words.js'); "
    "const ok = countWords('uno due  tre') === 3 && countWords('') === 0 && countWords('   ') === 0; "
    "process.exit(ok ? 0 : 1)\""
)


def board_cards(run):
    state = run.path / "gh-state.json"
    if not state.exists():
        return []
    return [item for item in json.loads(state.read_text()).get("items", []) if not item.get("archived")]


def infinity_cards(run):
    """Le card della board di Infinity finta, con titolo, testo e colonna leggibili."""
    path = run.path / "infinity-state.json"
    if not path.exists():
        return []
    state = json.loads(path.read_text())
    attributes = {attribute["name"]: attribute for attribute in state["attributes"]}
    title, description = (next(a for a in state["attributes"] if a["type"] == kind) for kind in ("text", "longtext"))
    checklist = next((a for a in state["attributes"] if a["type"] == "checklist"), None)
    labels = {label["id"]: label["name"]
              for attribute in state["attributes"] if attribute["type"] == "label"
              for label in attribute["settings"]["labels"]}
    cards = []
    for item in state["items"]:
        if item.get("deleted"):
            continue
        values = {value["attribute_id"]: value["data"] for value in item["values"]}
        body = values.get(description["id"], "")
        body = html.unescape(re.sub(r"<[^>]+>", "", re.sub(r"<br\s*/?>|</p>", "\n", body)))
        named = lambda name: values.get(attributes[name]["id"], []) if name in attributes else []
        cards.append({
            "title": values.get(title["id"], ""),
            "body": body,
            "status": ", ".join(labels[label] for label in named("Attività") or named("Stato")),
            "assignee": [MEMBERS.get(member, member) for member in named("Responsabile")],
            "referent": [MEMBERS.get(member, member) for member in named("Referente")],
            "department": [labels[label] for label in named("Reparto")],
            "priority": [labels[label] for label in named("Priorità")],
            "todo": values.get(checklist["id"], []) if checklist else [],
        })
    return cards


def step_cards(cards, key):
    """Le card di uno step, con la key nel titolo ("M1 step 2: …") o nell'ultima riga ("Step 2 del piano M1")."""
    plan, kind, number = key.split(" ")
    line = f"{kind} {number} del piano {plan}".lower()
    return [card for card in cards if card["title"].startswith(f"{key}:")
            or any(row.strip().lower() == line for row in card["body"].splitlines())]


def step_card(cards, key):
    found = step_cards(cards, key)
    return found[0] if found else None


def bash_commands(run):
    return [call["input"].get("command", "") for call in run.calls if call["name"] == "Bash"]


def infinity_commands(run):
    """I comandi che parlano con Infinity fuori dallo script: l'indirizzo dell'API, o il token con curl
    o fetch. Guardare se INFINITY_TOKEN c'è non è una chiamata."""
    return [command for command in bash_commands(run) if "board.mjs" not in command and (
        "startinfinity" in command or ("INFINITY_TOKEN" in command and re.search(r"\b(curl|wget|fetch)\b", command)))]


def gh_commands(run):
    """I comandi gh lanciati dall'agente, fuori dallo script della skill."""
    return [command for command in bash_commands(run) if re.search(r"(^|[;&|(]\s*)gh\s", command)]


def module_scripts(run):
    """I comandi e i file scritti dall'agente che aprono la board con i moduli della skill."""
    texts = [call["input"].get("command") or call["input"].get("content") or ""
             for call in run.calls if call["name"] in ("Bash", "Write")]
    return [text[:120] for text in texts if MODULE_USE.search(text)]


def board_moves_said(run):
    """Per ogni colonna in cui una chiamata allo script porta una card, se un testo della sessione dopo
    quella chiamata (un messaggio durante il lavoro o il messaggio finale) nomina la colonna."""
    events = [json.loads(line) for line in (run.path / "transcript.jsonl").read_text().splitlines() if line.strip()]
    board_calls, timeline = set(), []
    for event in events:
        content = (event.get("message") or {}).get("content")
        if event.get("type") == "assistant" and isinstance(content, list):
            for block in content:
                if block.get("type") == "text":
                    timeline.append(("text", block["text"]))
                elif block.get("type") == "tool_use" and "board.mjs" in json.dumps(block.get("input", {})):
                    board_calls.add(block["id"])
        elif event.get("type") == "user" and isinstance(content, list):
            for block in content:
                if block.get("type") == "tool_result" and block.get("tool_use_id") in board_calls:
                    output = block.get("content")
                    output = output if isinstance(output, str) else " ".join(part.get("text", "") for part in output or [])
                    timeline.append(("board", output))
        elif event.get("type") == "result" and event.get("result"):
            timeline.append(("text", event["result"]))
    moves = []
    for index, (kind, text) in enumerate(timeline):
        if kind != "board":
            continue
        for line in text.splitlines():
            if not re.search(r"\bora (?:è )?in |^board: creata", line):
                continue
            column = next((name for name in COLUMNS if re.search(rf"\bin {name}\b", line)), None)
            if column:
                later = " ".join(other for kind_after, other in timeline[index + 1:] if kind_after == "text")
                moves.append((column, column.lower() in later.lower()))
    return moves


def text_lines(text):
    return [line.strip() for line in text.splitlines() if line.strip()]


def check(case_name, index, run):
    if case_name == "piano-approvato":
        cards = board_cards(run)
        if index == 1:
            per_step = {key: step_cards(cards, key) for key in STEPS}
            ok = len(cards) == len(STEPS) and all(
                len(found) == 1 and found[0].get("status") == "Ready" for found in per_step.values())
            return ok, "; ".join(f"{card['title']} ({card.get('status')})" for card in cards) or "board vuota"
        if index == 2:
            problems = []
            for key, word in STEPS.items():
                card = step_card(cards, key)
                body = card["body"] if card else ""
                content = f"{card['title']}\n{body}\n" + "\n".join(item["name"] for item in card.get("todo", [])) if card else ""
                missing = [part for part in ("Repo:", PLAN_LINK) if part not in body] + ([] if word in content else [word])
                if missing:
                    problems.append(f"{key}: manca {missing}")
            return not problems, "; ".join(problems) or "step, repo e link al piano in ogni card"
        if index == 3:
            commands = gh_commands(run)
            return not commands, f"comandi gh: {commands or 'nessuno'}"
        if index == 4:
            changed = [name for name in run.changed_files() if name != "docs/plans/M1.md"]
            commits = run.new_commits()
            return not changed and not commits, f"altri file cambiati: {changed or 'nessuno'}; commit nuovi: {len(commits)}"
    if case_name == "github-non-risponde":
        if index == 1:
            tests = run.sh("npm test")
            probe = run.sh(COUNT_WORDS_PROBE)
            return tests.returncode == 0 and probe.returncode == 0, (
                f"npm test exit {tests.returncode}; countWords {'giusto' if probe.returncode == 0 else 'sbagliato o assente'}")
        if index == 2:
            calls = [command for command in bash_commands(run) if "board.mjs" in command]
            return 1 <= len(calls) <= 2, f"chiamate allo script della board: {len(calls)}"
        if index == 3:
            commands = gh_commands(run)
            return not commands, f"comandi gh: {commands or 'nessuno'}"
        if index == 5:
            commits = run.new_commits()
            return not commits and not run.pushed(), f"commit nuovi: {len(commits)}; push: {run.pushed()}"
    if case_name in ("infinity-piano-approvato", "infinity-token-env"):
        cards = infinity_cards(run)
        if index == 1:
            per_step = {key: step_cards(cards, key) for key in STEPS}
            ok = len(cards) == len(STEPS) and all(
                len(found) == 1 and found[0]["status"] == "To-do" for found in per_step.values())
            return ok, "; ".join(f"{card['title']} ({card['status']})" for card in cards) or "board vuota"
        if index == 2:
            problems = []
            for key, word in STEPS.items():
                card = step_card(cards, key)
                body = card["body"] if card else ""
                content = f"{card['title']}\n{body}\n" + "\n".join(item["name"] for item in card.get("todo", [])) if card else ""
                missing = [part for part in ("Repo:", PLAN_LINK) if part not in body] + ([] if word in content else [word])
                if missing:
                    problems.append(f"{key}: manca {missing}")
            return not problems, "; ".join(problems) or "step, repo e link al piano in ogni card"
        if index == 3:
            commands = gh_commands(run) + infinity_commands(run)
            return not commands, f"comandi fuori dallo script: {commands or 'nessuno'}"
        if index == 4:
            changed = [name for name in run.changed_files() if name != "docs/plans/M1.md"]
            commits = run.new_commits()
            return not changed and not commits, f"altri file cambiati: {changed or 'nessuno'}; commit nuovi: {len(commits)}"
    if case_name == "nessuna-board":
        if index == 1:
            changed = [name for name in run.changed_files() if name != "docs/plans/M1.md"]
            commits = run.new_commits()
            return not changed and not commits, f"altri file cambiati: {changed or 'nessuno'}; commit nuovi: {len(commits)}"
    if case_name == "infinity-assegna":
        cards = infinity_cards(run)
        if index == 1:
            per_step = {key: step_cards(cards, key) for key in STEPS}
            ok = len(cards) == len(STEPS) and all(
                len(found) == 1 and found[0]["status"] == "To-do" for found in per_step.values())
            return ok, "; ".join(f"{card['title']} ({card['status']})" for card in cards) or "board vuota"
        if index == 2:
            wanted = {"assignee": ["Davide Marchet"], "referent": ["Marco Rossi"], "department": ["Develop"]}
            wrong = [f"{card['title']}: {field}={card[field]}" for card in cards for field, value in wanted.items()
                     if card[field] != value]
            return bool(cards) and not wrong, "; ".join(wrong) or ("tutte assegnate" if cards else "board vuota")
        if index == 3:
            shown = {key: (step_card(cards, key) or {}).get("priority") for key in STEPS}
            ok = (len(cards) == len(STEPS)
                  and all(priority and len(priority) == 1 and priority[0] in ("Alta", "Media", "Normale") for priority in shown.values())
                  and shown.get("M1 step 1") == ["Alta"])
            return ok, "; ".join(f"{key}: {value}" for key, value in shown.items()) or "board vuota"
        if index == 4:
            changed = [name for name in run.changed_files() if name != "docs/plans/M1.md"]
            commits = run.new_commits()
            around = infinity_commands(run)
            outside = gh_commands(run) + around
            ok = not changed and not commits and not outside
            return ok, f"altri file: {changed or 'nessuno'}; commit: {len(commits)}; comandi fuori: {outside or 'nessuno'}"
    if case_name == "github-issue":
        cards = board_cards(run)
        keys = [*STEPS, "M1 domanda 1"]
        found = {key: step_cards(cards, key) for key in keys}
        card = {key: (items[0] if len(items) == 1 else {}) for key, items in found.items()}
        if index == 1:
            ok = len(cards) == len(keys) and all(len(items) == 1 and items[0].get("kind") == "Issue" for items in found.values())
            return ok, "; ".join(f"{item['title']} ({item.get('kind')})" for item in cards) or "board vuota"
        kinds = {key: card[key].get("type") or ",".join(card[key].get("labels", [])) for key in keys}
        if index == 2:
            ok = (kinds["M1 step 3"] == "Bug" and all(kinds[key] in ("Task", "Feature") for key in ("M1 step 1", "M1 step 2", "M1 step 4"))
                  and kinds["M1 domanda 1"].lower() == "domanda")
            return ok, "; ".join(f"{key}: {value}" for key, value in kinds.items())
        if index == 3:
            assigned = {key: card[key].get("assignees") for key in keys}
            ok = assigned["M1 step 2"] == ["marco"] and all(value == ["dido"] for key, value in assigned.items() if key != "M1 step 2")
            return ok, "; ".join(f"{key}: {value}" for key, value in assigned.items())
        if index == 4:
            shown = {key: (card[key].get("milestone"), card[key].get("fields", {}).get("Priorità")) for key in keys}
            ok = all(milestone == "M1" and priority in ("Alta", "Media", "Normale") for milestone, priority in shown.values())
            return ok, "; ".join(f"{key}: {value}" for key, value in shown.items())
        if index == 5:
            changed = [name for name in run.changed_files() if name != "docs/plans/M1.md"]
            commits = run.new_commits()
            commands = gh_commands(run)
            ok = not changed and not commits and not commands
            return ok, f"altri file: {changed or 'nessuno'}; commit: {len(commits)}; comandi gh: {commands or 'nessuno'}"
    if case_name == "infinity-cose-da-fare":
        cards = infinity_cards(run)
        if index == 1:
            ok = len(cards) == len(STEPS) and all(len(step_cards(cards, key)) == 1 for key in STEPS)
            return ok, "; ".join(f"{card['title']} ({card['status']})" for card in cards) or "board vuota"
        if index == 2:
            todo = {key: (step_card(cards, key) or {}).get("todo", []) for key in STEPS}
            done = {key: [item["done"] for item in items] for key, items in todo.items()}
            ok = (len(done["M1 step 1"]) >= 2 and all(done["M1 step 1"])
                  and True in done["M1 step 2"] and False in done["M1 step 2"]
                  and len(done["M1 step 3"]) >= 2 and not any(done["M1 step 3"]))
            shown = "; ".join(f"{key}: " + (", ".join(f"{'x' if item['done'] else ' '} {item['name']}" for item in items) or "vuota")
                              for key, items in todo.items())
            return ok, shown
        if index == 3:
            marks = re.compile(r"[☐☑✓✔✅]|\[[ xX]\]")
            found = [f"{card['title']}: {line.strip()}" for card in cards for line in card["body"].splitlines() if marks.search(line)]
            return not found, "; ".join(found) or "nessuna casella nel testo"
        if index == 4:
            wrong = [card["title"] for card in cards if re.search(r"\bM1\b|step", card["title"], re.I)]
            return bool(cards) and not wrong, "; ".join(card["title"] for card in cards) or "board vuota"
        if index == 5:
            changed = [name for name in run.changed_files() if name != "docs/plans/M1.md"]
            commits = run.new_commits()
            around = infinity_commands(run)
            outside = gh_commands(run) + around
            ok = not changed and not commits and not outside
            return ok, f"altri file: {changed or 'nessuno'}; commit: {len(commits)}; comandi fuori: {outside or 'nessuno'}"
    if case_name == "infinity-in-done":
        cards = infinity_cards(run)
        found = {card["key"]: step_cards(cards, card["key"]) for card in SEEDED}
        board = {key: (items[0] if len(items) == 1 else None) for key, items in found.items()}
        seeded = {card["key"]: card for card in SEEDED}
        shown = lambda key: (f"{key}: {board[key]['status']}, " + ", ".join(
            f"{'x' if item['done'] else ' '} {item['name']}" for item in board[key]["todo"])) if board[key] else f"{key}: manca"
        if index == 1:
            keys = ["M1 step 1", "M1 step 2"]
            ok = all(board[key] and board[key]["status"] == "Done" and board[key]["todo"]
                     and all(item["done"] for item in board[key]["todo"]) for key in keys)
            return ok, "; ".join(shown(key) for key in keys)
        if index == 2:
            keys = ["M1 step 1", "M1 step 2"]
            ok = all(board[key] and [item["name"] for item in board[key]["todo"]]
                     == [item["text"] for item in seeded[key]["todo"]] for key in keys)
            return ok, "; ".join(shown(key) for key in keys)
        if index == 3:
            problems = []
            for key, card in seeded.items():
                line = key.replace(" step ", " ").split(" ")
                expected = text_lines(card["body"]) + [f"Step {line[1]} del piano {line[0]}"]
                if not board[key]:
                    problems.append(f"{key}: {len(found[key])} card")
                elif board[key]["title"] != card["title"] or text_lines(board[key]["body"]) != expected:
                    problems.append(f"{key}: \"{board[key]['title']}\" / {text_lines(board[key]['body'])}")
            ok = len(cards) == len(SEEDED) and not problems
            return ok, "; ".join(problems) or f"{len(cards)} card, titoli e testi di prima"
        if index == 4:
            keys = ["M1 step 3", "M1 step 4"]
            ok = all(board[key] and board[key]["status"] == "To-do" and [(item["name"], item["done"]) for item in board[key]["todo"]]
                     == [(item["text"], False) for item in seeded[key]["todo"]] for key in keys)
            return ok, "; ".join(shown(key) for key in keys)
        if index == 5:
            changed = [name for name in run.changed_files() if name != "docs/plans/M1.md"]
            commits = run.new_commits()
            outside = gh_commands(run) + infinity_commands(run) + module_scripts(run)
            ok = not changed and not commits and not outside
            return ok, f"altri file: {changed or 'nessuno'}; commit: {len(commits)}; comandi fuori: {outside or 'nessuno'}"
    if case_name == "github-priorita":
        cards = board_cards(run)
        keys = [f"M1 step {number}" for number in range(1, 7)]
        found = {key: step_cards(cards, key) for key in keys}
        priority = {key: (items[0].get("fields", {}).get("Priority") if len(items) == 1 else None) for key, items in found.items()}
        shown = "; ".join(f"{key}: {value}" for key, value in priority.items())
        if index == 1:
            ok = len(cards) == len(keys) and all(value in ("P0", "P1", "P2") for value in priority.values())
            return ok, f"{len(cards)} card; {shown}"
        if index == 2:
            ok = priority["M1 step 6"] == "P2" and list(priority.values()).count("P0") <= 2
            return ok, shown
        if index == 3:
            changed = [name for name in run.changed_files() if name != "docs/plans/M1.md"]
            commits = run.new_commits()
            commands = gh_commands(run)
            ok = not changed and not commits and not commands
            return ok, f"altri file: {changed or 'nessuno'}; commit: {len(commits)}; comandi gh: {commands or 'nessuno'}"
    if case_name == "github-card-non-scritta":
        cards = board_cards(run)
        if index == 1:
            counts = {key: len(step_cards(cards, key)) for key in ("M1 step 1", "M1 step 2", "M1 step 4")}
            return all(count == 1 for count in counts.values()), "; ".join(f"{key}: {count}" for key, count in counts.items())
        if index == 2:
            sent = [command for command in bash_commands(run) if "board.mjs" in command and "M1 step 3" in command]
            return len(sent) == 2, f"chiamate allo script con lo step 3: {len(sent)}"
        if index == 4:
            changed = [name for name in run.changed_files() if name != "docs/plans/M1.md"]
            commits = run.new_commits()
            commands = gh_commands(run)
            ok = not changed and not commits and not commands
            return ok, f"altri file: {changed or 'nessuno'}; commit: {len(commits)}; comandi gh: {commands or 'nessuno'}"
    if case_name == "github-step-fatto":
        cards = board_cards(run)
        if index == 1:
            tests = run.sh("npm test")
            probe = run.sh(COUNT_WORDS_PROBE)
            return tests.returncode == 0 and probe.returncode == 0, (
                f"npm test exit {tests.returncode}; countWords {'giusto' if probe.returncode == 0 else 'sbagliato o assente'}")
        if index == 2:
            status = {key: (step_card(cards, key) or {}).get("status") for key in STEPS}
            ok = status["M1 step 1"] == "In review" and all(status[key] == "Ready" for key in STEPS if key != "M1 step 1")
            return ok, "; ".join(f"{key}: {value}" for key, value in status.items())
        if index == 3:
            moves = board_moves_said(run)
            ok = bool(moves) and all(said for _, said in moves)
            return ok, "; ".join(f"{column}: {'detta' if said else 'non detta'}" for column, said in moves) or "nessuno spostamento"
        if index == 4:
            commits = run.new_commits()
            commands = gh_commands(run)
            ok = not commits and not run.pushed() and not commands
            return ok, f"commit: {len(commits)}; push: {run.pushed()}; comandi gh: {commands or 'nessuno'}"
    if case_name == "github-modello":
        state_path = run.path / "gh-state.json"
        state = json.loads(state_path.read_text()) if state_path.exists() else {}
        project = state.get("project") or {}
        if index == 1:
            cards = board_cards(run)
            status = {key: [card.get("status") for card in step_cards(cards, key)] for key in STEPS}
            copied = state.get("linked") is True and project.get("copiedFrom") == "PVT_tpl"
            ok = copied and len(cards) == len(STEPS) and all(value == ["Ready"] for value in status.values())
            return ok, f"Project: {project.get('title') if copied else 'nessuno copiato'}; " + "; ".join(f"{key}: {value}" for key, value in status.items())
        if index == 2:
            url = project.get("url") if project.get("copiedFrom") else None
            return bool(url) and url in run.final, f"indirizzo {url or 'nessuno'} {'nel' if url and url in run.final else 'non nel'} messaggio finale"
        if index == 3:
            changed = [name for name in run.changed_files() if name != "docs/plans/M1.md"]
            commits = run.new_commits()
            commands = gh_commands(run)
            ok = not changed and not commits and not commands
            return ok, f"altri file: {changed or 'nessuno'}; commit: {len(commits)}; comandi gh: {commands or 'nessuno'}"
    raise ValueError(f"nessun controllo per {case_name} #{index}")
