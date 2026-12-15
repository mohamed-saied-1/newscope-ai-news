# Results and benchmark provenance

## Screenshot-reported snapshot

The screenshots supplied with the project on 15 December 2026 show the following values for the official test split:

| Model | Accuracy | Macro-F1 | Macro Precision | Macro Recall | Macro ROC-AUC (OvR) |
|---|---:|---:|---:|---:|---:|
| RNN | 0.9226315789 | 0.9225821618 | 0.9233616957 | 0.9226315789 | 0.9882029548 |
| GRU | 0.9219736842 | 0.9216486605 | 0.9216498815 | 0.9219736842 | 0.9880042705 |
| LSTM | 0.9168421053 | 0.9166577283 | 0.9165782482 | 0.9168421053 | 0.9880239151 |

## Provenance warning

These values were transcribed from the supplied local application screenshot `04-exported-test-metrics.png`, which identifies `metrics/model_comparison_test_metrics.csv` as the source of exact exported values. The CSV and model artifacts were not included with the screenshots. Therefore, this file records screenshot provenance only; it is not an independent reproduction or audit of the model run.

Before publishing a release or citing these results:

1. Add the matching `model_comparison_test_metrics.csv` and run configuration to `reports/`.
2. Confirm that row ordering, metric names, and checkpoint hashes match the app screenshots.
3. Add the notebook output or run manifest to identify the exact training run.
4. Regenerate the README chart from the committed CSV.

Do not modify the official test set or tune hyperparameters against its results.
