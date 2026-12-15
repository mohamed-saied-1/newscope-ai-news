# NEWSCOPE model card

## Summary

NEWSCOPE is a four-class news-topic classifier trained with recurrent neural networks on AG News. It includes Simple RNN, GRU, and LSTM variants.

## Intended use

- Educational demonstrations of recurrent neural networks.
- Comparing recurrent architectures under a shared preprocessing and evaluation protocol.
- Assigning a broad topic label to short news text.

## Out-of-scope use

- Fact-checking or determining whether an article is true.
- Detecting misinformation, political bias, or source reliability.
- Making editorial, financial, legal, or safety-critical decisions.
- Treating model confidence as a calibrated probability.

## Known limitations

- The model reflects the vocabulary, topics, and time period of its training corpus.
- Long articles may be truncated according to the saved maximum sequence length.
- Ambiguous stories may legitimately span several topics while the classifier emits one primary class.
- Distribution shift, new named entities, and changes in news language can reduce performance.
- Performance on AG News does not guarantee performance on other publishers, languages, or current news domains.

## Human oversight

Predictions are suggestions. Users should review uncertain or consequential classifications. The application should display the selected model and its measured evaluation context.
