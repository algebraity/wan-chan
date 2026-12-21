"""Build the no-FLAG-five/live-fourteen suffix in RAM only.

The two point literals are copied from the immutable stage-seventeen counter
allocation. All new live gates read the same raw eighteen ordered factors.
This module never changes production metadata and never writes CNF clauses.
"""
import argparse
import hashlib
import importlib.util
import json
from pathlib import Path

import pencil_capacity18 as circuits
import flag_near5_live16_capacity18 as cached
from flag_six_common_lines_capacity18 import DATA, DATA_SHA, Encoder
from ram_cdcl import REPO

START = 1143112
CACHED_SHA = "eb90c0c451a9616d96cdd86db88caa4a1d58e80da0380e3d5a62183387fc6cc4"


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def flag_rows():
    assert sha(DATA) == DATA_SHA
    rows = json.loads(DATA.read_text())["flag_directions"]
    assert len(rows) == 21 and [r["x"] for r in rows] == sorted(r["x"] for r in rows)
    return rows


def build(raw=None):
    assert sha(cached.__file__) == CACHED_SHA
    old, _, records = cached.build(raw=raw)
    assert old.n == START
    point = [r["guard"][:2] for r in records]
    assert len(point) == 63
    assert all(cached.START < z <= START for c in point for z in c)
    enc = Encoder(START, raw)
    if raw is not None:
        enc.model.update(old.model)
    live = []
    origins = []
    for mode in range(3):
        for flag in flag_rows():
            bits = [list(range(24*t+8*mode+1, 24*t+8*mode+9)) for t in range(18)]
            values = []
            for row in bits:
                projections = [circuits.evaluation(enc, row, w) for w in flag["radical_basis"]]
                zero = -projections[0]
                for value in projections[1:]:
                    zero = enc.AND(zero, -value)
                values.append(-zero)
            z = enc.thresholds(values, 14)[14]
            live.append([z])
            origins.append(dict(mode=mode, flag=flag["x"], radical_basis=flag["radical_basis"],
                                point_guard=point[len(origins)], live_guard=[z]))
    circuit = len(enc.clauses)
    enc.clauses.extend(point + live)
    assert all(1 <= abs(z) <= 432 or cached.START < abs(z) <= START or
               START < abs(z) <= enc.n for c in enc.clauses for z in c)
    return enc, dict(start_var=START, variables=enc.n, new_variables=enc.n-START,
                     circuit_clauses=circuit, point_clauses=63, live_clauses=63,
                     appended_clauses=len(enc.clauses), new_mathematical_witness_variables=0), origins


def semantic(columns, flag):
    dot = lambda a, b: (a & b).bit_count() % 2
    weight = sum(dot(c, flag["x"]) for c in columns)
    live = sum(any(dot(c, w) for w in flag["radical_basis"]) for c in columns)
    return weight != 5, live >= 14


def synthetic_controls():
    out = []
    for mode in range(3):
        for weight in [0, 4, 5, 6, 14, 18]:
            columns = [1]*weight + [0]*(18-weight)
            raw = [[int(m == mode and ((columns[t] >> bit) & 1))
                    for m in range(3) for bit in range(8)] for t in range(18)]
            enc, counts, origins = build(raw)
            assert all(any(enc.value(z) for z in c) for c in enc.clauses[:counts["circuit_clauses"]])
            truths = []
            for record in origins:
                cols = [sum(raw[t][8*record["mode"]+b] << b for b in range(8)) for t in range(18)]
                expected = semantic(cols, {"x": record["flag"], "radical_basis": record["radical_basis"]})
                observed = tuple(any(enc.value(z) for z in record[k]) for k in ["point_guard", "live_guard"])
                assert observed == expected
                truths.extend(observed)
            out.append(dict(selected_mode=mode, repeated_column_weight=weight,
                            circuit_clauses_satisfied=True, direct_guard_truths_checked=126,
                            false_guards=truths.count(False), full_tensor_witness_claim=False,
                            solver_calls=0, CNF_UNSAT_claim=False))
    columns = [250, 32, 201, 221, 20, 158, 214, 43, 244, 206, 206, 160, 100, 13, 124, 104, 189, 179]
    raw = [[(columns[t] >> bit) & 1 for _ in range(3) for bit in range(8)] for t in range(18)]
    enc, counts, origins = build(raw)
    assert all(any(enc.value(z) for z in c) for c in enc.clauses)
    assert all(all(semantic(columns, f)) for f in flag_rows())
    out.append(dict(example="all126guards positive intended extension", columns=columns,
                    all_suffix_clauses_satisfied=True, direct_guard_truths_checked=126,
                    false_guards=0, full_tensor_witness_claim=False, solver_calls=0,
                    CNF_UNSAT_claim=False))
    return out


def actual_D19_control():
    """Check the actual witness and a 19-slot intended gate extension.

    The theorem and cached point allocation above are specific to length18.
    This independent 19-slot circuit checks implementation values; false
    no-five/live-fourteen guards at length19 are recorded, not rejected.
    """
    terms = json.loads((REPO/"data/D19_F2.json").read_text())["terms"]
    assert len(terms) == 19
    raw = [t["a"]+t["b"]+[sum(circuits.GRAM[k][j]*t["c"][j] for j in range(8))%2
                                  for k in range(8)] for t in terms]
    path = REPO/"proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py"
    assert sha(path) == "12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef"
    spec = importlib.util.spec_from_file_location("no5_live14_D19_actual", path)
    actual = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(actual)
    for i in range(8):
        for j in range(8):
            for k in range(8):
                assert sum(t[i]*t[8+j]*t[16+k] for t in raw)%2 == actual.tr(1<<i, 1<<j, 1<<k)
    enc = Encoder(24*19, raw)
    truths = []
    for mode in range(3):
        columns = [sum(t[8*mode+b] << b for b in range(8)) for t in raw]
        for flag in flag_rows():
            bits = [list(range(24*t+8*mode+1, 24*t+8*mode+9)) for t in range(19)]
            active = [circuits.evaluation(enc, row, flag["x"]) for row in bits]
            high = enc.thresholds(active, 6)[6]
            low = enc.thresholds([-z for z in active], 19-4)[19-4]
            live = []
            for row in bits:
                p = [circuits.evaluation(enc, row, w) for w in flag["radical_basis"]]
                zero = -p[0]
                for z in p[1:]:
                    zero = enc.AND(zero, -z)
                live.append(-zero)
            z = enc.thresholds(live, 14)[14]
            observed = (enc.value(low) or enc.value(high), enc.value(z))
            assert observed == semantic(columns, flag)
            truths.append(dict(mode=mode, flag=flag["x"], no_five=observed[0], live_fourteen=observed[1]))
    assert all(any(enc.value(z) for z in c) for c in enc.clauses)
    return dict(actual_trace_tensor_coefficients_checked=512, slots=19,
                separate_19_slot_gate_allocation=True, production_18_slot_counter_literals_reused=False,
                all_gate_clauses_satisfied=True, direct_guard_truths_checked=126,
                false_point_guards=sum(not r["no_five"] for r in truths),
                false_live_guards=sum(not r["live_fourteen"] for r in truths),
                rank18_theorem_applied_to_rank19=False, truth_table=truths,
                solver_calls=0, CNF_UNSAT_claim=False)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--audit-out", required=True)
    args = parser.parse_args()
    enc, counts, origins = build()
    digest = hashlib.sha256()
    digest.update(f"p cnf {enc.n} {len(enc.clauses)}\n".encode())
    for clause in enc.clauses:
        digest.update((" ".join(map(str, clause))+" 0\n").encode())
    sources = [Path(__file__), Path(cached.__file__), Path(circuits.__file__),
               REPO/"code/sl3_F_2/flag_six_common_lines_capacity18.py", DATA]
    report = dict(status="IN_RAM_NO_FLAG_FIVE_LIVE14_SUFFIX_PREPARATION_PASS_ADMISSION_PENDING",
                  counts=counts, suffix_DIMACS_sha256=digest.hexdigest(),
                  source_sha256={str(p.relative_to(REPO)): sha(p) for p in sources},
                  cached_counter_origins=origins, synthetic_controls=synthetic_controls(),
                  actual_D19_control=actual_D19_control(), CNF_or_proof_history_written_to_disk=False,
                  production_admitted=False, global_rank_claim=None)
    Path(args.audit_out).write_text(json.dumps(report, indent=2)+"\n")
    print(json.dumps({k: v for k, v in report.items()
                      if k not in ["cached_counter_origins", "synthetic_controls", "actual_D19_control"]}, indent=2))


if __name__ == "__main__":
    main()
