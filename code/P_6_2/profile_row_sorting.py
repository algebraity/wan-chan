#!/usr/bin/env python3
"""Order thirteen independent profile rows; no tensor input sorting."""
import hashlib
from pathlib import Path
import sys
sys.dont_write_bytecode=True
from encode import CNF
ROOT=Path(__file__).resolve().parents[2]


def profile_row_sorting_packet(starting_variables, artifacts=(), *, approved=False):
    if starting_variables<3315:raise ValueError('profile baseline must already be present')
    if approved and (not artifacts or not all((ROOT/p).is_file() for p in artifacts)):
        raise ValueError('approval requires completed formal artifacts')
    extra=CNF();extra.variables=starting_variables
    rows=[[8*s+i+1 for i in range(8)] for s in range(13)]
    for s in range(12):
        x,y=rows[s],rows[s+1]
        extra.add(-x[7],y[7])
        prefix=-extra.xor(x[7],y[7])
        for j in range(6,-1,-1):
            extra.add(-prefix,-x[j],y[j])
            if j:prefix=extra.conjunction(prefix,-extra.xor(x[j],y[j]))
    assert extra.variables==starting_variables+156 and len(extra.clauses)==648
    return {'name':'thirteen_output_profile_row_sorting','field':2,
        'dimension':8,'column_count':13,'tensor':'output_weight_profile',
        'input_variables':starting_variables,'variables':extra.variables,
        'clauses':extra.clauses,'lean_verified':approved,'lean_artifacts':list(artifacts),
        'lean_artifact_sha256':{p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest() for p in artifacts}}
