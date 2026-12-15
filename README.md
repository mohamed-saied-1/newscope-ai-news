<div align="center">
  <img src="assets/branding/newscope-banner.jpg" alt="NEWSCOPE AI News Intelligence Studio" width="100%" />
  <h1>NEWSCOPE</h1>
  <p><strong>AI News Intelligence Studio</strong></p>
  <p>Classify. Compare. Understand.</p>
  <p>
    <a href="https://github.com/mohamed-saied-1/newscope-ai-news-classifier/actions/workflows/quality.yml"><img src="https://img.shields.io/github/actions/workflow/status/mohamed-saied-1/newscope-ai-news-classifier/quality.yml?branch=main&style=for-the-badge&label=QUALITY" alt="Quality checks" /></a>
    <img src="https://img.shields.io/badge/PyTorch-RNN%20%7C%20GRU%20%7C%20LSTM-ee4c2c?style=for-the-badge&logo=pytorch&logoColor=white" alt="PyTorch models" />
    <img src="https://img.shields.io/badge/Dataset-AG%20News-0ea5e9?style=for-the-badge" alt="AG News" />
    <img src="https://img.shields.io/badge/License-MIT-22c55e?style=for-the-badge" alt="MIT License" />
  </p>
  <p>
    <a href="#screenshots">Screenshots</a> Â·
    <a href="#project-overview">Overview</a> Â·
    <a href="#model-benchmark">Benchmark</a> Â·
    <a href="#reproduce-the-experiment">Reproduce</a> Â·
    <a href="docs/ARCHITECTURE.md">Architecture</a>
  </p>
</div>

---

## Project overview

**NEWSCOPE** is an academic deep-learning project for classifying news text into four topics using three recurrent neural network architectures: **Simple RNN, GRU, and LSTM**. The project uses the AG News benchmark and focuses on a fair, reproducible comparison, practical text inference, and visual model analytics.

> **Scope:** NEWSCOPE predicts a news-topic label. It does not verify whether an article is true, detect bias, summarize the news, or replace editorial judgment.

### At a glance

| Item | Description |
|---|---|
| Task | Four-class news topic classification |
| Dataset | AG News (`fancyzhx/ag_news`) |
| Classes | World Â· Sports Â· Business Â· Sci/Tech |
| Models | Bidirectional Simple RNN Â· Bidirectional GRU Â· Bidirectional LSTM |
| Framework | PyTorch |
| Experiment | Shared preprocessing and data partitions; separate model training |
| Interface | NEWSCOPE web dashboard (screenshots below) |
| Intended use | Educational experimentation and topic classification demos |

## Screenshots

The following screenshots were supplied from the current NEWSCOPE application.

### Overview and live classification

<p align="center"><img src="assets/screenshots/01-overview.png" alt="NEWSCOPE overview and live news classification dashboard" width="100%" /></p>

### Model Arena â€” RNN vs GRU vs LSTM

<p align="center"><img src="assets/screenshots/02-model-arena.png" alt="NEWSCOPE Model Arena comparing RNN, GRU and LSTM" width="100%" /></p>

### Analytics dashboard

<p align="center"><img src="assets/screenshots/03-analytics.png" alt="NEWSCOPE analytics dashboard with class metrics and model charts" width="100%" /></p>

### Exported test metrics

<p align="center"><img src="assets/screenshots/04-exported-test-metrics.png" alt="NEWSCOPE exact exported test metrics table and confusion matrix details" width="100%" /></p>

## Model benchmark

The supplied Model Arena screenshot displays the following test-split results:

| Model | Accuracy | Macro-F1 | Macro Precision | Macro Recall | Macro ROC-AUC (OvR) |
|---|---:|---:|---:|---:|---:|
| Simple RNN | 92.26% | 92.26% | 92.34% | 92.26% | 98.82% |
| GRU | 92.20% | 92.16% | 92.16% | 92.20% | 98.80% |
| LSTM | 91.68% | 91.67% | 91.66% | 91.68% | 98.80% |

<p align="center"><img src="assets/charts/reported-test-accuracy.svg" alt="Test accuracy values shown in the supplied NEWSCOPE Model Arena screenshots" width="82%" /></p>

**Metric provenance:** these rounded values were transcribed from the user-provided application screenshots dated December 15, 2026. The screenshots also show the exact exported table path `metrics/model_comparison_test_metrics.csv`. The underlying CSV, model checkpoints, and full run manifest are not part of this starter repository snapshot, so these figures are labelled *screenshot-reported* until the source artifacts are added and independently checked. Do not use these figures as a reproducible scientific claim without committing the matching exported metrics and run configuration.

## Project overview

### Four news categories

<p align="center"><img src="assets/charts/ag-news-classes.svg" alt="AG News four balanced topic categories" width="76%" /></p>

- **World** â€” international affairs and world news.
- **Sports** â€” sports teams, competitions, and events.
- **Business** â€” markets, companies, and the economy.
- **Sci/Tech** â€” science and technology news.

### Experiment workflow

```mermaid
flowchart TD
    A[AG News dataset] --> B[Official training split]
    A --> C[Official test split kept untouched]
    B --> D[Stratified train / validation split]
    D --> E[Training-only vocabulary and tokenization]
    E --> F[Shared embedding and sequence setup]
    F --> G[Bidirectional RNN]
    F --> H[Bidirectional GRU]
    F --> I[Bidirectional LSTM]
    G --> J[Validation-based checkpoint selection]
    H --> J
    I --> J
    J --> K[One final evaluation on official test]
    C --> K
    K --> L[Metrics, confusion matrices, plots, inference artifacts]
```

### Model comparison principles

- Use the same dataset partitions and vocabulary policy for all three architectures.
- Build the vocabulary from training text only.
- Reserve validation data from the official training split; never train on the official test split.
- Select the deployment default from validation Macro-F1, not test performance.
- Report Accuracy alongside Macro-F1, precision, recall, per-class scores, and confusion matrices.
- Keep preprocessing and model configuration with the exported checkpoints so inference matches training.

## Reproduce the experiment

### Google Colab (recommended)

1. Open [`notebooks/ag-news-rnn-gru-lstm.ipynb`](notebooks/ag-news-rnn-gru-lstm.ipynb) in Google Colab.
2. Select a GPU runtime when available.
3. Run the notebook from top to bottom.
4. Download the generated `newscope_artifacts.zip`.
5. Preserve the exported `config.json`, vocabulary, checkpoints, test metrics, training histories, and plots together.

The notebook currently documents the following experiment settings: seed `42`; AG News `120,000` training examples and `7,600` official test examples; a stratified 90/10 train/validation partition of the official training split; a vocabulary capped at 50,000 tokens; maximum sequence length 96; 128-dimensional embeddings and hidden states; and early stopping. The notebook is the authoritative source for the actual implementation details.

### Local setup

This repository folder was assembled by combining the NEWSCOPE project workspace with the repository documentation, screenshots, workflows, and contribution files. Use the dependency manifests present in this repository to install the backend and frontend; do not assume a package file exists unless it is present in the corresponding folder.

```powershell
# From the repository root, when backend\requirements.txt is present
py -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r backend\requirements.txt
```

## Repository layout

```text
NEWSCOPE/
â”œâ”€â”€ .github/                 # CI, issue forms, PR templates, Dependabot
â”œâ”€â”€ .githooks/               # Local pre-commit and pre-push checks
â”œâ”€â”€ assets/
â”‚   â”œâ”€â”€ branding/            # Project banner
â”‚   â”œâ”€â”€ charts/              # README visualizations
â”‚   â””â”€â”€ screenshots/         # User-provided app screenshots
â”œâ”€â”€ backend/                 # Add FastAPI / inference source here
â”œâ”€â”€ frontend/                # Add React / TypeScript source here
â”œâ”€â”€ docs/                    # Architecture, methodology, model card, results
â”œâ”€â”€ model_artifacts/         # Instructions for handling trained weights
â”œâ”€â”€ notebooks/               # Colab training notebook
â”œâ”€â”€ prompts/                 # Build prompt used during app implementation
â”œâ”€â”€ reports/                 # Exported metrics and evaluation reports
â””â”€â”€ scripts/                 # Validation, Git hooks, source collector
```

## Quality automation and repository hooks

This repository is prepared with several quality and maintenance automations:

| Automation | Purpose |
|---|---|
| Git pre-commit hook | Reject whitespace errors, secrets, and oversized staged files |
| Git pre-push hook | Run repository validation before pushing |
| GitHub Actions CI | Validate notebooks, Python syntax, and app builds when source is present |
| CodeQL workflow | Static security analysis for supported source languages |
| Dependabot | Scheduled GitHub Actions, pip, and npm dependency updates |
| Issue forms | Structured bug reports and feature requests |
| Pull request template | Testing, screenshots, and ML evaluation checklist |
| Conventional commit hook | Encourage readable, consistent commit messages |

Install local hooks after cloning or extracting the repository:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\Install-GitHooks.ps1
```

## Data and responsible use

AG News is a public benchmark dataset for news topic classification. Follow the dataset's original terms and citation guidance. The model learns statistical associations from its training data; confidence scores are not guarantees of correctness. The system must not be represented as a fact-checker, source credibility detector, or an authoritative news categorization service.

See [Dataset & Methodology](docs/DATASET_AND_METHODOLOGY.md), [Model Card](docs/MODEL_CARD.md), and [Reproducibility](docs/REPRODUCIBILITY.md).

## Contributing

Contributions are welcome for documentation, reproducibility, tests, and carefully evaluated model improvements. Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request.

## Citation

If you use this project in academic work, cite the project and the AG News dataset. A starter citation file is provided at [`CITATION.cff`](CITATION.cff); update its version and release date for each tagged release.

## License

Released under the MIT License. See [`LICENSE`](LICENSE).

---

<div align="center">
  <strong>NEWSCOPE â€” Smarter News. Deeper Insights.</strong><br />
  <sub>Built as an educational deep-learning project using recurrent neural networks.</sub>
</div>

