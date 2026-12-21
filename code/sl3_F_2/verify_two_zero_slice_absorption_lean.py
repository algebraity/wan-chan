"""Fresh three-module kernel audit of the near-minimal two-zero-slice core.

This proves generic ordinary binary absorption with exact retained factors.
It does not claim the full physical P3/H4 embedding has been formalized.
"""
import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import time

from verify_cartan_graph_lean import ROOT, LEAN, MATHLIB, STD, closure, sha, utc

REL = Path("lean/sl3_F_2/semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--result", type=Path, required=True)
    parser.add_argument("--cpu", type=int, default=56)
    args = parser.parse_args()
    output = ROOT/args.output
    output.mkdir(parents=True, exist_ok=True)
    assert not (output/"lib").exists(), "Fresh isolated library required"
    sources = [ROOT/REL/(n+".lean") for n in ["MinimalPairs", "ZeroSlices", "Absorption"]]
    pins = closure(sources[-1])
    tools = [Path(__file__), ROOT/"code/sl3_F_2/verify_cartan_graph_lean.py"]
    tool_pins = {str(p.relative_to(ROOT)): sha(p) for p in tools}
    cache = ROOT/"lean/.lake/build/lib/lean"
    lib = output/"lib"
    lib.mkdir()
    for p in cache.iterdir():
        if p.name != "sl3_F_2":
            (lib/p.name).symlink_to(p, target_is_directory=p.is_dir())
    package = lib/"sl3_F_2"
    package.mkdir()
    for p in (cache/"sl3_F_2").iterdir():
        if p.name != REL.name:
            (package/p.name).symlink_to(p, target_is_directory=p.is_dir())
    local = package/REL.name
    local.mkdir()
    paths = [lib, cache, MATHLIB/".lake/build/lib/lean"]
    paths += sorted((MATHLIB/".lake/packages").glob("*/.lake/build/lib/lean"))
    env = dict(os.environ, LEAN_PATH=":".join(map(str, paths)))
    start = utc()
    tick = time.monotonic()
    records = []
    for source in sources:
        began = time.monotonic()
        target = local/(source.stem+".olean")
        cp = subprocess.run(["taskset", "-c", str(args.cpu), str(LEAN), "-o", str(target), str(source)],
                            cwd=ROOT, env=env, capture_output=True, text=True)
        text = cp.stdout+cp.stderr
        (output/(source.stem+".log")).write_text(text)
        assert cp.returncode == 0 and "error:" not in text and "sorryAx" not in text, text[-10000:]
        parsed = [{x.strip() for x in raw.split(",")} for raw in
                  re.findall(r"depends on axioms:\s*\[([^]]*)\]", text, re.S)]
        assert parsed and all(values == STD for values in parsed), parsed
        records.append(dict(source=str(source.relative_to(ROOT)), seconds=time.monotonic()-began,
                            source_sha256=sha(source), rebuilt_olean_sha256=sha(target),
                            compile_log_sha256=sha(output/(source.stem+".log")),
                            exact_standard_three_axiom_gates=len(parsed)))
        print(source.stem, "PASS", records[-1]["seconds"], flush=True)
    for table in [pins, tool_pins]:
        for path, expected in table.items():
            assert sha(ROOT/path) == expected, path
    result = dict(status="GENERIC_NEAR_MINIMAL_BINARY_TWO_ZERO_SLICES_COMMON_ORIGINAL_SLOT_LEAN_PASS",
                  started_utc=start, stopped_utc=utc(), elapsed_seconds=time.monotonic()-tick,
                  records=records, formal_source_hashes=pins, reproducer_source_hashes=tool_pins,
                  qualified_axioms=sorted(STD), new_native_premises=0,
                  theorem="Sl3Rank.Decomp.two_zero_slices_force_common_single_slot",
                  hypotheses=["ordinary binary D has r terms and rank(D.eval)>=r-1",
                              "D.eval has zero contractions at middle x and third z",
                              "both original B(x) and C(z) evaluation words are nonzero"],
                  conclusion="Both original words have the same unique support slot k, and original A_k=0",
                  explicit_absorption_preserves_all_retained_A_and_C=True,
                  all_three_full_pair_families_linear_independent_under_minimality=True,
                  actual_P3H4_geometric_embedding_and_rank8_bridge_formalized=False,
                  complete_actual_P3H4_obstruction_formalized=False,
                  production_changed=False, extension_field_formalization=False, global_rank_claim=None)
    target = ROOT/args.result
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(json.dumps(result, indent=2)+"\n")
    print(json.dumps({k: v for k, v in result.items()
                      if k not in ["records", "formal_source_hashes", "reproducer_source_hashes"]}, indent=2))


if __name__ == "__main__":
    main()
