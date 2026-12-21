"""Prepare FLAG own-point-five implies own-radical-live-sixteen guards.

Only the raw 432 factor bits and fresh circuit variables are referenced.
The actual theorem is FlagStrict.five_own_live_sixteen; admission is separate.
"""
import argparse
import hashlib
import json
from pathlib import Path

import pencil_capacity18 as circuits
from flag_six_common_lines_capacity18 import DATA, DATA_SHA, Encoder
from ram_cdcl import REPO

START = 1106752


def build(start=START, raw=None):
    assert start >= 432
    assert hashlib.sha256(DATA.read_bytes()).hexdigest() == DATA_SHA
    rows = json.loads(DATA.read_text())["flag_directions"]
    assert len(rows) == 21 and [r["x"] for r in rows] == sorted(r["x"] for r in rows)
    if raw is not None:
        assert len(raw) == 18 and all(len(r) == 24 and set(r) <= {0, 1} for r in raw)
    enc = Encoder(start, raw)
    guards = []
    records = []
    for mode in range(3):
        for flag in rows:
            inputs = [list(range(24*t+8*mode+1, 24*t+8*mode+9)) for t in range(18)]
            active = [circuits.evaluation(enc, bits, flag["x"]) for bits in inputs]
            high = enc.thresholds(active, 6)
            low = enc.thresholds([-v for v in active], 14)
            live = []
            for bits in inputs:
                projections = [circuits.evaluation(enc, bits, w) for w in flag["radical_basis"]]
                # OR via De Morgan, preserving the inherited AND gate clauses.
                zero = -projections[0]
                for value in projections[1:]:
                    zero = enc.AND(zero, -value)
                live.append(-zero)
            live16 = enc.thresholds(live, 16)[16]
            guard = [low[14], high[6], live16]
            guards.append(guard)
            records.append(dict(mode=mode, flag=flag["x"], guard=guard))
    preliminary = len(enc.clauses)
    enc.clauses.extend(guards)
    counts = dict(flag_inputs=21, selected_mode_triggers=63,
                  circuit_clauses=preliminary, positive_live16_guards=len(guards),
                  new_variables=enc.n-start, appended_clauses=len(enc.clauses),
                  free_witness_variables=0, radical_live_floor_under_trigger=16)
    return enc, counts, records


def controls():
    """Explicit circuit extensions, including triggered and bypass examples."""
    positive = [105, 243, 9, 239, 95, 150, 70, 184, 212, 252, 210, 64, 98, 36, 238, 242, 0, 0]
    examples = [([1]*4+[0]*14, True, "weight-four bypass"),
                ([1]*6+[0]*12, True, "weight-six bypass"),
                ([1]*5+[0]*13, False, "five-live negative intended extension")]
    output = []
    for selected in range(3):
        for columns, expect, label in examples + [(positive, True, "point-five and radical-sixteen")]:
            raw = [[int(mode == selected and (columns[t] >> bit) & 1)
                    for mode in range(3) for bit in range(8)] for t in range(18)]
            enc, counts, records = build(432, raw)
            assert all(v in enc.model for v in range(1, enc.n+1))
            failed = [i for i, clause in enumerate(enc.clauses)
                      if not any(enc.value(lit) for lit in clause)]
            assert all(i >= counts["circuit_clauses"] for i in failed)
            assert (not failed) == expect
            output.append(dict(selected_mode=selected, example=label,
                clauses_checked=len(enc.clauses), all_variables_assigned=True,
                intended_extension_satisfies_tail=not failed,
                expected=expect, failed_guard_count=len(failed),
                solver_called=False, actual_full_tensor_witness_claim=False,
                negative_CNF_UNSAT_claim=False))
    return output


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", required=True)
    parser.add_argument("--audit-out", required=True)
    args = parser.parse_args()
    enc, counts, _ = build()
    assert counts["positive_live16_guards"] == 63
    assert all(1 <= abs(lit) <= 432 or START < abs(lit) <= enc.n
               for clause in enc.clauses for lit in clause)
    sources = [Path(__file__), Path(circuits.__file__),
               REPO/"code/sl3_F_2/flag_six_common_lines_capacity18.py",
               REPO/"code/sat/check_centralizer.py", DATA]
    packet = dict(rank=18, start_var=START, variables=enc.n, clauses=enc.clauses,
        counts=counts, status="PREPARED_NOT_ADMITTED",
        actual_Lean_theorem="Sl3Rank.Sl3.FlagStrict.five_own_live_sixteen",
        full_CNF_Lean_bridge_pending=True,
        source_sha256={str(p.relative_to(REPO)): hashlib.sha256(p.read_bytes()).hexdigest()
                       for p in sources})
    output = Path(args.out)
    output.write_text(json.dumps(packet, separators=(",", ":"))+"\n")
    report = {k: v for k, v in packet.items() if k != "clauses"}
    report.update(packet_sha256=hashlib.sha256(output.read_bytes()).hexdigest(),
                  synthetic_intended_controls=controls(), production_admitted=False,
                  global_rank_claim=None)
    Path(args.audit_out).write_text(json.dumps(report, indent=2)+"\n")
    print(json.dumps({k: v for k, v in report.items() if k != "synthetic_intended_controls"}, indent=2))


if __name__ == "__main__":
    main()
