#!/usr/bin/env python3
"""Necessary thirteen-column output code, with no tensor-formula assertion."""
from itertools import combinations
import sys
sys.dont_write_bytecode = True
from encode import CNF
from output_quotient_tail_support import append_profile,bounds


def encode_profile():
    cnf = CNF()
    rows = [[cnf.new() for _ in range(8)] for _ in range(13)]
    cnf.primary_variables=104
    append_profile(cnf,rows,bounds())
    assert cnf.variables==3315 and len(cnf.clauses)==144040
    return cnf,rows


def check_profile(cnf,rows,model):
    values={}
    for literal in model:
        if type(literal) is not int or not 0<abs(literal)<=cnf.variables or abs(literal) in values:
            raise ValueError('invalid or duplicate profile model literal')
        values[abs(literal)]=literal>0
    if len(values)!=cnf.variables:raise ValueError('incomplete profile model')
    if any(not any(values[abs(v)]==(v>0) for v in clause) for clause in cnf.clauses):
        raise ValueError('profile model falsifies an original clause')
    words=[sum(int(values[v])<<i for i,v in enumerate(row)) for row in rows]
    lower=bounds()
    weights={mask:sum((word&mask).bit_count()%2 for word in words) for mask in range(1,256)}
    if any(weights[mask]<lower[mask] for mask in lower):
        raise ValueError('decoded words violate a required output weight')
    return {'status':'PROFILE_SAT_VERIFIED','columns':words,'dimension':8,
        'column_count':13,'weights':weights,'clauses_checked':len(cnf.clauses),
        'scope':'Necessary output weight profile only; no rank16 tensor decomposition is asserted'}
