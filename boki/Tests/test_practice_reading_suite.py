"""Run the three practice reading checks serially under one codex-heavy-task lock."""
from pathlib import Path
from runpy import run_path

if __name__ == "__main__":
    for check in ("test_practice_reading", "test_practice_grounding", "test_practice_choice_policy"):
        run_path(str(Path(__file__).with_name(check + ".py")), run_name="__main__")
