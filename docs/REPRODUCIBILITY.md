# Reproducibility checklist

- [ ] Record the exact notebook revision and dataset identifier.
- [ ] Record the Python, PyTorch, CUDA, and GPU versions from the Colab session.
- [ ] Preserve seed `42` and the stratified validation split settings.
- [ ] Save the vocabulary, label map, tokenizer configuration, and sequence length.
- [ ] Preserve each model's best validation checkpoint.
- [ ] Preserve each model's training history and official-test predictions.
- [ ] Save the exact metrics CSV and classification reports.
- [ ] Record the chosen deployment model based on validation Macro-F1.
- [ ] Run inference smoke tests against each checkpoint.
- [ ] Never tune on the official test set.

The exported artifact package is the source of truth for serving predictions. Do not change tokenization or vocabulary after training without retraining and documenting a new model version.
