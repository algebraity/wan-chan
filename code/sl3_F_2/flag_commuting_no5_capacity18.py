"""Prepare commuting FLAG-five exclusions using admitted stage17 counters.

The cached counter literals retain their exact stage17 allocation. No new
variables are created, and this preparation never changes the manifest.
"""
import argparse
import hashlib
import json
from itertools import combinations, product
from pathlib import Path

import flag_near5_live16_capacity18 as prefix
from flag_six_common_lines_capacity18 import DATA, DATA_SHA
from ram_cdcl import REPO

START = 1143112
PREFIX_SOURCE_SHA = "eb90c0c451a9616d96cdd86db88caa4a1d58e80da0380e3d5a62183387fc6cc4"


def span(rows):
    values = {0}
    for row in rows:
        values |= {v ^ row for v in tuple(values)}
    return values


def build(raw=None):
    assert hashlib.sha256(Path(prefix.__file__).read_bytes()).hexdigest() == PREFIX_SOURCE_SHA
    assert hashlib.sha256(DATA.read_bytes()).hexdigest() == DATA_SHA
    flags = json.loads(DATA.read_text())["flag_directions"]
    enc, _, records = prefix.build(raw=raw)
    assert enc.n == START
    table = {(r["mode"], r["flag"]): r["guard"][:2] for r in records}
    radicals = {r["x"]: span(r["radical_basis"]) for r in flags}
    pairs = [(a["x"], b["x"]) for a, b in combinations(flags, 2)
             if b["x"] in radicals[a["x"]]]
    assert len(pairs) == 42
    assert all(x in radicals[y] for x, y in pairs)
    clauses = [table[m, x] + table[n, y]
               for x, y in pairs for m, n in product(range(3), repeat=2)]
    assert len(clauses) == 378
    assert all(len(c) == 4 and all(prefix.START < v <= START for v in c) for c in clauses)
    return clauses, pairs, enc


def controls():
    positive = [105, 243, 9, 239, 95, 150, 70, 184, 212, 252, 210, 64, 98, 36, 238, 242, 0, 0]
    two_triggers = [189, 85, 185, 49, 101, 254, 82, 158, 118, 30, 52, 184, 136, 208, 124, 124, 148, 116]
    results = []
    for selected in range(3):
        for label, columns, expect in [("single FLAG-five trigger", positive, True),
                                      ("two commuting FLAG-five triggers", two_triggers, False)]:
            raw = [[int(m == selected and (columns[t] >> bit) & 1)
                    for m in range(3) for bit in range(8)] for t in range(18)]
            clauses, _, enc = build(raw)
            assert all(any(enc.value(v) for v in c) for c in enc.clauses)
            failed = [i for i, c in enumerate(clauses) if not any(enc.value(v) for v in c)]
            assert (not failed) == expect and len(failed) == (0 if expect else 1)
            results.append(dict(selected_mode=selected, example=label,
                stage17_intended_extension_satisfies_all_clauses=True,
                pair_guard_clauses_checked=len(clauses), failed_pair_guards=len(failed),
                intended_pair_tail_satisfied=not failed, expected=expect,
                actual_full_tensor_witness_claim=False, CNF_UNSAT_claim=False))
    return results


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", required=True)
    parser.add_argument("--audit-out", required=True)
    args = parser.parse_args()
    clauses, pairs, _ = build()
    sources = [Path(__file__), Path(prefix.__file__), DATA]
    packet = dict(rank=18, start_var=START, variables=START, clauses=clauses,
        counts=dict(new_variables=0, appended_clauses=378, commuting_unordered_FLAG_pairs=42,
                    mode_pairs_per_location_pair=9, all_positive_counter_literals=True),
        commuting_pairs=pairs, status="PREPARED_NOT_ADMITTED",
        full_CNF_Lean_bridge_pending=True,
        source_sha256={str(p.relative_to(REPO)): hashlib.sha256(p.read_bytes()).hexdigest()
                       for p in sources})
    output = Path(args.out)
    output.write_text(json.dumps(packet, separators=(",", ":"))+"\n")
    report = {k: v for k, v in packet.items() if k not in {"clauses", "commuting_pairs"}}
    report.update(packet_sha256=hashlib.sha256(output.read_bytes()).hexdigest(),
                  intended_controls=controls(), production_admitted=False, global_rank_claim=None)
    Path(args.audit_out).write_text(json.dumps(report, indent=2)+"\n")
    print(json.dumps({k: v for k, v in report.items() if k != "intended_controls"}, indent=2))


if __name__ == "__main__":
    main()
