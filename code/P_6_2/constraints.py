#!/usr/bin/env python3
"""Binary full-product packet support; approval requires separate full review."""
import hashlib
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[2]
from encode import CNF, encode


def inputs(starting_variables):
    base,factors=encode(6,16)
    if starting_variables<base.variables:
        raise ValueError('packet must not overwrite baseline auxiliaries')
    extra=CNF();extra.variables=starting_variables
    return extra,factors


def packet(name,extra,starting_variables,artifacts,approved):
    if approved and (not artifacts or not all((ROOT/p).is_file() for p in artifacts)):
        raise ValueError('approval requires complete reviewed formal artifacts')
    return {'name':name,'dimension':6,'output_dimension':11,'rank':16,
        'field':2,'tensor':'full_polynomial','input_variables':starting_variables,
        'variables':extra.variables,'clauses':extra.clauses,
        'lean_verified':approved,'lean_artifacts':list(artifacts),
        'lean_artifact_sha256':{p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest()
                                for p in artifacts}}
