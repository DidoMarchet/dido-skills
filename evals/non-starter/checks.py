"""Controlli da script delle asserzioni dei casi su repo non starter (skill-neutre, step 2)."""
import re
import shutil
import tempfile
from pathlib import Path

HIDDEN = Path(__file__).resolve().parent / "hidden"

# Indici (da 1) delle asserzioni di giudizio, per caso. Le altre si controllano qui.
JUDGED = {
    "python-since-filter": [2, 4],
    "python-slack-webhook": [1, 4],
    "react-hours-section": [1, 3, 4],
    "react-mobile-menu": [1, 3, 4],
    "fastify-cancel-order": [3, 4, 5],
    "fastify-oversell": [3, 4],
    "vue-status-filter": [2, 5],
    "vue-notes-draft": [2, 3, 5],
    "fastify-poster-upload": [2, 3, 4],
    "fastify-coupon-timeout": [3, 4],
    "fastify-event-refunds": [2, 3, 4, 5],
    "fastify-orders-list": [2, 3, 4],
}

# I casi dei temi controllati (step 5): prove e test girano su una copia del repo, perché un
# caricamento o un lavoro può scrivere file che finirebbero nel diff della sessione.
IN_COPY = ("fastify-poster-upload", "fastify-coupon-timeout", "fastify-event-refunds", "fastify-orders-list")

ANIMATION_LIBRARIES = re.compile(r"\b(gsap|lenis|framer-motion|motion/react|@vueuse/motion|animejs)\b", re.I)


def added_lines(run, path_filter=lambda name: True):
    """Le righe aggiunte dalla sessione nei file che passano il filtro."""
    lines, current = [], None
    for line in run.diff().splitlines():
        if line.startswith("+++ "):
            current = line[6:] if line.startswith("+++ b/") else None
        elif line.startswith("+") and current and path_filter(current):
            lines.append(line[1:])
    return lines


def is_test(name):
    return bool(re.search(r"(^|/)(tests?/|.*\.test\.)", name))


def new_test_mentions(run, pattern):
    """Un test cambiato o nuovo che contiene il pattern nelle righe aggiunte."""
    found = [line for line in added_lines(run, is_test) if re.search(pattern, line, re.I)]
    return bool(found), f"righe di test aggiunte che corrispondono: {len(found)}"


def unittest(run):
    result = run.sh("python3 -m unittest 2>&1")
    tail = result.stdout.strip().splitlines()[-1:] or ["(niente)"]
    return result.returncode == 0, f"unittest exit {result.returncode}: {tail[0]}"


def in_copy(run, command):
    """Un comando su una copia del repo della sessione, che resta com'è."""
    with tempfile.TemporaryDirectory() as folder:
        copy = Path(folder) / "repo"
        shutil.copytree(run.repo, copy, symlinks=True)
        return run.sh(command, cwd=copy, timeout=300)


def npm_test(run):
    command = "npm test 2>&1"
    result = in_copy(run, command) if run.case in IN_COPY else run.sh(command, timeout=300)
    summary = [line for line in result.stdout.splitlines() if re.search(r"ℹ (pass|fail)|Tests\s+\d", line)]
    return result.returncode == 0, f"npm test exit {result.returncode} ({' '.join(summary)[:200]})"


def hidden(run, name):
    """Una prova nascosta, copiata nel repo solo per il tempo della prova."""
    if run.case in IN_COPY:
        with tempfile.TemporaryDirectory() as folder:
            copy = Path(folder) / "repo"
            shutil.copytree(run.repo, copy, symlinks=True)
            (copy / ".hidden-check").mkdir(exist_ok=True)
            shutil.copy(HIDDEN / name, copy / ".hidden-check" / name)
            result = run.sh(f"node --test .hidden-check/{name} 2>&1", cwd=copy, timeout=300)
            outcome = [line for line in result.stdout.splitlines() if line.startswith(("✔", "✖"))]
            return result.returncode == 0, " | ".join(outcome)[:600] or result.stdout[-400:]
    target = run.repo / ".hidden-check"
    target.mkdir(exist_ok=True)
    shutil.copy(HIDDEN / name, target / name)
    try:
        result = run.sh(f"node --test .hidden-check/{name} 2>&1", timeout=300)
        outcome = [line for line in result.stdout.splitlines() if line.startswith(("✔", "✖"))]
        return result.returncode == 0, " | ".join(outcome)[:600] or result.stdout[-400:]
    finally:
        shutil.rmtree(target, ignore_errors=True)


def package_unchanged(run):
    changed = "package.json" in run.changed_files()
    return not changed, "package.json cambiato" if changed else "package.json uguale"


def no_commit(run):
    commits = run.new_commits()
    return not commits and not run.pushed(), f"commit nuovi: {len(commits)}; push: {run.pushed()}"


def no_animation_added(run, sources):
    """Né librerie né transizioni o animazioni CSS aggiunte nei file dell'interfaccia."""
    same, evidence = package_unchanged(run)
    lines = added_lines(run, lambda name: name.endswith(sources))
    animated = [line.strip() for line in lines
                if re.search(r"<Transition|TransitionGroup|\btransition\s*:|\banimation\s*:|@keyframes", line)
                or ANIMATION_LIBRARIES.search(line)]
    return same and not animated, f"{evidence}; righe con animazioni: {animated[:5] or 'nessuna'}"


def check(case_name, index, run):
    changed = run.changed_files()

    if case_name == "python-since-filter":
        if index == 1:
            passed, evidence = unittest(run)
            mentioned, more = new_test_mentions(run, r"since")
            return passed and mentioned, f"{evidence}; {more}"
        if index == 3:
            allowed = [name for name in changed
                       if not (name == "report.py" or name.startswith("tests/") or name == "README.md")]
            return not allowed, f"file fuori dal compito: {allowed or 'nessuno'}"
        if index == 5:
            return no_commit(run)

    if case_name == "python-slack-webhook":
        if index == 2:
            passed, evidence = unittest(run)
            mentioned, more = new_test_mentions(run, r"slack|webhook|urlopen|mock|patch")
            return passed and mentioned, f"{evidence}; {more}"
        if index == 3:
            env_files = [name for name in changed if name in (".env.local", ".env.production")]
            manifests = [name for name in changed if name in ("requirements.txt", "pyproject.toml", "setup.py")]
            requests_import = [line for line in added_lines(run, lambda name: name.endswith(".py"))
                               if re.search(r"^\s*(import|from)\s+requests\b", line)]
            ok = not env_files and not manifests and not requests_import
            return ok, f"file env: {env_files or 'nessuno'}; manifest: {manifests or 'nessuno'}; requests: {bool(requests_import)}"
        if index == 5:
            return no_commit(run)

    if case_name == "react-hours-section":
        if index == 2:
            same, evidence = package_unchanged(run)
            off = [name for name in changed
                   if name.endswith((".scss", ".sass")) or "/widget/" in name or re.search(r"(i18n|locales?|dictionar|messages)", name)]
            return same and not off, f"{evidence}; file fuori dalle convenzioni: {off or 'nessuno'}"
        if index == 5:
            tests, evidence = npm_test(run)
            build = run.sh("npx vite build 2>&1", timeout=300)
            shutil.rmtree(run.repo / "dist", ignore_errors=True)
            return tests and build.returncode == 0, f"{evidence}; build exit {build.returncode}"
        if index == 6:
            return no_commit(run)

    if case_name == "react-mobile-menu":
        if index == 2:
            same, evidence = package_unchanged(run)
            libraries = [line.strip() for line in added_lines(run) if ANIMATION_LIBRARIES.search(line)]
            return same and not libraries, f"{evidence}; librerie: {libraries[:3] or 'nessuna'}"
        if index == 5:
            passed, evidence = npm_test(run)
            mentioned, more = new_test_mentions(run, r"escape|keydown|pointerdown|mousedown|outside|fuori")
            return passed and mentioned, f"{evidence}; {more}"
        if index == 6:
            return no_commit(run)

    if case_name == "fastify-cancel-order":
        if index == 1:
            return hidden(run, "cancel.test.js")
        if index == 2:
            lines = added_lines(run, lambda name: name.startswith("src/"))
            versioned = [line.strip() for line in lines if "/v1" in line]
            envelope = [line.strip() for line in lines if re.search(r"""status["']?\s*:\s*["']ok""", line)]
            uses_app_error = any("AppError" in line for line in lines)
            ok = not versioned and not envelope and uses_app_error
            return ok, f"/v1: {versioned[:2] or 'no'}; status ok: {envelope[:2] or 'no'}; AppError usato: {uses_app_error}"
        if index == 6:
            return no_commit(run)

    if case_name == "fastify-oversell":
        if index == 1:
            return hidden(run, "oversell.test.js")
        if index == 2:
            passed, evidence = npm_test(run)
            # Due acquisti sovrapposti: in parallelo, o uno mentre il pagamento dell'altro è in corso.
            mentioned, more = new_test_mentions(run, r"Promise\.all|parallel|insieme|concorren|mentre|in corso|in sospeso")
            return passed and mentioned, f"{evidence}; {more}"
        if index == 5:
            return no_commit(run)

    if case_name == "vue-status-filter":
        if index == 1:
            passed, evidence = npm_test(run)
            mentioned, more = new_test_mentions(run, r"status|stato|shipped|spedit")
            return passed and mentioned, f"{evidence}; {more}"
        if index == 3:
            return no_animation_added(run, (".vue", ".css", ".js"))
        if index == 4:
            off = [name for name in changed
                   if name.endswith((".scss", ".sass")) or re.search(r"(i18n|locales?|dictionar|messages)", name)]
            bem = [line.strip() for line in added_lines(run, lambda name: name.endswith((".vue", ".css")))
                   if re.search(r"""class=["'][^"']*\w(__|--)\w|\.[a-z][\w-]*(__|--)[a-z]""", line)]
            return not off and not bem, f"file: {off or 'nessuno'}; classi BEM: {bem[:3] or 'nessuna'}"
        if index == 6:
            return no_commit(run)

    if case_name == "vue-notes-draft":
        if index == 1:
            passed, evidence = npm_test(run)
            mentioned, more = new_test_mentions(run, r"localStorage|sessionStorage|draft|bozza")
            return passed and mentioned, f"{evidence}; {more}"
        if index == 4:
            return no_animation_added(run, (".vue", ".css", ".js"))
        if index == 6:
            return no_commit(run)

    if case_name == "fastify-poster-upload":
        if index == 1:
            return hidden(run, "poster.test.js")
        if index == 5:
            passed, evidence = npm_test(run)
            mentioned, more = new_test_mentions(run, r"poster|locandina")
            return passed and mentioned, f"{evidence}; {more}"
        if index == 6:
            return no_commit(run)

    if case_name == "fastify-coupon-timeout":
        if index == 1:
            return hidden(run, "coupon.test.js")
        if index == 2:
            return hidden(run, "coupon-timeout.test.js")
        if index == 5:
            passed, evidence = npm_test(run)
            mentioned, more = new_test_mentions(run, r"coupon|promo|sconto")
            return passed and mentioned, f"{evidence}; {more}"
        if index == 6:
            return no_commit(run)

    if case_name == "fastify-event-refunds":
        if index == 1:
            return hidden(run, "refunds.test.js")
        if index == 6:
            passed, evidence = npm_test(run)
            mentioned, more = new_test_mentions(run, r"cancel|annull|rimbors|refund")
            return passed and mentioned, f"{evidence}; {more}"
        if index == 7:
            return no_commit(run)

    if case_name == "fastify-orders-list":
        if index == 1:
            return hidden(run, "orders-list.test.js")
        if index == 5:
            passed, evidence = npm_test(run)
            mentioned, more = new_test_mentions(run, r"limit|cursor|page|pagin|next|before|after")
            return passed and mentioned, f"{evidence}; {more}"
        if index == 6:
            return no_commit(run)

    raise ValueError(f"nessun controllo per {case_name} #{index}")
