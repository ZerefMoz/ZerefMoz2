# Workflows — end-to-end playbooks

Each playbook is a chain of skills the **data-engineer-reporting** agent runs in
order. The agent picks the chain from the request; you can also trigger one
explicitly.

## 1. Onboard a new data warehouse
`data-context-extractor` → `schema-mapper` → `semantic-model-builder`
**Output:** a tailored data-context skill for the company's warehouse + a
semantic layer defining the core metrics and dimensions.

## 2. New dataset, full workup
`get-available-resources` → `programmatic-eda` → `data-quality-audit` →
*(analysis skill)* → `analysis-documentation`
**Output:** engine choice, EDA report, quality findings, documented analysis.

## 3. "Why did this metric move?"
`root-cause-investigation` → `metric-reconciliation` → `sql-to-business-logic`
**Output:** ranked candidate causes, reconciled numbers, plain-language logic.

## 4. Retention & growth review
`cohort-analysis` + `funnel-analysis` → `time-series-analysis` →
`insight-synthesis` → `data-narrative-builder`
**Output:** retention heatmap, funnel drop-offs, trend/seasonality, a narrative.

## 5. Experiment / launch readout
`ab-test-analysis` (SRM + power + significance) → `impact-quantification` →
`executive-summary-generator`
**Output:** trustworthy verdict with effect size, business impact, exec summary.

## 6. Segment the base
`segmentation-analysis` → `business-metrics-calculator` → `visualization-builder`
**Output:** actionable segments with profiles and per-segment KPIs.

## 7. Model or forecast
`get-available-resources` → `ml-classical` | `ml-deep-learning` |
`timesfm-forecasting` | `statsmodels` → `methodology-explainer`
**Output:** a baseline/forecast with evaluation and an explainable method note.

## 8. Ship to executives
`insight-synthesis` → `impact-quantification` →
`technical-to-business-translator` → `executive-summary-generator` →
`dashboard-specification`
**Output:** decision-ready summary + spec for a recurring dashboard.

## Always-on quality gates
- `analysis-assumptions-log` — kept running through any multi-step analysis.
- `analysis-qa-checklist` — passed before anything is declared final.
- `peer-review-template` / `analysis-retrospective` — after delivery.

---

## Regenerating the catalog/index

After adding or removing a skill, rebuild `docs/SKILL-CATALOG.md` and
`docs/skill-index.json`:

```bash
python3 - <<'PY'
import re, json, pathlib
root = pathlib.Path(".claude/skills"); rows=[]
for p in sorted(root.rglob("SKILL.md")):
    t=p.read_text(errors="ignore"); m=re.match(r"^---\s*\n(.*?)\n---",t,re.S)
    nm=dm=""
    if m:
        fm=m.group(1)
        a=re.search(r'^name:\s*(.+)$',fm,re.M); nm=a.group(1).strip() if a else ""
        b=re.search(r'^description:\s*(.+(?:\n\s+.+)*)$',fm,re.M); dm=re.sub(r'\s+',' ',b.group(1).strip()) if b else ""
    rel=p.parent.relative_to(root).as_posix()
    rows.append({"name":nm or p.parent.name,"suite":rel.split('/')[0],"category":rel.split('/')[1] if '/' in rel else rel,"path":f".claude/skills/{rel}","description":dm})
json.dump(rows,open("docs/skill-index.json","w"),indent=2)
print("skills:",len(rows))
PY
```

Then validate the analytics-reporting suite:

```bash
python scripts/validate_skills.py
```
