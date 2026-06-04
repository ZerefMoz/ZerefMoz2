#!/bin/bash
# SessionStart hook: install the lightweight core data stack so the skill
# validator and the most-used skill scripts (EDA, analysis, viz, stats) run.
# Heavy, skill-specific deps (torch, lightning, stable-baselines3, geopandas,
# OCR stack) are intentionally omitted — the agent installs those on demand via
#   pip install "claude-data-skills[ml|viz|geo|db|dict|all]"
set -euo pipefail

# Web sessions only; locally you manage your own environment.
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# --break-system-packages: this Python is Debian-managed (PEP 668);
# the container is ephemeral, so installing into it is safe.
python3 -m pip install --quiet --break-system-packages \
  numpy pandas scipy scikit-learn matplotlib plotly statsmodels psutil

echo "session-start: core data stack ready" >&2
