# Claude-Code-ZerefMoz

## Agents

### Claudia from Products — Super Agent

A senior product-leadership **Super Agent** that consolidates and orchestrates every
installed marketplace skill into one entry point. Defined in
[`.claude/agents/claudia-from-products.md`](.claude/agents/claudia-from-products.md).

Claudia unifies five skill families:

1. **ALL Product-Management skills** — *[Marketplace: Product-Manager-Skills]* — the full
   49-skill catalog (21 component, 22 interactive, 6 workflow).
2. **Product skills** — *[Marketplace: claude-skills]* — runtime-detected.
3. **Marketing skills** — *[Marketplace: claude-skills]* — runtime-detected.
4. **Company research** — *[Marketplace: Product-Manager-Skills]* — the `company-research`
   skill, treated as a first-class capability.
5. **Presentation design** — *[Marketplace: ppt-agent-skill]* — the highly-rated `ppt-agent`
   skill (26 styles, 18+ chart types, HTML preview + editable PPTX), used as the deck-design
   engine and always grounded by the relevant PM/marketing skills first.

**How it works:** the installed plugin skills live at your Claude account level (the ones you
see under *Customize*) and are exposed to the running assistant at call time — they are not
files in the repo. Claudia therefore **detects which skills are actually available at runtime**
and routes each request to the right one(s) via the Skill tool, then synthesizes a single
deliverable with a "Built with:" provenance footer.

**Use it for:** PRDs, user stories, personas, JTBD, discovery, roadmaps, prioritization,
pricing, positioning/messaging, launch/GTM, marketing copy, market sizing (TAM/SAM/SOM),
SaaS metrics, competitor/company research, and designing pitch/board/exec slide decks.

---

### Data Engineer & Reporting Super Agent

A single Claude Code agent that consolidates **86 data skills** into one
orchestrated, end-to-end data partner — from raw warehouse bytes to a one-page
executive summary.

It merges two upstream libraries:

- **[`claude-data-skills`](https://pypi.org/project/claude-data-skills/) (PyPI, v3.5.0)** — 53 engineering skills:
  Pandas/Polars/NumPy, SQL & warehouse connectors, ML & forecasting, scientific
  computing, data parsing, visualization, infra tooling.
- **[`nimrodfisher/data-analytics-skills`](https://github.com/nimrodfisher/data-analytics-skills) (GitHub)** — 33 analytics & reporting skills:
  EDA, quality audits, cohort/funnel/AB analysis, semantic modeling,
  storytelling, and stakeholder communication.

#### Quick start

In a Claude Code session in this repo:

```text
Use the data-engineer-reporting agent to profile data/sales.csv and tell me
what's driving the Q2 dip — give me an executive summary.
```

Or use a slash command:

| Command | Does |
|---|---|
| `/analyze <file>` | Resource check → EDA → data-quality audit |
| `/query <task>` | Write/optimize + validate SQL |
| `/plot <type> <file>` | Production-ready, accessible chart |
| `/model <target> <file>` | ML baseline with preprocessing + evaluation |
| `/forecast <column> <file>` | Zero-shot / classical time-series forecast |
| `/report <findings>` | Executive-ready report + dashboard spec |
| `/explore <topic>` | Research + empirically test a new lib/API/DB |

#### What's inside

```
.claude/agents/data-engineer-reporting.md   # the agent (system prompt + routing)
.claude/commands/                           # the slash commands above
.claude/skills/data-engineering/            # 53 skills (PyPI suite)
.claude/skills/analytics-reporting/         # 33 skills (GitHub suite)
docs/SKILL-CATALOG.md                       # browsable index of all 86 skills
docs/skill-index.json                       # machine-readable routing index
docs/WORKFLOWS.md                           # end-to-end playbooks (skill chains)
scripts/validate_skills.py                  # SKILL.md structural validator
tools/dictionary_agent/                     # powers the dictionary-agent skill
```

The agent is **self-contained**: skills are vendored, so routing and reading
work with no install. To run the heavier engineering utilities natively
(Torch, GeoPandas, OCR, DB drivers), install the optional extras:

```bash
pip install "claude-data-skills[all]"   # or [ml] [viz] [geo] [db] [dict]
```

#### How it works

The agent reads `docs/skill-index.json` to route a request to the right skill,
opens that skill's `SKILL.md`, and follows its vetted process — using the
skill's bundled `scripts/`, `references/`, and `assets/` templates. Multiple
skills are **chained** for full workflows (see [`docs/WORKFLOWS.md`](docs/WORKFLOWS.md)).

See [`docs/SKILL-CATALOG.md`](docs/SKILL-CATALOG.md) for the full skill list and
[`CLAUDE.md`](CLAUDE.md) for contributor conventions.

#### Provenance

Built by consolidating the two libraries above. `claude-data-skills` is
MIT-licensed; `data-analytics-skills` retains its upstream license. Skill
content is vendored from those sources; the agent, commands, catalog, and docs
in this repo are the consolidation layer.
