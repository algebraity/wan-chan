#!/usr/bin/env python3
"""Deterministic, reviewed clause generators for incremental search packets."""
import argparse
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from encode import CNF, encode

ROOT = Path(__file__).resolve().parents[2]
PURE_MASKS = [5, 10, 15, 17, 20, 21, 27, 30, 34,
              39, 40, 42, 45, 51, 54, 57, 60, 63]


def ordered(cnf, x, y):
    """Unsigned x <= y, with least significant bit at index zero.

    Every conditional clause forbids x_j=1,y_j=0 only when all more
    significant bits agree. Prefix auxiliaries are fully defined by gates.
    """
    if len(x) != len(y) or not x:
        raise ValueError("incompatible bit words")
    cnf.add(-x[-1], y[-1])
    if len(x) == 1:
        return
    prefix = -cnf.xor(x[-1], y[-1])
    for j in range(len(x)-2, -1, -1):
        cnf.add(-prefix, -x[j], y[j])
        if j:
            equal_bit = -cnf.xor(x[j], y[j])
            prefix = cnf.conjunction(prefix, equal_bit)


def sorting_packet(n=6, rank=11):
    base, factors = encode(n, rank)
    extra = CNF()
    extra.variables = base.variables
    for t in range(rank-1):
        ordered(extra, factors[0][t], factors[0][t+1])
    return {"name": "summand_sorting", "dimension": n, "rank": rank,
            "tensor": "cyclic", "variables": extra.variables,
            "clauses": extra.clauses, "lean_verified": True,
            "lean_artifacts": ["lean/C_6_2/summand_sorting/Sorting.lean",
                               "lean/C_6_2/summand_sorting/Comparator.lean",
                               "lean/C_6_2/summand_sorting/semantics.md"]}


def comparator_calibration(n=6):
    """Exhaustively check every input pair and the actual emitted clauses.

    An independent extension calculation follows the documented allocation
    order, assigning each XOR and prefix auxiliary. For each of the 4096
    input pairs, accepting these clauses agrees exactly with unsigned <=.
    Gate definitions guarantee uniqueness of the auxiliary assignment.
    """
    cnf = CNF()
    x, y = [cnf.new() for _ in range(n)], [cnf.new() for _ in range(n)]
    ordered(cnf, x, y)
    for a in range(1 << n):
        for b in range(1 << n):
            values = {x[i]: bool((a >> i) & 1) for i in range(n)}
            values.update({y[i]: bool((b >> i) & 1) for i in range(n)})
            next_var = 2*n + 1
            if n > 1:
                difference = bool(((a >> (n-1)) ^ (b >> (n-1))) & 1)
                values[next_var] = difference
                next_var += 1
                prefix = not difference
                for j in range(n-2, 0, -1):
                    difference = bool(((a >> j) ^ (b >> j)) & 1)
                    values[next_var] = difference
                    next_var += 1
                    prefix = prefix and not difference
                    values[next_var] = prefix
                    next_var += 1
            assert set(values) == set(range(1, cnf.variables+1))
            satisfied = all(any(values[abs(lit)] == (lit > 0) for lit in clause)
                            for clause in cnf.clauses)
            if satisfied != (a <= b):
                raise AssertionError(f"comparator rejected at {a}, {b}")
    return {"input_pairs_checked": 1 << (2*n), "variables": cnf.variables,
            "clauses": len(cnf.clauses), "result": "all comparisons match"}


def restrict_masks(cnf, word, allowed):
    """One clause excludes each disallowed complete Boolean word."""
    for mask in range(1 << len(word)):
        if mask not in allowed:
            cnf.add(*(var if not (mask >> i) & 1 else -var
                      for i, var in enumerate(word)))


def pure_input_packet():
    _, factors = encode()
    extra = CNF()
    extra.variables = sorting_packet()["variables"]
    for slot in (0, 1):
        for word in factors[slot]:
            restrict_masks(extra, word, PURE_MASKS)
    modules = ["Data", "GlobalData", "WeightedCode", "CodeBridge", "Interface",
               "MaskTools", "Certificate", "Exclusion"]
    return {"name": "pure_crt_input_masks", "dimension": 6, "rank": 11,
            "tensor": "cyclic", "variables": extra.variables,
            "clauses": extra.clauses, "lean_verified": True,
            "lean_artifacts": [f"lean/C_6_2/pure_crt_factor_constraints/{m}.lean"
                               for m in modules] +
                              ["lean/C_6_2/pure_crt_factor_constraints/semantics.md"]}


def pure_output_packet():
    _, factors = encode()
    extra = CNF()
    extra.variables = sorting_packet()["variables"]
    for word in factors[2]:
        restrict_masks(extra, word, PURE_MASKS)
    return {"name": "pure_crt_output_masks", "dimension": 6, "rank": 11,
            "tensor": "cyclic", "variables": extra.variables,
            "clauses": extra.clauses, "lean_verified": True,
            "lean_artifacts": ["lean/C_6_2/pure_crt_output_constraints/Output.lean",
                               "lean/C_6_2/pure_crt_output_constraints/semantics.md",
                               "lean/C_6_2/pure_crt_factor_constraints/Blocking.lean"]}


def membership_calibration():
    cnf = CNF()
    word = [cnf.new() for _ in range(6)]
    restrict_masks(cnf, word, PURE_MASKS)
    for mask in range(64):
        values = {var: bool((mask >> i) & 1) for i, var in enumerate(word)}
        satisfied = all(any(values[abs(lit)] == (lit > 0) for lit in clause)
                        for clause in cnf.clauses)
        assert satisfied == (mask in PURE_MASKS), mask
    return {"input_masks_checked": 64, "clauses_per_word": len(cnf.clauses),
            "result": "exactly the18 Lean-permitted masks accepted"}


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--calibrate", action="store_true")
    parser.add_argument("--sorting-output", type=Path)
    parser.add_argument("--pure-input-output", type=Path)
    parser.add_argument("--pure-output-output", type=Path)
    args = parser.parse_args()
    if args.calibrate:
        print(json.dumps(comparator_calibration()))
        print(json.dumps(membership_calibration()))
    for destination, generator in ((args.sorting_output, sorting_packet),
                                   (args.pure_input_output, pure_input_packet),
                                   (args.pure_output_output, pure_output_packet)):
        if destination is None:
            continue
        packet = generator()
        if not all((ROOT / p).is_file() for p in packet["lean_artifacts"]):
            raise ValueError("sorting formalization is not yet complete")
        temporary = destination.with_suffix(".tmp")
        temporary.write_text(json.dumps(packet)+"\n")
        temporary.replace(destination)
        print(json.dumps({"variables": packet["variables"],
                          "additional_clauses": len(packet["clauses"])}))
