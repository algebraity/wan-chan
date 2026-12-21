"""Freeze the complete selected-profile/outside-frame balanced-ten query input."""
from itertools import product
import hashlib
import json
from pathlib import Path
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def compositions(n, k):
    if k == 1:
        yield (n,)
        return
    for i in range(n+1):
        for rest in compositions(n-i, k-1):
            yield (i,)+rest


def build():
    names = {
        "semisimple_minimal12_rank7_count_diagnostic18/data.json":
            "959685faf8bc07b68ae683a45513329dddfc07777834ebfa4f433bb19c8bf7a7",
        "semisimple_minimal12_six_completion_query18/input.json":
            "b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44",
        "semisimple_minimal12_six_completion_query18/query.py":
            "c19d92e231389e45dc1c5ac28c5fa533f9293f1d992757ed653f7a501725e20e",
        "semisimple_near5_thirteen_balanced_ten_normal_forms18/data.json":
            "c256879e382fc70242e52741e416f65147050a0ce5bf1d74b18c66eaed45032c",
        "semisimple_near5_thirteen_balanced_ten_normal_forms18/verify.py":
            "03f90aec8a5c16c4da45723cc16ec2b555f8b06087394d726d56f59df3ecc482",
        "semisimple_near5_thirteen_balanced_point_upper10_18/data.json":
            "a6fd449f2bbc6a0a5991591f6af4aa76562bbe4df66e53907e03cfecb9a46d7a",
    }
    deps = {str((P/name).relative_to(ROOT)): digest for name, digest in names.items()}
    for name, digest in deps.items():
        assert sha(ROOT/name) == digest, name
    count = json.loads((P/"semisimple_minimal12_rank7_count_diagnostic18/data.json").read_text())
    old = json.loads((P/"semisimple_minimal12_six_completion_query18/input.json").read_text())
    normal = json.loads((P/"semisimple_near5_thirteen_balanced_ten_normal_forms18/data.json").read_text())
    for name, digest in old["dependencies"].items():
        assert sha(ROOT/name) == digest, name
    for name, digest in normal["dependencies"].items():
        assert sha(ROOT/name) == digest, name
    x, regular = 4, 11
    groups = [[q for q in range(1, 16) if
               ((q & x).bit_count() % 2, (q & regular).bit_count() % 2) == pair]
              for pair in ((1, 0), (1, 1), (0, 1))]
    assert all(len(g) == 4 for g in groups)
    counts = []
    stages = dict(total=0, point_failures=0, pencil_failures=0, FLAG5_failures=0)
    for a, b, c in product(compositions(5, 4), compositions(5, 4), compositions(3, 4)):
        ns = [0]*15
        for group, multiplicities in zip(groups, (a, b, c)):
            for q, n in zip(group, multiplicities):
                ns[q-1] = n
        stages["total"] += 1
        weights = [sum(n*((q & u).bit_count() % 2) for q, n in enumerate(ns, 1))
                   for u in range(1, 16)]
        if any(w < f for w, f in zip(weights, count["point_floors15"])):
            stages["point_failures"] += 1
            continue
        if any(13-sum(ns[q-1] for q in r["zero_covectors"]) < r["lower"]
               for r in count["all35_actual_pencil_records"]):
            stages["pencil_failures"] += 1
            continue
        if any(weights[u-1] == 5 for u in count["FLAG_locals"]):
            stages["FLAG5_failures"] += 1
            continue
        counts.append(ns)
    counts.sort()
    assert stages["total"] == 62720 and len(counts) == len({tuple(ns) for ns in counts}) == 309
    profiles = [[q for q, n in enumerate(ns, 1) for _ in range(n)] for ns in counts]
    assert all(len(p) == 13 for p in profiles)
    canonical = next(r for r in normal["all28_actual_SEM_records"] if r["SEM_input"] == 64)
    assert len(canonical["all168_binary_fiveframe_records"]) == 168
    return dict(
        scope="Complete necessary balanced SEM13 k10 full18 query partition; no solver result; independent audit and Lean pending",
        query_source_sha256=sha(HERE/"query.py"), prepare_source_sha256=sha(Path(__file__)),
        dependencies=deps, actual_tau512=old["actual_tau512"],
        W_basis=[1, 4, 64, 128], regular_pair=[133, 197],
        all28_actual_SEM_normalizations=old["all28_actual_SEM_normalizations"],
        all35_actual_pencil_records=count["all35_actual_pencil_records"],
        point_floors15=count["point_floors15"], FLAG_locals=count["FLAG_locals"],
        complete_profile_count_stages=stages,
        selected_profile_counts309=counts, selected_profiles309=profiles,
        canonical_outside_normal_form=canonical,
        parameter_cases=309*168, independent_factor_bits=248, actual_equations=512,
        optional_inside_nine_source="semisimple_near5_thirteen_balanced_ten_normal_forms18",
        actual_tau19_terms=old["actual_tau19_terms"],
        count_cover_uses_analytic_noFLAG5=True,
        source_factors_zero_and_repeats_allowed_in_relaxation=True,
        actual_full_decomposition_coverage_Lean_pending=True,
        no_rank_or_extension_field_claim=True)


def main():
    tick = time.monotonic()
    data = build()
    (HERE/"input.json").write_text(json.dumps(data, indent=2)+"\n")
    print(json.dumps(dict(status="BALANCED_SEM13_TEN_QUERY_INPUT_PREPARED_INDEPENDENT_REVIEW_PENDING",
                         input_sha256=sha(HERE/"input.json"), cases=data["parameter_cases"],
                         profile_stages=data["complete_profile_count_stages"],
                         seconds=time.monotonic()-tick)))


if __name__ == "__main__":
    main()
