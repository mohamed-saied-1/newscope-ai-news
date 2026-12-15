# Backend source goes here

Add the FastAPI application and inference integration from the NEWSCOPE project workspace. Keep the following rules:

- Load the exact exported inference module and checkpoints.
- Load checkpoints once at startup and call models in evaluation mode.
- Expose health, model metadata, predict, compare, metrics, history, dataset summary, and batch endpoints.
- Validate inputs and return explicit errors when artifacts are absent.
- Never hardcode predictions or benchmark metrics.
