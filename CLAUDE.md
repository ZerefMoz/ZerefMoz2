# CLAUDE.md

Guidance for Claude Code working in this repository.

## What this repo is

A **Multi-Agent Skills Platform** combining multiple agent suites into one repository:

1. **Paulo from Data & Reporting** — 86 data skills (ingestion, profiling, SQL, pipelines, analysis, forecasting/ML, visualization, reporting)
2. **CaseMark Domain Agents** — 2,189 professional-domain skills across Davi (legal), Pedro (healthcare), Kiara (finance), Joao (capital markets), and Case (DevOps/case.dev platform)
3. **Product Marketing Skills** — 6 packaged PMM skills (context setup, messaging & positioning, competitive intelligence, customer research, go-to-market, pricing & packaging)
4. **Ethan from Business Dev & Productivity** — 18 commercial, business growth & productivity skills (pricing, deal desk, partnerships, RFP, customer success, revenue ops, productivity)
5. **C-Level Advisory** — 33 C-suite skills + 39 tools (CEO/CTO/CFO/CMO/CRO/CPO/COO/CHRO/CISO/GC/CDO/CAIO/CCO/VPE + founder coaching, board orchestration, culture)

It is a skills + agent library, not a deployable app.

```
.claude/
├── agents/
│   ├── mark.md                        # Mark — master orchestrator, routes to ALL agents
│   ├── paulo-from-data-reporting.md   # Paulo from Data & Reporting (86 skills)
│   ├── claudia-from-products.md       # Claudia from Products — PM, marketing, research
│   ├── davi-from-legal.md             # Davi from Legal (883 skills)
│   ├── pedro-from-healthcare.md       # Pedro from Healthcare (400 skills, 20 subgroups)
│   ├── kiara-from-finance.md          # Kiara from Finance (400 skills, 20 subgroups)
│   ├── joao-from-capital-markets.md   # Joao from Capital Markets (500 skills, 20 subgroups)
│   ├── case-from-devops.md            # Case from DevOps — case.dev platform (vaults, OCR, search, redline)
│   ├── ethan-from-business-dev.md     # Ethan from Business Dev & Productivity (18 skills)
│   └── c-level-advisory.md            # C-Level Advisory board (33 skills, 15 roles)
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

All agents live in `.claude/agents/` and are automatically discovered by Claude Code.
Use **Mark** when unsure which specialist to invoke — he classifies the request and
delegates to the right agent(s), coordinating multi-agent workflows when needed.

### Quick Reference

| Agent | Invoke when you need… |
|-------|----------------------|
| `mark` | Domain is unclear, spans multiple agents, or you want auto-routing |
| `paulo-from-data-reporting` | Data profiling, SQL, pipelines, EDA, visualization, dashboards, cohorts, forecasting, ML |
| `claudia-from-products` | PRDs, personas, roadmaps, positioning, GTM, pricing strategy, competitive intel, pitch decks |
| `davi-from-legal` | Contracts, depositions, motions, briefs, corporate formation, IP, compliance, legal research |
| `pedro-from-healthcare` | Clinical documentation, medical coding, ECG interpretation, drug interactions, clinical trials |
| `kiara-from-finance` | Financial statements, tax, audit, banking, insurance, wealth management, valuation, FP&A |
| `joao-from-capital-markets` | M&A, LBO, PE/VC, credit agreements, covenants, structured finance, fund formation, IPO |
| `case-from-devops` | Document vaults, OCR, transcription, legal/patent/web search, contract redlining |
| `ethan-from-business-dev` | Pricing, deal desk, partnerships, RFP responses, customer success, revenue ops, productivity |
| `c-level-advisory` | Executive strategy, board decks, fundraising, org design, founder coaching, C-suite decisions |

### Examples

```
"Ask Mark to handle this — I'm not sure which agent should do it."
"Use Davi to draft an asset purchase agreement."
"Use Pedro to interpret this ECG."
"Use Kiara to build a DCF model."
"Use Joao to analyze these covenant terms."
"Use Case to upload documents to a vault."
"Use Paulo to profile sales.csv."
"Use Ethan to score this deal and route it for approval."
"Use the c-level-advisory agent for a board meeting simulation."
"Use Claudia to build a competitive battle card."
```

Or use a slash command: `/analyze data.csv`, `/query "top accounts by MRR"`,
`/report "Q2 retention findings"`.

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

## Sources consolidated

| Suite | Upstream | Install (optional, for native use) |
|---|---|---|
| `data-engineering/` | [`claude-data-skills`](https://pypi.org/project/claude-data-skills/) 3.5.0 | `pip install "claude-data-skills[all]"` then `setup-data-skills` |
| `analytics-reporting/` | [`nimrodfisher/data-analytics-skills`](https://github.com/nimrodfisher/data-analytics-skills) | clone; skills are pure Markdown + Python utilities |
| CaseMark agents | [`CaseMark/skills`](https://github.com/CaseMark/skills) | Skills are Markdown — no install required |
| PMM skills | [`pmalliance/product-marketing-skills`](https://github.com/pmalliance/product-marketing-skills) | Packaged `.skill` files — no install required |
| Commercial/Growth/Productivity | [`alirezarezvani/claude-skills`](https://github.com/alirezarezvani/claude-skills) | Skills are Markdown + Python stdlib scripts |
| C-Level Advisory | [`alirezarezvani/claude-skills`](https://github.com/alirezarezvani/claude-skills) | Skills are Markdown + Python stdlib scripts |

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
