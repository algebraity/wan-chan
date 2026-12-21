"""Fresh kernel audit of minimal ordinary binary pair-product independence.

This is a generic algebraic foundation, not the complete P3/H4 tensor bridge.
It neither changes production nor reads or writes CNF/proof histories.
"""
import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import time

from verify_cartan_graph_lean import ROOT, LEAN, MATHLIB, STD, closure, sha, utc

REL = Path("lean/sl3_F_2/semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/MinimalPairs.lean")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--result", type=Path, required=True)
    parser.add_argument("--cpu", type=int, default=56)
    args = parser.parse_args()
    output = ROOT/args.output
    output.mkdir(parents=True, exist_ok=True)
    assert not (output/"MinimalPairs.olean").exists(), "Fresh output object required"
    pins = closure(ROOT/REL)
    sources = [Path(__file__), ROOT/"code/sl3_F_2/verify_cartan_graph_lean.py"]
    source_pins = {str(p.relative_to(ROOT)): sha(p) for p in sources}
    paths = [ROOT/"lean/.lake/build/lib/lean", MATHLIB/".lake/build/lib/lean"]
    paths += sorted((MATHLIB/".lake/packages").glob("*/.lake/build/lib/lean"))
    env = dict(os.environ, LEAN_PATH=":".join(map(str, paths)))
    start = utc()
    tick = time.monotonic()
    cp = subprocess.run(["taskset", "-c", str(args.cpu), str(LEAN), "-o", str(output/"MinimalPairs.olean"), str(ROOT/REL)],
                        cwd=ROOT, env=env, capture_output=True, text=True)
    text = cp.stdout+cp.stderr
    (output/"MinimalPairs.log").write_text(text)
    assert cp.returncode == 0 and "error:" not in text and "sorryAx" not in text, text[-8000:]
    parsed = [{x.strip() for x in raw.split(",")} for raw in
              re.findall(r"depends on axioms:\s*\[([^]]*)\]", text, re.S)]
    assert parsed == [STD, STD, STD], parsed
    for table in [pins, source_pins]:
        for path, expected in table.items():
            assert sha(ROOT/path) == expected, path
    result = dict(status="GENERIC_MINIMAL_ORDINARY_BINARY_ALL_PAIR_COLUMNS_LINEAR_INDEPENDENCE_LEAN_PASS",
                  started_utc=start, stopped_utc=utc(), elapsed_seconds=time.monotonic()-tick,
                  formal_source_hashes=pins, reproducer_source_hashes=source_pins,
                  qualified_axioms=sorted(STD), new_native_premises=0,
                  theorems=["Sl3Rank.Decomp.pairColumns_linearIndependent_of_le_rank",
                            "Sl3Rank.Decomp.pair13Columns_linearIndependent_of_le_rank",
                            "Sl3Rank.Decomp.pair23Columns_linearIndependent_of_le_rank"],
                  hypothesis="arbitrary ordinary binary decomposition D of length r with r<=rank(D.eval)",
                  conclusion="all full AB, AC and BC pair-product families are linearly independent",
                  complete_actual_P3H4_obstruction_formalized=False,
                  original_nine_to_eight_absorption_model_bridge_formalized=False,
                  production_changed=False, extension_field_formalization=False, global_rank_claim=None,
                  rebuilt_olean_sha256=sha(output/"MinimalPairs.olean"),
                  compile_log_sha256=sha(output/"MinimalPairs.log"))
    target = ROOT/args.result
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(json.dumps(result, indent=2)+"\n")
    print(json.dumps({k: v for k, v in result.items()
                      if k not in ["formal_source_hashes", "reproducer_source_hashes"]}, indent=2))


if __name__ == "__main__":
    main()
