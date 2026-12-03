# dido-skills
AI skills for coding conventions and full repo analysis, writing documentation, guides, structured project content, and developer-facing resources.

Install with the [skills CLI](https://github.com/vercel-labs/skills):

```bash
npx skills add DidoMarchet/dido-skills --skill <name>   # current project, never with -g
npx skills update <name>                                 # pull the latest version
```

What every `dido-*` skill does, in short (Italian): [OVERVIEW.md](OVERVIEW.md).

The third-party skills used to work on this repo are in `skills-lock.json`. Update them with `npm run ai:update`.

A skill loads only when the task matches it. The writing rules and code preferences that apply everywhere, chat replies included, are in [claude/CLAUDE.md](claude/CLAUDE.md). On a new machine, add them once to your user-level `CLAUDE.md`:

```bash
mkdir -p ~/.claude && curl -fsSL https://raw.githubusercontent.com/DidoMarchet/dido-skills/main/claude/CLAUDE.md >> ~/.claude/CLAUDE.md
```
