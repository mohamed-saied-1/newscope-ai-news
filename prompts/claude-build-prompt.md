# CLAUDE MASTER BUILD PROMPT — NEWSCOPE

You are a senior full-stack engineer, ML systems engineer, and product designer. Build a complete, polished, production-style academic project called **NEWSCOPE — AI News Intelligence Studio**.

## 0. Inputs you will receive

1. `newscope_artifacts.zip` exported by the Google Colab training notebook. This is the source of truth for trained model checkpoints, exact vocabulary, preprocessing configuration, measured metrics, label map, training histories, and inference code.
2. `NEWSCOPE_PREMIUM_UI_REFERENCE.png`. This is the visual target. The completed frontend should look as close to this image as practical when viewed at desktop width, while remaining responsive and genuinely interactive.
3. This prompt.

Do not start by inventing mock performance values. First inspect the artifact ZIP, its README, `config.json`, `frontend_summary.json`, test metrics, and `inference.py`. If the ZIP is not present, create the project scaffold but clearly mark ML-dependent sections as awaiting artifacts; do not fabricate a working model or metrics.

## 1. Product definition

NEWSCOPE classifies a news headline/article snippet into exactly four AG News categories:
- World
- Sports
- Business
- Sci/Tech

It provides three independently trained recurrent models:
- Simple RNN
- GRU
- LSTM

Users can classify one text with a selected model, compare all three models on the same input, explore measured benchmark performance, inspect training history, and classify a CSV batch.

This is a news topic classifier, not a fact-checker, sentiment analyzer, news search engine, or generative chatbot. Do not add unsupported claims or features.

## 2. Non-negotiable ML integration rules

- The Colab artifacts are the sole source of truth for inference and benchmark numbers.
- Use the real `inference.py` and checkpoints from the ZIP. Do not rebuild, retrain, substitute, or silently alter the model architecture.
- Preserve exact tokenization, vocabulary, padding index, unknown-token index, maximum sequence length, labels, and model configuration from `config.json` and `vocab.json`.
- Load RNN, GRU, and LSTM checkpoints independently and expose their actual model names.
- Implement a single-model prediction endpoint and a compare-all-models endpoint.
- Return the real predicted class and softmax probabilities from the selected checkpoint.
- Never hardcode or simulate 85%, 90%, 94%, or any other accuracy. Read measured metrics from the exported files.
- If metrics are missing, show an explicit “Not available” state, never a made-up chart.
- If a checkpoint fails to load, return a clear API error and display a useful frontend error state. Do not silently fall back to a different model.
- Do not claim that softmax confidence is calibrated probability. Label it “model confidence (softmax)” or simply “confidence”.
- Do not invent word-level explanations, highlighted “important words”, citations, or causal rationales. The model does not produce those. You may show the text and predicted category/probabilities only.
- In the Model Arena, all metrics must match `metrics/model_comparison_test_metrics.csv` / `frontend_summary.json` exactly. Clearly label them as official test metrics.
- The default model is the model recorded in `best_model_by_validation_macro_f1`; do not choose from the official test set.

## 3. Recommended stack

### Backend
- Python 3.10+
- FastAPI + Uvicorn
- PyTorch
- Pydantic
- pandas for CSV batch processing
- pytest for core API/inference tests

### Frontend
- React + TypeScript + Vite
- Tailwind CSS
- Framer Motion for real motion and page transitions
- Recharts for data visualizations
- Lucide icons
- A small reusable component system; avoid giant monolithic components

Use a clean project structure with `backend/`, `frontend/`, `artifacts/`, `README.md`, and `.env.example`. Keep startup simple for Windows PowerShell.

## 4. Backend requirements

Inspect the ZIP and place its extracted contents under `backend/artifacts/newscope_artifacts/` or another clearly documented path.

Implement these endpoints:

- `GET /api/health` — health, loaded models, device, artifact status.
- `GET /api/models` — available models, default model, measured benchmark metrics.
- `POST /api/predict` — input `{ "text": "...", "model": "best|RNN|GRU|LSTM" }`; return the chosen model, predicted label, confidence, and full four-class probability map.
- `POST /api/predict/compare` — classify the same text with all three models and return each prediction and confidence.
- `GET /api/metrics` — measured test metrics and classification reports.
- `GET /api/history` — training/validation histories for each model.
- `GET /api/dataset/summary` — dataset name, split sizes, labels, vocabulary size and sequence length from artifacts.
- `POST /api/predict/batch` — accept a CSV file with a `text` column; return downloadable CSV with predictions from the selected model. Add file-size and row-count limits and validate the column.

Backend implementation rules:
- Load checkpoints once at startup, not on every request.
- Keep models in `.eval()` and use `torch.inference_mode()`.
- Support CPU and CUDA automatically.
- Reuse the exact inference module. Avoid duplicating or changing the architecture.
- Validate empty text, excessively long input, unknown model names, missing artifacts, and malformed CSV.
- Add CORS for the local Vite dev server only.
- Add a test that loads each checkpoint and predicts a sample string; add tests for invalid/empty text and API metadata.

## 5. Frontend visual direction — follow the attached reference

The reference image is the target, not an optional inspiration. Reproduce its visual hierarchy, spacing, proportions, dark premium atmosphere, and neon accents as closely as possible. Do not replace it with a generic admin dashboard.

Brand: **NEWSCOPE — AI News Intelligence Studio**.

Design language:
- Dark midnight navy background with layered gradients.
- Electric cyan, vivid blue, violet, and restrained magenta accents.
- Glassmorphism cards with translucent surfaces, subtle blur, thin luminous borders, and controlled glow.
- Premium typography, strong visual hierarchy, compact but readable data panels.
- Futuristic globe / global-news visual motif in the hero region. Prefer CSS/SVG or a lightweight decorative asset; do not make the entire app depend on a static screenshot.
- Rounded cards, polished navigation icons, subtle grid/HUD details, and refined spacing.
- Use the provided image as a visual composition guide; build real HTML/CSS/React components.

Desktop reference layout:
1. Fixed left sidebar with NEWSCOPE logo, Overview, Live Classifier, Model Arena, Analytics, Dataset Explorer, Reports, and small system status.
2. Top utility bar with breadcrumb, AG News dataset badge, online/backend status, and profile/avatar placeholder.
3. Hero headline: “Every headline has a signal.” Supporting subtitle: “Understand the world’s news with recurrent neural networks.”
4. Main classifier card with multiline text input, live character count, clear button, model selector, and a glowing “Classify News” action.
5. Prediction result card showing category, confidence, and the probability distribution across all four classes.
6. Model Arena cards for RNN, GRU, and LSTM with real test Accuracy, Macro-F1, Precision, Recall, inference time only if actually measured, and model parameter count if available.
7. Comparison chart using actual metrics only.
8. Dataset distribution card. AG News has four balanced classes in its canonical split; show dataset counts from artifacts/config and label it as dataset composition, not live news trends.
9. Confusion matrix and Evaluation Snapshot panels based on exported test results.
10. Footer note: academic research prototype; predictions are topic suggestions, not verified facts.

Do not show invented values from the reference image. The image is a layout/design mockup; replace its sample numbers with measured exported metrics. Before Colab results exist, show “Awaiting training artifacts”.

## 6. Pages and interactions

### Overview
- Summary cards for available models, categories, dataset size, selected model, and measured best validation model.
- Main classification widget and compact benchmark comparison.

### Live Classifier
- Text area accepts title/body text.
- Model selector: Best model, RNN, GRU, LSTM.
- “Classify News” calls the actual backend.
- Show predicted class, confidence, and probability bars for all four labels.
- “Compare all models” calls compare endpoint and displays a side-by-side result.
- Include sample text chips for each category, but make clear they are examples, not precomputed outputs.
- Add loading, empty, validation, backend-offline, and API-error states.

### Model Arena
- Side-by-side RNN / GRU / LSTM cards.
- Accuracy and Macro-F1 comparison.
- Training curves for train loss, validation loss, and validation Macro-F1 when present.
- Confusion matrix per model.
- Explain the architectural difference in simple terms without claiming one always wins.

### Analytics
- Metric charts, per-class precision/recall/F1, and confusion matrices.
- Display actual values and support units/labels.
- No fake epoch values or animated fake data.

### Dataset Explorer
- AG News category names, official split counts, train/validation/test split policy, vocabulary size, and max sequence length.
- Optional small read-only sample table only if safe examples are included in artifacts; otherwise display dataset metadata only.

### Reports
- Download comparison metrics CSV and classification reports.
- Download confusion matrix CSVs and model prediction file only if included in artifacts.
- Provide a “Project Summary” section based on the measured results.

### About
- Explain the task, dataset, architecture, evaluation protocol, limitations, and responsible use.

## 7. Real animations and motion design

The app must be genuinely animated, not just a static image:
- Page transitions: subtle fade + slide with Framer Motion.
- Sidebar active item: animated pill/gradient indicator.
- Hero globe: slow rotation or orbiting SVG/CSS accents; keep CPU use low.
- Background: very subtle moving gradient / sparse floating particles; avoid performance-heavy canvas.
- Cards: restrained hover lift, border glow, and focus transitions.
- Buttons: gradient hover, soft glow, press feedback, loading spinner.
- Prediction result: animate into view after the real API response.
- Confidence ring: animate to the returned confidence value, not a fabricated number.
- Probability bars: animate from zero to actual API values.
- Charts: animate on first entry and after data loads; never animate fake values.
- Loading state: sleek scanning shimmer / skeleton while awaiting API response.
- Toast notifications for copy/download/errors.
- Respect `prefers-reduced-motion`; reduce or disable non-essential motion when requested.

Keep animations smooth and purposeful. Avoid excessive pulsing, flashing, or distracting motion.

## 8. Responsive behavior and accessibility

- Desktop: match the reference layout.
- Tablet: collapse sidebar into a compact navigation rail or drawer.
- Mobile: single-column layout; classifier before metrics; horizontal model cards only when useful.
- Keyboard-accessible navigation and controls.
- Visible focus states, semantic headings, form labels, sufficient color contrast, and screen-reader labels for charts.
- Do not rely on color alone to distinguish classes.

## 9. Code quality and delivery

- Build the working backend and frontend, not mockups only.
- Use reusable components and typed API response interfaces.
- Handle loading/error/empty states.
- No secrets or API keys are needed.
- Provide `.ps1` PowerShell scripts or exact PowerShell commands for installation and startup.
- Add a `.bat` alternative only if it is genuinely useful.
- Add `README.md` with environment setup, artifact placement, training-artifact contract, API endpoints, frontend startup, and troubleshooting.
- Add `requirements.txt` and frontend `package.json`.
- Run backend tests and frontend typecheck/build. Fix all errors before delivery.
- If you cannot execute a command in your environment, state that explicitly and provide the exact command to run locally.

## 10. Expected final delivery

Return a complete project folder or ZIP with:
- Fully working FastAPI backend connected to the three real checkpoints.
- Fully working React/TypeScript frontend.
- Exact visual match to the supplied NEWSCOPE reference as closely as feasible.
- Real animations and responsive layout.
- Metrics and charts populated from the Colab artifacts only.
- Tests, PowerShell startup scripts, and complete README.

Before finishing, give a concise implementation report listing what was built, which artifacts were loaded, whether all three models passed the smoke test, whether frontend build/typecheck passed, and any remaining limitations.
