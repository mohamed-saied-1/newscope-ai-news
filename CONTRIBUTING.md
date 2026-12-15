# Contributing to NEWSCOPE

Thanks for considering a contribution.

## Workflow

1. Open an issue for substantial changes.
2. Create a focused branch from `main`.
3. Use a Conventional Commit message, for example `feat(frontend): add model comparison filters`.
4. Run the repository validation and relevant backend/frontend tests.
5. Open a pull request using the provided template.

## Machine-learning changes

- Keep dataset splits reproducible and avoid test leakage.
- Record seed, environment, hyperparameters, and checkpoint selection criteria.
- Report macro and per-class metrics, not only accuracy.
- Do not hardcode benchmark values into the UI.
- Include exported metrics and confusion matrices for claimed improvements.

## Data and privacy

Do not commit credentials, personal data, confidential emails, or datasets unless redistribution is clearly permitted. Large model weights should be released separately or managed through Git LFS.
