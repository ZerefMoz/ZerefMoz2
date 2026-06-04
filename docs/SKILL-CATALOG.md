# Skill Catalog

**86 skills** consolidated from two source libraries. Each entry is a self-contained `SKILL.md` the agent reads on demand.


## Analytics & Reporting Suite — `data-analytics-skills` (GitHub)

_33 skills_


### Data Quality Validation

| Skill | What it does | Path |
|---|---|---|
| `data-quality-audit` | Comprehensive data quality assessment against business rules, schema constraints, and freshness expectations. Activate when validating data pipeline o… | `.claude/skills/analytics-reporting/01-data-quality-validation/data-quality-audit` |
| `metric-reconciliation` | Cross-source metric validation and discrepancy investigation. Use when metrics from different sources don't match, investigating data quality issues b… | `.claude/skills/analytics-reporting/01-data-quality-validation/metric-reconciliation` |
| `programmatic-eda` | Systematic exploratory data analysis. Activate when a dataset needs profiling — structure check, nulls, outliers, distributions, correlations — before… | `.claude/skills/analytics-reporting/01-data-quality-validation/programmatic-eda` |
| `query-validation` | SQL query review for correctness, performance, and best practices. Activate when a query needs review before production use, shows unexpected results,… | `.claude/skills/analytics-reporting/01-data-quality-validation/query-validation` |
| `schema-mapper` | Database schema understanding and relationship mapping. Use when exploring unfamiliar databases, documenting table relationships, identifying join pat… | `.claude/skills/analytics-reporting/01-data-quality-validation/schema-mapper` |

### Documentation Knowledge

| Skill | What it does | Path |
|---|---|---|
| `analysis-assumptions-log` | Track and document analytical assumptions and decisions. Use when making analytical choices, documenting trade-offs, ensuring transparency, or creatin… | `.claude/skills/analytics-reporting/02-documentation-knowledge/analysis-assumptions-log` |
| `analysis-documentation` | Structured, reproducible analysis documentation. Use when documenting analysis findings, creating analysis notebooks, ensuring reproducibility, or bui… | `.claude/skills/analytics-reporting/02-documentation-knowledge/analysis-documentation` |
| `data-catalog-entry` | Create standardized metadata for data assets. Use when documenting new datasets, building data catalogs, improving data discoverability, or creating d… | `.claude/skills/analytics-reporting/02-documentation-knowledge/data-catalog-entry` |
| `metric-reconciliation` | Trace and resolve discrepancies when the same metric shows different values in two or more sources. Use before reporting, after pipeline changes, or w… | `.claude/skills/analytics-reporting/02-documentation-knowledge/metric-reconciliation` |
| `schema-mapper` | Document column-level mappings between source and target schemas. Use when integrating data from multiple systems, designing ETL transformations, or d… | `.claude/skills/analytics-reporting/02-documentation-knowledge/schema-mapper` |
| `semantic-model-builder` | Build structured semantic layer documentation for metrics, dimensions, and entities. Activate when you need to define a business metric, document a da… | `.claude/skills/analytics-reporting/02-documentation-knowledge/semantic-model-builder` |
| `sql-to-business-logic` | Translate SQL queries into plain language business logic. Use when documenting queries, explaining analysis to non-technical stakeholders, code review… | `.claude/skills/analytics-reporting/02-documentation-knowledge/sql-to-business-logic` |

### Data Analysis Investigation

| Skill | What it does | Path |
|---|---|---|
| `ab-test-analysis` | Rigorous A/B test statistical analysis. Use when analyzing experiment results, calculating statistical significance, checking for sample ratio mismatc… | `.claude/skills/analytics-reporting/03-data-analysis-investigation/ab-test-analysis` |
| `business-metrics-calculator` | Standard business metric calculation with industry benchmarks. Use when calculating SaaS metrics (MRR, churn, LTV, CAC), e-commerce KPIs, or product a… | `.claude/skills/analytics-reporting/03-data-analysis-investigation/business-metrics-calculator` |
| `cohort-analysis` | Time-based cohort analysis with retention and behaviour tracking. Activate when you need to measure how groups of users/customers behave over time — r… | `.claude/skills/analytics-reporting/03-data-analysis-investigation/cohort-analysis` |
| `funnel-analysis` | Conversion funnel analysis with drop-off investigation. Use when analyzing multi-step processes, identifying conversion bottlenecks, comparing segment… | `.claude/skills/analytics-reporting/03-data-analysis-investigation/funnel-analysis` |
| `root-cause-investigation` | Systematic investigation of metric changes and anomalies. Use when a metric unexpectedly changes, investigating business metric drops, explaining perf… | `.claude/skills/analytics-reporting/03-data-analysis-investigation/root-cause-investigation` |
| `segmentation-analysis` | Customer/user segmentation with actionable insights. Use when identifying distinct customer groups, analyzing segment-specific behavior, profiling hig… | `.claude/skills/analytics-reporting/03-data-analysis-investigation/segmentation-analysis` |
| `time-series-analysis` | Temporal pattern detection and forecasting. Use when analyzing trends over time, detecting seasonality, identifying anomalies in time series, or build… | `.claude/skills/analytics-reporting/03-data-analysis-investigation/time-series-analysis` |

### Data Storytelling Visualization

| Skill | What it does | Path |
|---|---|---|
| `dashboard-specification` | Design specifications for effective dashboards. Use when planning new dashboards, improving existing ones, or documenting dashboard requirements befor… | `.claude/skills/analytics-reporting/04-data-storytelling-visualization/dashboard-specification` |
| `data-narrative-builder` | Build compelling data-driven narratives. Use when presenting analysis results, creating stakeholder reports, or transforming a set of findings into a … | `.claude/skills/analytics-reporting/04-data-storytelling-visualization/data-narrative-builder` |
| `executive-summary-generator` | Create concise executive summaries from detailed analysis. Use when preparing board decks, executive briefings, or condensing complex analysis into de… | `.claude/skills/analytics-reporting/04-data-storytelling-visualization/executive-summary-generator` |
| `insight-synthesis` | Transform data findings into compelling insights. Use when converting analysis results into actionable insights, connecting findings to business impac… | `.claude/skills/analytics-reporting/04-data-storytelling-visualization/insight-synthesis` |
| `visualization-builder` | Create effective, publication-ready data visualizations. Use when choosing chart types, designing presentation visuals, building dashboard charts, or … | `.claude/skills/analytics-reporting/04-data-storytelling-visualization/visualization-builder` |

### Stakeholder Communication

| Skill | What it does | Path |
|---|---|---|
| `analysis-qa-checklist` | Pre-delivery quality assurance for analysis work. Use when reviewing analysis before sharing with stakeholders, checking for completeness, validating … | `.claude/skills/analytics-reporting/05-stakeholder-communication/analysis-qa-checklist` |
| `impact-quantification` | Estimate and communicate business impact of insights. Use when sizing opportunities discovered in analysis, calculating ROI of recommended actions, or… | `.claude/skills/analytics-reporting/05-stakeholder-communication/impact-quantification` |
| `methodology-explainer` | Explain analysis methodology to diverse audiences. Use when documenting 'how we did this' sections, building trust through transparency, or teaching a… | `.claude/skills/analytics-reporting/05-stakeholder-communication/methodology-explainer` |
| `stakeholder-requirements-gathering` | Structured requirements elicitation for analysis requests. Use when scoping new analysis projects, clarifying ambiguous business questions, or documen… | `.claude/skills/analytics-reporting/05-stakeholder-communication/stakeholder-requirements-gathering` |
| `technical-to-business-translator` | Translate technical analysis into business language. Use when explaining statistical concepts to non-analysts, simplifying technical findings, or brid… | `.claude/skills/analytics-reporting/05-stakeholder-communication/technical-to-business-translator` |

### Workflow Optimization

| Skill | What it does | Path |
|---|---|---|
| `analysis-planning` | Structure analysis approach before starting work. Use when receiving new analysis requests, breaking down complex questions into steps, or planning it… | `.claude/skills/analytics-reporting/06-workflow-optimization/analysis-planning` |
| `analysis-retrospective` | Post-analysis learning and process improvement. Use when completing major analysis projects, documenting lessons learned, or improving team analytical… | `.claude/skills/analytics-reporting/06-workflow-optimization/analysis-retrospective` |
| `context-packager` | Efficiently package context for AI-assisted analysis. Use when preparing to work with Claude on analysis, organizing context documents, or structuring… | `.claude/skills/analytics-reporting/06-workflow-optimization/context-packager` |
| `peer-review-template` | Structured peer review for analytical work. Use when reviewing teammates' analysis, providing constructive feedback, or establishing analysis quality … | `.claude/skills/analytics-reporting/06-workflow-optimization/peer-review-template` |

## Data Engineering Suite — `claude-data-skills` (PyPI)

_53 skills_


### Commands

| Skill | What it does | Path |
|---|---|---|
| `analyze` | Use when performing professional EDA and profiling on a data file. Usage: /analyze <file> | `.claude/skills/data-engineering/commands/analyze` |
| `explore` | Use when researching, testing, and mastering a new library, API, or database. Usage: /explore <topic> | `.claude/skills/data-engineering/commands/explore` |
| `forecast` | Use when performing zero-shot forecasting on a time-series column. Usage: /forecast <column> <file> | `.claude/skills/data-engineering/commands/forecast` |
| `model` | Use when suggesting an ML baseline for a target variable in a file. Usage: /model <target> <file> | `.claude/skills/data-engineering/commands/model` |
| `plot` | Use when generating a specific plot for a dataset. Usage: /plot <type> <file> | `.claude/skills/data-engineering/commands/plot` |
| `query` | Use when writing or optimizing a SQL query. Usage: /query <task> | `.claude/skills/data-engineering/commands/query` |

### Core Workflow

| Skill | What it does | Path |
|---|---|---|
| `brainstorming` | Use when starting any creative work - creating features, building components, adding functionality, or modifying behavior. Ideal for exploring user in… | `.claude/skills/data-engineering/core-workflow/planning/brainstorming` |
| `executing-plans` | Use when you have a written implementation plan to execute in a separate session with review checkpoints | `.claude/skills/data-engineering/core-workflow/execution-and-testing/executing-plans` |
| `systematic-debugging` | Use when encountering any bug, test failure, or unexpected behavior, before proposing fixes | `.claude/skills/data-engineering/core-workflow/execution-and-testing/systematic-debugging` |
| `test-driven-development` | Use when implementing any feature or bugfix, before writing implementation code | `.claude/skills/data-engineering/core-workflow/execution-and-testing/test-driven-development` |
| `using-superpowers` | Use when starting any conversation - establishes how to find and use skills, requiring Skill tool invocation before ANY response including clarifying … | `.claude/skills/data-engineering/core-workflow/using-superpowers` |
| `verification-before-completion` | Use when about to claim work is complete, fixed, or passing, before committing or creating PRs - requires running verification commands and confirming… | `.claude/skills/data-engineering/core-workflow/execution-and-testing/verification-before-completion` |
| `writing-plans` | Use when you have a spec or requirements for a multi-step task, before touching code | `.claude/skills/data-engineering/core-workflow/planning/writing-plans` |

### Data Analysis

| Skill | What it does | Path |
|---|---|---|
| `cupy-signal` | GPU-accelerated signal processing using cupyx.scipy.signal. Provides a high-performance, drop-in replacement for scipy.signal on NVIDIA (CUDA) and AMD… | `.claude/skills/data-engineering/data-analysis/cupy-signal` |
| `data-analysis-pro` | Use for ANY tabular data analysis, numerical computing, or large-scale data processing. Combines NumPy (arrays), Pandas (tabular), and Polars (high-pe… | `.claude/skills/data-engineering/data-analysis/data-analysis-core` |
| `exploratory-data-analysis` | Use when performing comprehensive exploratory analysis on scientific and business data. Ideal for deep structural analysis, data quality checks, profi… | `.claude/skills/data-engineering/data-analysis/exploratory-data-analysis` |
| `geopandas` | Use when analyzing geospatial vector data (Shapefiles, GeoJSON, GeoPackage). Ideal for spatial joins, coordinate transformations, and choropleth mappi… | `.claude/skills/data-engineering/data-analysis/geopandas` |
| `matlab` | Use when providing matrix operations, data analysis, and scientific computing using MATLAB/Octave syntax. Ideal for writing scientific scripts or conv… | `.claude/skills/data-engineering/data-analysis/matlab` |
| `statistical-analysis` | Use when performing statistical testing, trend analysis, and business metric investigation. Ideal for hypothesis testing (t-test, ANOVA), A/B test ana… | `.claude/skills/data-engineering/data-analysis/statistical-analysis` |
| `statsmodels` | Use when implementing statistical models for rigorous inference, hypothesis testing, and diagnostics. Ideal for econometrics, time series (ARIMA), and… | `.claude/skills/data-engineering/data-analysis/statsmodels` |

### Data Sources

| Skill | What it does | Path |
|---|---|---|
| `database-pro` | Use for ANY database interaction, SQL generation, or data source management. Expert guide for PostgreSQL (queries/schemas), SQLAlchemy (ORM), Elastics… | `.claude/skills/data-engineering/data-sources/database-pro` |

### Infrastructure Tools

| Skill | What it does | Path |
|---|---|---|
| `data-context-extractor` | Use when extracting warehouse schemas and tribal knowledge to generate tailored data skills. Ideal for setting up a new data context or updating metri… | `.claude/skills/data-engineering/infrastructure-tools/data-context-extractor` |
| `data-validation` | Use when enforcing data quality, schemas, and analytical methodology. Ideal for technical schema enforcement (Pandera/Pydantic) and QAing analyses for… | `.claude/skills/data-engineering/infrastructure-tools/data-validation` |
| `get-available-resources` | Use when detecting and reporting available system resources like CPU, GPU, and memory. Ideal for informing computational strategy at the start of inte… | `.claude/skills/data-engineering/infrastructure-tools/get-available-resources` |
| `git` | Use when managing source code version control and collaborative workflows. Ideal for tracking changes, managing branches, or configuring CI/CD. Do NOT… | `.claude/skills/data-engineering/infrastructure-tools/git` |
| `glab` | Use when managing GitLab issues, merge requests, CI/CD pipelines, repositories, and other GitLab operations from the command line using the GitLab CLI… | `.claude/skills/data-engineering/infrastructure-tools/gitlab` |
| `jupyter` | Use when managing interactive development within Jupyter notebooks. Ideal for prototyping and visualization. CRITICAL: Follow "Notebook Hygiene" stand… | `.claude/skills/data-engineering/infrastructure-tools/jupyter` |
| `windows-cli` | Executes file and system operations using Windows cmd and PowerShell. Use when listing files or managing directories on Windows. Do NOT use for file o… | `.claude/skills/data-engineering/infrastructure-tools/windows-cli` |

### Learning And Skill Building

| Skill | What it does | Path |
|---|---|---|
| `api-skill-creator` | Use when the user wants to create a new skill to interact with an internal API, web service, or system using API documentation (URL, Wiki, Confluence,… | `.claude/skills/data-engineering/learning-and-skill-building/api-skill-creator` |
| `database-skill-creator` | Use when the user wants to create a new skill to interact with a specific database (PostgreSQL, BigQuery, Snowflake, etc.) by extracting schemas and d… | `.claude/skills/data-engineering/learning-and-skill-building/database-skill-creator` |
| `tech-explorer` | Use when encountering an unfamiliar database, library, or API. Researches, tests, and masters the technology to create a comprehensive SKILL.md guide … | `.claude/skills/data-engineering/learning-and-skill-building/tech-explorer` |
| `writing-skills` | Use when creating new skills, editing existing skills, or verifying skills work before deployment. Extends Gemini CLI's capabilities with specialized … | `.claude/skills/data-engineering/learning-and-skill-building/writing-skills` |

### Machine Learning

| Skill | What it does | Path |
|---|---|---|
| `ml-classical` | Use for traditional machine learning tasks: classification, regression, clustering, and dimensionality reduction. Unified guide for Scikit-Learn, UMAP… | `.claude/skills/data-engineering/machine-learning/ml-classical` |
| `ml-deep-learning` | Use for training and fine-tuning deep learning models, including LLMs, Vision, and Audio transformers. Unified guide for PyTorch Lightning (scalable t… | `.claude/skills/data-engineering/machine-learning/ml-deep-learning` |
| `timesfm-forecasting` | Use when performing zero-shot time series forecasting using Google's TimesFM foundation models. Supports univariate forecasting with highly accurate p… | `.claude/skills/data-engineering/machine-learning/timesfm-forecasting` |

### Networking Security

| Skill | What it does | Path |
|---|---|---|
| `log-parsing` | Use when parsing structured and unstructured log files into DataFrames for analysis. Ideal for processing syslog, access logs, or application logs. Do… | `.claude/skills/data-engineering/networking-security/log-parsing` |
| `networking-security-suite` | Use when performing end-to-end network security analysis, moving from raw PCAPs to topology mapping, deep packet inspection, and log correlation. | `.claude/skills/data-engineering/networking-security/networking-security-suite` |
| `networkx` | Creates, analyzes, and visualizes complex networks and graphs. Use when computing graph algorithms or analyzing relationships between entities. Do NOT… | `.claude/skills/data-engineering/networking-security/networkx` |
| `scapy` | Use when performing interactive packet manipulation, sniffing, and crafting using Scapy. Ideal for network discovery, protocol research, and low-level… | `.claude/skills/data-engineering/networking-security/scapy` |
| `wireshark-extensions` | Use when developing custom Wireshark protocol dissectors using Lua. Ideal for reverse engineering custom protocols, network debugging, and packet anal… | `.claude/skills/data-engineering/networking-security/wireshark-extensions` |
| `wireshark-pro` | Use when analyzing network traffic, handling PCAP files larger than 1GB, extracting packet data programmatically, or needing to split/merge captures. | `.claude/skills/data-engineering/networking-security/wireshark-pro` |

### Python Dev

| Skill | What it does | Path |
|---|---|---|
| `legacy-migration-suite` | Use for migrating legacy codebases (C#, MATLAB, Python 2) to modern Python (3.9+). Unified guide for automated refactoring, type conversion, and logic… | `.claude/skills/data-engineering/python-dev/legacy-migration-suite` |
| `python-core-pro` | Use for writing ANY high-quality Python code. Consolidated expert guide for Best Practices (PEP-8), Type Safety (Pydantic), Testing (Pytest), CLI Scri… | `.claude/skills/data-engineering/python-dev/python-core-pro` |

### Scientific Workflow

| Skill | What it does | Path |
|---|---|---|
| `scientific-research-suite` | Use for the entire scientific lifecycle: brainstorming, research design, critical thinking, writing, and peer review. Unified guide for high-impact re… | `.claude/skills/data-engineering/scientific-workflow/scientific-research-suite` |

### Unstructured Data Processing

| Skill | What it does | Path |
|---|---|---|
| `binary-data-parsing` | Use when parsing and manipulating raw binary data and custom file formats. Ideal for working with sensor outputs, legacy binary formats, or bit-level … | `.claude/skills/data-engineering/unstructured-data-processing/binary-data-parsing` |
| `bit-error-correction` | Use when detecting and repairing corrupted data using error-correcting codes (ECC). Ideal for recovering data from noisy channels, damaged storage, or… | `.claude/skills/data-engineering/unstructured-data-processing/bit-error-correction` |
| `data-format-detection` | Identifies the format and encoding of unknown binary files or raw bytes. Use for deep forensic inspection of unlabelled data using magic bytes, ffprob… | `.claude/skills/data-engineering/unstructured-data-processing/data-format-detection` |
| `dictionary-agent` |  | `.claude/skills/data-engineering/unstructured-data-processing/dictionary-agent` |
| `document-processing-pro` | Use for creating, reading, and manipulating Office documents (DOCX, XLSX, PPTX, MSG, PST, ONE) and PDFs. High-fidelity extraction, professional format… | `.claude/skills/data-engineering/unstructured-data-processing/document-processing-pro` |
| `ffmpeg` | Use when processing and transforming audio, video, and image files using the FFmpeg CLI. Ideal for media conversion, compression, stream extraction, a… | `.claude/skills/data-engineering/unstructured-data-processing/ffmpeg` |
| `shapely` | Use when performing planar geometric manipulation and spatial analysis. Ideal for buffering, intersections, area/length calculations, and spatial pred… | `.claude/skills/data-engineering/unstructured-data-processing/shapely` |
| `web-scraping-pro` | Use when scraping data from websites with dynamic content (JS-heavy), interactive elements (Load More, Scroll), or requiring login/session management.… | `.claude/skills/data-engineering/unstructured-data-processing/web-scraping-pro` |

### Visualization

| Skill | What it does | Path |
|---|---|---|
| `visualization-pro` | Use for creating ALL data visualizations, from static statistical plots to interactive web dashboards. Unified guide for Plotly (Primary Recommendatio… | `.claude/skills/data-engineering/visualization/visualization-pro` |
