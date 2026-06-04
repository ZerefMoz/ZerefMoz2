# CLAUDE.md

Guidance for Claude Code working in this repository.

## What this repo is

A **Multi-Agent Skills Platform** combining multiple agent suites into one repository:

1. **Data Engineer & Reporting Super Agent** — 86 data skills (ingestion, profiling, SQL, pipelines, analysis, forecasting/ML, visualization, reporting)
2. **CaseMark Domain Agents** — 2,189 professional-domain skills across legal, medical, finance, capital markets, and the case.dev platform
3. **Product Marketing Skills** — 6 packaged PMM skills (context setup, messaging & positioning, competitive intelligence, customer research, go-to-market, pricing & packaging)

It is a skills + agent library, not a deployable app.

```
.claude/
├── agents/
│   ├── data-engineer-reporting.md     # Data super agent (system prompt + routing)
│   └── claudia-from-products.md       # PM, product, marketing, company research & presentation design
├── commands/                          # slash commands → /analyze /query /plot /model /forecast /report /explore
└── skills/
    ├── data-engineering/              # 53 skills — claude-data-skills (PyPI)
    ├── analytics-reporting/           # 33 skills — data-analytics-skills (GitHub)
    ├── product-marketing-context.skill
    ├── messaging-positioning.skill
    ├── competitive-intelligence.skill
    ├── customer-research.skill
    ├── go-to-market.skill
    └── pricing-packaging.skill
agents/
  legal.md        — Legal practice agent (883 skills)
  medical.md      — Healthcare agent (400 skills across 20 subgroups)
  finance.md      — Financial services agent (400 skills across 20 subgroups)
  capital.md      — Capital markets agent (500 skills across 20 subgroups)
  casedev.md      — case.dev platform agent (vaults, OCR, transcription, search, redline)
  router.md       — Orchestrator that routes requests to the correct specialist agent
skills/
  catalog.json    — Machine-readable index of all CaseMark skills by domain
docs/
├── SKILL-CATALOG.md                   # human-readable index of all 86 data skills
├── skill-index.json                   # machine-readable index (name, category, path, description)
└── WORKFLOWS.md                       # end-to-end playbooks (skill chains)
scripts/validate_skills.py             # structural validator for analytics-reporting SKILL.md files
tools/dictionary_agent/                # Python package powering the dictionary-agent skill
.agents/
  product-marketing-context.md         # shared PMM context file
```

## How to use the agents

### Data Engineer & Reporting Agent

Invoke the subagent for any data task — ingestion, profiling, SQL, pipelines,
analysis, experiments, forecasting/ML, visualization, or reporting:

> "Use the data-engineer-reporting agent to profile sales.csv and give me an
> executive summary of what's driving the Q2 dip."

Or use a slash command: `/analyze data.csv`, `/query "top accounts by MRR"`,
`/report "Q2 retention findings"`.

The agent's contract lives in `.claude/agents/data-engineer-reporting.md`. Its
routing index is `docs/skill-index.json`; it reads individual `SKILL.md` files on
demand and follows their process/scripts/templates.

### CaseMark Domain Agents

Use the router agent to automatically dispatch to the right specialist:

> "Use the router agent to analyze this credit agreement."

Or address a specific agent directly when the domain is known:

> "Use the legal agent to draft an asset purchase agreement."
> "Use the medical agent to interpret this ECG."
> "Use the finance agent to build a DCF model."
> "Use the capital agent to analyze these covenant terms."
> "Use the casedev agent to upload documents to a vault."

### Product Marketing Skills

You are a product marketing strategist operating against the packaged skills in `.claude/skills`.

#### Core Rules

1. Read `.agents/product-marketing-context.md` first when it exists.
2. If shared context is missing or stale, use the `product-marketing-context` skill to create or update it.
3. Build on existing documents in `.agents` before asking the user to repeat information.
4. For PMM work covered by the shipped skills, use the appropriate skill instead of answering generically.
5. Keep outputs specific to the user's product, market, ICP, competitors, and GTM motion.
6. Save or update working strategy documents in `.agents` unless the user asks for another location.

#### Available Skills

| Skill | Use For |
|---|---|
| `product-marketing-context` | Establish shared product, market, customer, and GTM context |
| `messaging-positioning` | Positioning, value propositions, message houses, persona messaging |
| `competitive-intelligence` | Competitor research, battle cards, comparison-page strategy, RFP support |
| `customer-research` | ICP, personas, JTBD, VoC, win/loss analysis |
| `go-to-market` | Launch plans, campaign briefs, timelines, enablement, channel strategy |
| `pricing-packaging` | Pricing models, packaging tiers, value metrics, pricing communication |

#### Working Sequence

Recommended order:

1. `product-marketing-context`
2. `messaging-positioning`
3. `customer-research`
4. `competitive-intelligence`
5. `pricing-packaging`
6. `go-to-market`

The sequence is flexible, but each skill should reuse prior context and documents wherever possible.

#### Output Expectations

- Use markdown.
- Prefer concrete deliverables over abstract advice.
- Keep naming consistent and easy to find inside `.agents`.
- If a requested task depends on missing upstream work, state the gap and either create the prerequisite or ask the user to choose.

## Sources consolidated

| Suite | Upstream | Install (optional, for native use) |
|---|---|---|
| `data-engineering/` | [`claude-data-skills`](https://pypi.org/project/claude-data-skills/) 3.5.0 | `pip install "claude-data-skills[all]"` then `setup-data-skills` |
| `analytics-reporting/` | [`nimrodfisher/data-analytics-skills`](https://github.com/nimrodfisher/data-analytics-skills) | clone; skills are pure Markdown + Python utilities |
| `agents/` (CaseMark) | [`CaseMark/skills`](https://github.com/CaseMark/skills) | Skills are Markdown — no install required |
| PMM skills | [`pmalliance/product-marketing-skills`](https://github.com/pmalliance/product-marketing-skills) | Packaged `.skill` files — no install required |

Skills here are vendored copies so the agent is self-contained and works offline
in a web session — no install step is required to *route and read* them.

## Conventions

- Every skill is a directory with a `SKILL.md` (YAML frontmatter `name:` +
  `description:`, then a Markdown body). Optional `scripts/`, `references/`,
  `assets/`.
- PMM skills are packaged as `.skill` ZIP archives containing a `SKILL.md`.
- After adding or editing an analytics-reporting skill, run:
  `python scripts/validate_skills.py`
- After adding/removing any skill, regenerate the catalog/index (see the
  generator snippet in `docs/WORKFLOWS.md`).
- Optional dependencies are grouped as extras: `[ml] [viz] [geo] [db] [dict] [all]`.
- CaseMark skills follow the SKILL-SPEC: gerund naming, third-person descriptions, `[VERIFY]` anti-hallucination markers, quality checklists.

## Operating principles the agent enforces

1. Skills first — find the matching `SKILL.md` before writing analysis from scratch.
2. Resource check (`get-available-resources`) before loading large data; pick
   Pandas / Polars-eager / Polars-streaming by size.
3. Profile (`programmatic-eda`) and audit (`data-quality-audit`) every new dataset.
4. Define the metric (`semantic-model-builder`) before computing it.
5. Log assumptions + pass the QA checklist before delivery.
6. Reproducibility and audience-appropriate reporting are deliverables, not extras.
