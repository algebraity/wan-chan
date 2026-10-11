#!/usr/bin/env python3
"""Exact support-count clauses; publication requires a reviewed Lean proof.

These clauses are not production constraints merely because this generator
exists. Agent1 must receive Agent3's checked semantic bridge before publishing
the packet. The partition is conditional on the already checked pure masks.
"""
from itertools import combinations
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from encode import CNF, encode
from constraints import PURE_MASKS, sorting_packet

ROOT = Path(__file__).resolve().parents[2]
DUAL_MASKS = [21, 42, 63]
LOCAL_MASKS = [mask for mask in PURE_MASKS if mask not in DUAL_MASKS]


def membership_indicator(cnf, word, allowed):
    """Define one Boolean variable by the complete word's membership.

    For each possible word, its blocking disjunction is false exactly at that
    word. The last literal then forces the indicator to its membership value.
    At every other word that particular clause is automatically satisfied.
    """
    indicator = cnf.new()
    for mask in range(1 << len(word)):
        blocker = [var if not (mask >> i) & 1 else -var
                   for i, var in enumerate(word)]
        cnf.add(*blocker, indicator if mask in allowed else -indicator)
    return indicator


def at_least(cnf, literals, minimum):
    """Every n-k+1 positions contain a true literal, iff at least k are true."""
    if minimum <= 0:
        return
    if minimum > len(literals):
        cnf.add()
        return
    for subset in combinations(literals, len(literals)-minimum+1):
        cnf.add(*subset)


def support_cardinality_packet(lean_artifacts, *, approved=False):
    if not approved:
        raise ValueError("support-count proof has not been approved by Agent3")
    if not lean_artifacts or not all((ROOT / p).is_file() for p in lean_artifacts):
        raise ValueError("complete checked Lean artifacts and semantics are required")
    _, factors = encode()
    extra = CNF()
    extra.variables = sorting_packet()["variables"]
    indicators = [membership_indicator(extra, word, DUAL_MASKS)
                  for word in factors[0]]
    at_least(extra, indicators, 3)
    # On an allowed pure word, not being in DUAL_MASKS is exactly membership
    # in LOCAL_MASKS. No assertion about disallowed words is needed here.
    at_least(extra, [-var for var in indicators], 9)
    return {"name": "crt_support_cardinalities", "dimension": 6, "rank": 11,
            "tensor": "cyclic", "variables": extra.variables,
            "clauses": extra.clauses, "lean_verified": True,
            "lean_artifacts": list(lean_artifacts),
            "group_masks": {"dual": DUAL_MASKS, "local": LOCAL_MASKS},
            "minimum_group_counts": {"dual": 3, "local": 9}}


def calibrate():
    cnf = CNF()
    word = [cnf.new() for _ in range(6)]
    flag = membership_indicator(cnf, word, DUAL_MASKS)
    for mask in range(64):
        for value in (False, True):
            values = {var: bool((mask >> i) & 1) for i, var in enumerate(word)}
            values[flag] = value
            accepts = all(any(values[abs(lit)] == (lit > 0) for lit in clause)
                          for clause in cnf.clauses)
            assert accepts == (value == (mask in DUAL_MASKS))
    checks = 0
    for negate, minimum in ((False, 3), (True, 9)):
        bound = CNF()
        variables = [bound.new() for _ in range(11)]
        literals = [-var if negate else var for var in variables]
        at_least(bound, literals, minimum)
        for assignment in range(1 << 11):
            values = {var: bool((assignment >> i) & 1)
                      for i, var in enumerate(variables)}
            accepts = all(any(values[abs(lit)] == (lit > 0) for lit in clause)
                          for clause in bound.clauses)
            count = sum(values[abs(lit)] == (lit > 0) for lit in literals)
            assert accepts == (count >= minimum)
            checks += 1
    return {"membership_assignments_checked": 128,
            "count_assignments_checked": checks,
            "additional_variables": 11, "additional_clauses": 924,
            "result": "exact indicator and both cardinality bounds checked"}


if __name__ == "__main__":
    import json
    print(json.dumps(calibrate(), indent=2))
