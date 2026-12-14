# dido-skills
AI skills for coding conventions and full repo analysis, writing documentation, guides, structured project content, and developer-facing resources.

In Claude Code, install them as a plugin, once per machine. It works in every project:

```bash
claude plugin marketplace add DidoMarchet/dido-skills
claude plugin install dido@dido-skills
```

Then turn on auto-update once: `/plugin`, **Marketplaces**, `dido-skills`. Without it, `claude plugin update dido@dido-skills` pulls the latest version. The skills are named `dido:<name>` (`dido:dido-code-style`), and the release command is `/dido:dido-release`. To try a branch, start a session with `claude --plugin-dir <path to this repo>`: it replaces the installed plugin in that session.

Without the plugin, or for other agents, use the [skills CLI](https://github.com/vercel-labs/skills):

```bash
npx skills add DidoMarchet/dido-skills --skill '*' -g -a codex
npx skills update -g
```

What every `dido-*` skill does, in short (Italian): [OVERVIEW.md](OVERVIEW.md).

The third-party skills used to work on this repo are in `skills-lock.json`. Update them with `npx skills update -p`.

A skill loads only when the task matches it. The writing rules and code preferences that apply everywhere, chat replies included, are in [claude/CLAUDE.md](claude/CLAUDE.md). On a new machine, add them once to your user-level `CLAUDE.md`:

```bash
mkdir -p ~/.claude && curl -fsSL https://raw.githubusercontent.com/DidoMarchet/dido-skills/main/claude/CLAUDE.md >> ~/.claude/CLAUDE.md
```
