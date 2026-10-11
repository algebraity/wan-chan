#!/usr/bin/env python3
"""Reviewable one-hot P6/r14 generators; all packets default unapproved."""
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[2]
from encode import CNF, encode


def inputs(starting_variables):
    base, factors = encode(6, 14)
    if starting_variables < base.variables:
        raise ValueError("packet cannot overwrite existing base auxiliaries")
    extra = CNF()
    extra.variables = starting_variables
    return extra, factors


def packet(name, extra, starting_variables, artifacts, approved):
    if approved and (not artifacts or not all((ROOT / p).is_file() for p in artifacts)):
        raise ValueError("approval requires complete reviewed formal artifacts")
    return {"name": name, "dimension": 6, "output_dimension": 11, "rank": 14,
            "field": 3, "tensor": "full_polynomial",
            "input_variables": starting_variables, "variables": extra.variables,
            "clauses": extra.clauses, "lean_verified": approved,
            "lean_artifacts": list(artifacts),
            "lean_artifact_sha256": {
                p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest()
                for p in artifacts}}


def projective_normalization_packet(starting_variables, artifacts=(), *, approved=False):
    """Each nonzero input word has highest nonzero trit1; zero remains allowed.

    Under exact one-hot domains, NOT higher-zero is equivalent to higher
    trit1 OR trit2. Outputs absorb independent input scalings. No term order
    or distinguished position is imposed by this packet.
    """
    extra, (first, second, _) = inputs(starting_variables)
    for family in (first, second):
        for word in family:
            for i in range(6):
                extra.add(-word[i][2], *(-word[j][0] for j in range(i + 1, 6)))
    return packet("independent_projective_input_normalization", extra,
                  starting_variables, artifacts, approved)
