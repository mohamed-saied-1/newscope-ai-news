from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REQUIRED = [
    ROOT / "README.md",
    ROOT / "LICENSE",
    ROOT / "notebooks" / "ag-news-rnn-gru-lstm.ipynb",
    ROOT / "assets" / "screenshots" / "01-overview.png",
    ROOT / "assets" / "screenshots" / "02-model-arena.png",
    ROOT / "assets" / "screenshots" / "03-analytics.png",
    ROOT / "assets" / "screenshots" / "04-exported-test-metrics.png",
]


def main() -> int:
    missing = [str(p.relative_to(ROOT)) for p in REQUIRED if not p.is_file()]
    if missing:
        print("Missing required repository files:", *missing, sep="\n- ", file=sys.stderr)
        return 1

    notebook_path = ROOT / "notebooks" / "ag-news-rnn-gru-lstm.ipynb"
    try:
        notebook = json.loads(notebook_path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        print(f"Notebook JSON validation failed: {exc}", file=sys.stderr)
        return 1

    if notebook.get("nbformat") != 4 or not isinstance(notebook.get("cells"), list):
        print("Notebook does not have a valid nbformat v4 structure.", file=sys.stderr)
        return 1

    screenshot_count = len(list((ROOT / "assets" / "screenshots").glob("*.png")))
    print("NEWSCOPE repository validation passed.")
    print(f"Notebook cells: {len(notebook['cells'])}")
    print(f"Screenshots: {screenshot_count}")
    print("Note: this validates repository structure, not model accuracy or notebook execution.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
