"""Fresh Lean proof of the binary GL3 Cartan graph-image bound.

This proves the standalone coordinate graph theorem and weighted-coordinate
identity, not the full original-factor Cartan-code obstruction. No CNF or
production object is changed.
"""
import argparse
import datetime
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import time

ROOT = Path(__file__).resolve().parents[2]
REL = Path("lean/sl3_F_2/semisimple_Cartan_cross_kernel_weighted_obstruction_F2/Graph.lean")
LEAN = Path("/hdd/math/wan-chan-ranks/.work/agent3/lean-4.34.1-linux/bin/lean")
MATHLIB = Path("/tmp/sl3rank-mathlib-4.34.1")
STD = {"propext", "Classical.choice", "Quot.sound"}
DATA = Path("proofs/sl3_F_2/semisimple_Cartan_cross_kernel_weighted_obstruction_F2/data.json")
DATA_SHA = "722725923339d31b575a3900be0f27ebf500c6501af1fd1372a94996e54aba0c"


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def utc():
    return datetime.datetime.now(datetime.timezone.utc).isoformat()


def closure(source):
    todo = [source]
    pins = {}
    while todo:
        path = todo.pop()
        key = str(path.relative_to(ROOT))
        if key in pins:
            continue
        pins[key] = sha(path)
        for name in re.findall(r"^import ([\w.]+)$", path.read_text(), re.M):
            dep = ROOT/"lean"/Path(*name.split(".")).with_suffix(".lean")
            if dep.is_file():
                todo.append(dep)
    return pins


def calibrate():
    assert sha(ROOT/DATA) == DATA_SHA
    data = json.loads((ROOT/DATA).read_text())
    expected = {tuple(row["quotient_graph_images3"]): row
                for row in data["all168_invertible_quotient_graph_maps"]}

    def span(rows):
        values = {0}
        for row in rows:
            values |= {v ^ row for v in tuple(values)}
        return values

    axes = [(0, 1), (0, 2), (1, 0), (1, 2), (2, 0), (2, 1)]
    count = 0
    census = {}
    for a in range(8):
        for b in range(8):
            for c in range(8):
                if len(span([a, b, c])) != 8:
                    continue
                outputs = []
                for x in range(1, 8):
                    image = (a if x & 1 else 0) ^ (b if x & 2 else 0) ^ (c if x & 4 else 0)
                    outputs.append(sum((((x >> i) & 1) & ((image >> j) & 1)) << k
                                       for k, (i, j) in enumerate(axes)))
                record = expected[(a, b, c)]
                assert outputs == record["seven_cross_images_in_independent_offdiagonal_coordinates"]
                dimension = len(span(outputs)).bit_length()-1
                assert dimension >= 3 and dimension == record["image_span_rank"]
                census[dimension] = census.get(dimension, 0)+1
                count += 1
    assert count == len(expected) == 168
    assert census == {3: 1, 4: 18, 5: 87, 6: 62}
    return dict(all_binary_linear_maps_covered=512, invertible_maps=168,
                all_eight_inputs_in_Lean=True, seven_nonzero_inputs_calibrated=True,
                actual_reviewed_coordinate_order_matches=True, cross_image_rank_census=census)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--result", type=Path, required=True)
    parser.add_argument("--cpu", type=int, default=56)
    args = parser.parse_args()
    output = ROOT/args.output
    output.mkdir(parents=True, exist_ok=True)
    assert not (output/"Graph.olean").exists(), "Fresh output object required"
    pins = closure(ROOT/REL)
    reproducer_sha = sha(__file__)
    calibration = calibrate()
    paths = [ROOT/"lean/.lake/build/lib/lean", MATHLIB/".lake/build/lib/lean"]
    paths += sorted((MATHLIB/".lake/packages").glob("*/.lake/build/lib/lean"))
    env = dict(os.environ, LEAN_PATH=":".join(map(str, paths)))
    start = utc()
    tick = time.monotonic()
    cp = subprocess.run(["taskset", "-c", str(args.cpu), str(LEAN), "-o", str(output/"Graph.olean"), str(ROOT/REL)],
                        cwd=ROOT, env=env, capture_output=True, text=True)
    text = cp.stdout+cp.stderr
    (output/"Graph.log").write_text(text)
    assert cp.returncode == 0 and "error:" not in text and "sorryAx" not in text, text[-10000:]
    parsed = [{x.strip() for x in raw.split(",")} for raw in
              re.findall(r"depends on axioms:\s*\[([^]]*)\]", text, re.S)]
    assert parsed == [STD, STD, STD, STD], parsed
    for path, expected in pins.items():
        assert sha(ROOT/path) == expected, path
    assert sha(__file__) == reproducer_sha
    report = dict(status="STANDALONE_BINARY_CARTAN_GL3_GRAPH_IMAGE_RANK_GE_THREE_LEAN_PASS",
                  started_utc=start, stopped_utc=utc(), elapsed_seconds=time.monotonic()-tick,
                  formal_source_hashes=pins, reproducer=str(Path(__file__).relative_to(ROOT)),
                  reproducer_sha256=reproducer_sha, reviewed_data_sha256=DATA_SHA,
                  calibration=calibration, qualified_axioms=sorted(STD), new_native_premises=0,
                  theorem_names=["Sl3Rank.CartanGraph.graph_rank_ge_three",
                                 "Sl3Rank.CartanGraph.graph_image_dimension_ge_three",
                                 "Sl3Rank.CartanGraph.graph_not_in_dimension_two",
                                 "Sl3Rank.CartanGraph.weighted_coordinate_product"],
                  arbitrary_full_rank_binary_matrix=True, arbitrary_two_dimensional_target_subspace=True,
                  complete_actual_Cartan_code_obstruction_formalized=False,
                  actual_sl3_matching_axes_and_six_independent_images_bridge_formalized=False,
                  extension_field_formalization=False, production_changed=False, global_rank_claim=None,
                  rebuilt_olean_sha256=sha(output/"Graph.olean"), compile_log_sha256=sha(output/"Graph.log"))
    result = ROOT/args.result
    result.parent.mkdir(parents=True, exist_ok=True)
    result.write_text(json.dumps(report, indent=2)+"\n")
    print(json.dumps({k: v for k, v in report.items() if k != "formal_source_hashes"}, indent=2))


if __name__ == "__main__":
    main()
