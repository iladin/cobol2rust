#!/usr/bin/env python3
"""hourly_check.py -- one-command health check for the cobol2rust project.

Designed to be run from Windows Task Scheduler every hour. It:
  1. Runs the golden test suite (run_tests.py).
  2. Appends a timestamped status line to logs/hourly.log.
  3. Prints a short status block to stdout (captured in logs/hourly.log too).

Exit code: 0 = all green, 1 = tests failing, 2 = checker/toolchain error.
"""
import os
import re
import subprocess
import sys
import time

ROOT = os.path.dirname(os.path.abspath(__file__))
LOG_DIR = os.path.join(ROOT, "logs")
LOG_FILE = os.path.join(LOG_DIR, "hourly.log")


def run_tests() -> tuple[int, str]:
    proc = subprocess.run(
        [sys.executable, os.path.join(ROOT, "run_tests.py")],
        capture_output=True, text=True, cwd=ROOT, timeout=600,
    )
    return proc.returncode, (proc.stdout or "") + (proc.stderr or "")


def next_step_hint(output: str) -> str:
    """Cheap heuristic: remind the agent which milestone is next."""
    if "10/10" in output or "PASS" in output:
        m = re.search(r"M\d+ (?:IN PROGRESS|NOT STARTED)", output)
        return "suite green; continue with next unchecked ROADMAP item"
    return "suite RED; fix failures before new features"


def main() -> int:
    os.makedirs(LOG_DIR, exist_ok=True)
    stamp = time.strftime("%Y-%m-%d %H:%M:%S")
    lines = [f"=== {stamp} hourly_check ==="]
    try:
        code, out = run_tests()
    except Exception as exc:  # toolchain or python breakage
        lines.append(f"CHECKER ERROR: {exc!r}")
        status = 2
    else:
        summary = [l for l in out.strip().splitlines() if l.strip()][-3:]
        lines.extend(summary)
        lines.append(f"exit={code}  hint: {next_step_hint(out)}")
        status = 0 if code == 0 else 1
    with open(LOG_FILE, "a", encoding="utf-8") as fh:
        fh.write("\n".join(lines) + "\n\n")
    print("\n".join(lines))
    return status


if __name__ == "__main__":
    sys.exit(main())
