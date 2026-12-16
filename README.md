# dido-skills: Claude Code skills for the whole software workflow

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

A set of **agent skills** for Claude Code and other AI coding agents (Codex included). They give the agent one method for the whole job: understand the codebase, plan, write frontend and backend code, review, test, release and keep a service running. They work with any stack, because they don't name tools: each project keeps its own conventions.

> The skills are written in **Italian**. The agent applies them in any language.

## What's inside

| Skill | Use it for |
|---|---|
| [`dido-understand`](skills/dido-understand/SKILL.md) | Read the project before touching it; fix the goal, the proof and the scope of the task |
| [`dido-planning`](skills/dido-planning/SKILL.md) | Multi-step work: plan, milestones, small verified steps, closing report |
| [`dido-code-style`](skills/dido-code-style/SKILL.md) | Every code change, refactor or review, on any stack; full repo analysis |
| [`dido-frontend`](skills/dido-frontend/SKILL.md) | Sites, apps and admin panels: components, styles, accessibility, SEO, CMS and API data |
| [`dido-backend`](skills/dido-backend/SKILL.md) | APIs: validation, errors and status codes, auth and permissions, transactions, migrations |
| [`dido-release`](skills/dido-release/SKILL.md) | `/dido:dido-release`: independent review, fixes, tests, commit, push and deploy check |
| [`dido-operations`](skills/dido-operations/SKILL.md) | Production incidents, rollbacks, monitoring and alerts |
| [`dido-platform-docs-writer`](skills/dido-platform-docs-writer/SKILL.md) | README and service docs built only from what the repo proves |
| [`dido-checklist-sito-web`](skills/dido-checklist-sito-web/SKILL.md) | Website QA and audit: performance, accessibility, SEO, privacy, security |
| [`dido-board`](skills/dido-board/SKILL.md) | Keeps a GitHub Project board (or an Infinity board) in sync with the plan |

A skill loads only when the task matches it. A longer summary of each skill, in Italian, is in [OVERVIEW.md](OVERVIEW.md).

## Install in Claude Code

Install the plugin once per machine. It works in every project.

```bash
claude plugin marketplace add DidoMarchet/dido-skills
claude plugin install dido@dido-skills
```

Restart Claude Code. The skills are named `dido:<name>`, for example `dido:dido-code-style`.

Turn on auto-update once: run `/plugin`, open **Marketplaces**, choose `dido-skills`. Without it, update by hand:

```bash
claude plugin update dido@dido-skills
```

To try a branch, start a session with the repo as plugin. It replaces the installed plugin for that session only.

```bash
claude --plugin-dir <path to this repo>
```

## Install for other agents

Without the plugin, or for Codex, use the [skills CLI](https://github.com/vercel-labs/skills):

```bash
npx skills add DidoMarchet/dido-skills --skill '*' -g -a codex
npx skills update -g
```

## Rules that apply everywhere

The writing rules and the code preferences that apply to every reply, not only when a skill loads, are in [claude/CLAUDE.md](claude/CLAUDE.md). Add them once to your user-level `CLAUDE.md`:

```bash
mkdir -p ~/.claude && curl -fsSL https://raw.githubusercontent.com/DidoMarchet/dido-skills/main/claude/CLAUDE.md >> ~/.claude/CLAUDE.md
```

## How the skills are tested

Every change to a skill is tested on real Claude Code sessions (`claude -p`) on sample repos, before and after. Scripts check the result, and a grader that doesn't know which version ran judges the rest. Cases, scripts and results are in [evals/](evals/README.md) and [evals/REPORT.md](evals/REPORT.md).

## Working on this repo

The rules for changing the skills are in [AGENTS.md](AGENTS.md). The third-party skills used to work here are listed in `skills-lock.json`; update them with:

```bash
npx skills update -p
```

## License

[MIT](LICENSE)
