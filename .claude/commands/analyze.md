---
description: Professional EDA + data-quality workup on a data file. Usage: /analyze <file>
---
Use the **data-engineer-reporting** agent. Run a full new-dataset workup on `$ARGUMENTS`:
1. `get-available-resources` to choose the engine.
2. `programmatic-eda` — grain, structure, nulls, outliers, distributions, correlations.
3. `data-quality-audit` — validate against business rules and schema.
Produce a filled EDA report and a top-issues findings summary.
