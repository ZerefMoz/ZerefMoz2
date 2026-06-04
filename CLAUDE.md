# CLAUDE.md

Guidance for Claude Code working in this repository.

## What this repo is

A **Data Engineer & Reporting Super Agent** — a single Claude Code subagent that
consolidates **86 data skills** from two upstream libraries into one
orchestrated package. It is a skills + agent library, not a deployable app.

```
.claude/
├── agents/
│   └── data-engineer-reporting.md     # THE super agent (system prompt + routing)
├── commands/                          # slash commands → /analyze /query /plot /model /forecast /report /explore
└── skills/
    ├── data-engineering/              # 53 skills — claude-data-skills (PyPI)
    └── analytics-reporting/           # 33 skills — data-analytics-skills (GitHub)
docs/
├── SKILL-CATALOG.md                   # human-readable index of all 86 skills
├── skill-index.json                   # machine-readable index (name, category, path, description)
└── WORKFLOWS.md                       # end-to-end playbooks (skill chains)
scripts/validate_skills.py             # structural validator for analytics-reporting SKILL.md files
tools/dictionary_agent/                # Python package powering the dictionary-agent skill
```

## How to use the agent

Invoke the subagent for any data task — ingestion, profiling, SQL, pipelines,
analysis, experiments, forecasting/ML, visualization, or reporting:

> "Use the data-engineer-reporting agent to profile sales.csv and give me an
> executive summary of what's driving the Q2 dip."

Or use a slash command: `/analyze data.csv`, `/query "top accounts by MRR"`,
`/report "Q2 retention findings"`.

The agent's contract lives in `.claude/agents/data-engineer-reporting.md`. Its
routing index is `docs/skill-index.json`; it reads individual `SKILL.md` files on
demand and follows their process/scripts/templates.

## Sources consolidated

| Suite | Upstream | Install (optional, for native use) |
|---|---|---|
| `data-engineering/` | [`claude-data-skills`](https://pypi.org/project/claude-data-skills/) 3.5.0 | `pip install "claude-data-skills[all]"` then `setup-data-skills` |
| `analytics-reporting/` | [`nimrodfisher/data-analytics-skills`](https://github.com/nimrodfisher/data-analytics-skills) | clone; skills are pure Markdown + Python utilities |

Skills here are vendored copies so the agent is self-contained and works offline
in a web session — no install step is required to *route and read* them.

## Conventions

- Every skill is a directory with a `SKILL.md` (YAML frontmatter `name:` +
  `description:`, then a Markdown body). Optional `scripts/`, `references/`,
  `assets/`.
- After adding or editing an analytics-reporting skill, run:
  `python scripts/validate_skills.py`
- After adding/removing any skill, regenerate the catalog/index (see the
  generator snippet in `docs/WORKFLOWS.md`).
- Optional dependencies are grouped as extras: `[ml] [viz] [geo] [db] [dict] [all]`.

## Operating principles the agent enforces

1. Skills first — find the matching `SKILL.md` before writing analysis from scratch.
2. Resource check (`get-available-resources`) before loading large data; pick
   Pandas / Polars-eager / Polars-streaming by size.
3. Profile (`programmatic-eda`) and audit (`data-quality-audit`) every new dataset.
4. Define the metric (`semantic-model-builder`) before computing it.
5. Log assumptions + pass the QA checklist before delivery.
6. Reproducibility and audience-appropriate reporting are deliverables, not extras.
