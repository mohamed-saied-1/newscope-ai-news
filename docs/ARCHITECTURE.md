# NEWSCOPE architecture

## End-to-end flow

```mermaid
flowchart LR
    A[AG News] --> B[Data validation]
    B --> C[Train / validation / official test]
    C --> D[Tokenization and vocabulary]
    D --> E[Integer sequences]
    E --> F[Shared embedding]
    F --> R[RNN]
    F --> G[GRU]
    F --> L[LSTM]
    R --> M[Metrics and checkpoints]
    G --> M
    L --> M
    M --> I[Inference module]
    I --> API[FastAPI API]
    API --> UI[React dashboard]
    UI --> V[Prediction and analytics views]
```

## Application boundary

The training pipeline exports checkpoints and the exact preprocessing configuration. The application must load those artifacts rather than reimplementing tokenization or silently changing the architecture. The API should load checkpoints once at startup and expose prediction, model metadata, metrics, history, and batch-classification routes.

The full application source is not included in this repository starter snapshot; the collector script gathers it from the local project directory before the first public push.

## Data flow invariants

1. The official test set remains separate from training and model selection.
2. The vocabulary is built from training text only.
3. All model architectures consume the same encoded representation.
4. The default model is selected using validation Macro-F1.
5. Displayed charts must be derived from exported metrics and history files.
