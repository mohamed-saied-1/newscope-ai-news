# Dataset and methodology

## Dataset

- Dataset identifier: `fancyzhx/ag_news`
- Task: four-class news topic classification
- Official train split: 120,000 examples
- Official test split: 7,600 examples
- Classes: World, Sports, Business, Sci/Tech

The Colab notebook checks the expected split sizes before proceeding.

## Split policy

A stratified 10% validation partition is taken from the official training split using random seed `42`. The official test split is not used for vocabulary construction, early stopping, checkpoint selection, or hyperparameter tuning.

## Text preparation

The current notebook lowercases text and uses a regular-expression tokenizer that preserves alphabetic tokens, numbers, apostrophe-containing words, and punctuation. The vocabulary is created from training text only, with a configured frequency threshold and maximum vocabulary size. Padding and unknown-token indices are recorded in the exported configuration.

## Model family

All candidates use a shared embedding configuration and a bidirectional recurrent layer. The recurrent layer is switched among Simple RNN, GRU, and LSTM. The comparison should be interpreted as an experiment under this chosen setup, not as a universal ranking of the architectures.

## Evaluation

Report at least:

- Accuracy
- Macro-F1 and weighted F1
- Macro precision and recall
- Per-class precision, recall, and F1
- Confusion matrices
- Macro one-vs-rest ROC-AUC when calculable
- Parameter counts and best validation epoch

Always label whether a metric comes from validation or the official test split.
