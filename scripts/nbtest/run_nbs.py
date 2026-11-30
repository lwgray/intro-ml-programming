"""Execute course notebooks inside the course container and report results.

Usage (inside the container): python run_nbs.py <notebook paths relative to /intro-ml-programming>...
Executed copies go to /tmp/nbtest/; the student's files are never overwritten.
A summary line per notebook is appended to /tmp/nbtest/results.jsonl.
"""
import json
import re
import sys
import time
import traceback
from pathlib import Path

import nbformat
from nbclient import NotebookClient

ROOT = Path("/intro-ml-programming")
OUT = Path("/tmp/nbtest")
OUT.mkdir(parents=True, exist_ok=True)
BLANK = re.compile(r"_{3,}")  # only real fill-in blanks; "# TODO" comments are not blanks


def run(rel):
    path = ROOT / rel
    nb = nbformat.read(path, as_version=4)
    client = NotebookClient(nb, timeout=3600, kernel_name="python3",
                            allow_errors=True, resources={"metadata": {"path": str(path.parent)}})
    t0 = time.time()
    status, detail = "passed", ""
    try:
        client.execute()
    except Exception as e:  # kernel death, timeout
        status, detail = "crashed", f"{type(e).__name__}: {str(e)[:300]}"
    errors = []
    for i, c in enumerate(nb.cells):
        if c.cell_type != "code":
            continue
        for o in c.get("outputs", []):
            if o.get("output_type") == "error":
                errors.append({"cell": i, "ename": o.get("ename"), "evalue": str(o.get("evalue"))[:300],
                               "blank_cell": bool(BLANK.search(c.source)), "src": c.source[:200]})
    if errors and status == "passed":
        status = "errors"
    first_real = next((e for e in errors if not e["blank_cell"]), None)
    rec = {"nb": rel, "status": status, "secs": round(time.time() - t0), "n_errors": len(errors),
           "n_blank_errors": sum(e["blank_cell"] for e in errors), "first_error": errors[0] if errors else None,
           "first_nonblank_error": first_real, "detail": detail}
    nbformat.write(nb, OUT / rel.replace("/", "__"))
    with open(OUT / "results.jsonl", "a") as f:
        f.write(json.dumps(rec) + "\n")
    print(f"[{status}] {rel} ({rec['secs']}s, errors={len(errors)}, blank={rec['n_blank_errors']})", flush=True)


for rel in sys.argv[1:]:
    try:
        run(rel)
    except Exception:
        with open(OUT / "results.jsonl", "a") as f:
            f.write(json.dumps({"nb": rel, "status": "runner_error", "detail": traceback.format_exc()[-500:]}) + "\n")
        print(f"[runner_error] {rel}", flush=True)
print("ALL DONE", flush=True)
