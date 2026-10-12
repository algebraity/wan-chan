#!/usr/bin/env python3
"""Unrestricted ordinary formulas for multiplication in F2[x]/(x^7).

Reuse the generic binary AND/XOR emitter with the explicit truncated tensor.
Both input families and the seven-coordinate output family are independent.
Zero and repeated terms are allowed. Generated instances belong in .work.
"""
import argparse
import hashlib
import importlib.util
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[2]
_spec = importlib.util.spec_from_file_location(
    'wan_chan_t72_binary_circuit', ROOT / 'code/C_6_2/encode.py')
_base = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_base)
CNF = _base.CNF


def truncated_tensor(n=7):
    if n != 7:
        raise ValueError('This adapter targets T_7(2).')
    return [[[int(i + j == k) for k in range(n)]
             for j in range(n)] for i in range(n)]


def encode(n=7, rank=17):
    if type(rank) is not int or rank < 1:
        raise ValueError('The circuit emitter requires a positive term count.')
    cnf, factors = _base.encode(n, rank, truncated_tensor(n))
    cnf.primary_variables = 3 * n * rank
    return cnf, factors


def check_decomposition(terms, n=7):
    return _base.check_decomposition(terms, n, truncated_tensor(n))


def check_model(cnf, factors, model):
    if len(factors) != 3 or any(len(row) != 7 for family in factors for row in family):
        raise ValueError('The model does not have the T_7(2) factor dimensions.')
    values = {}
    for literal in model:
        if type(literal) is not int or not literal or abs(literal) > cnf.variables:
            raise ValueError('Model contains an invalid literal.')
        variable = abs(literal)
        if variable in values:
            raise ValueError('Model lists a variable more than once.')
        values[variable] = literal > 0
    if len(values) != cnf.variables:
        raise ValueError('Model does not assign every original variable.')
    return _base.check_model(cnf, factors, model, truncated_tensor())


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('output', type=Path)
    parser.add_argument('--rank', type=int, default=17)
    args = parser.parse_args()
    output = args.output.resolve()
    if not output.is_relative_to(ROOT / '.work'):
        parser.error('Generated DIMACS belongs under .work.')
    if output.exists():
        parser.error('Choose a new output path to preserve prior inputs.')
    output.parent.mkdir(parents=True, exist_ok=True)
    cnf, _ = encode(rank=args.rank)
    contents = cnf.dimacs()
    output.write_text(contents)
    print(json.dumps({'algebra': 'T_7(2)', 'tensor_dimensions': [7, 7, 7],
                      'rank': args.rank, 'variables': cnf.variables,
                      'primary_variables': cnf.primary_variables,
                      'clauses': len(cnf.clauses),
                      'sha256': hashlib.sha256(contents.encode()).hexdigest()}))


if __name__ == '__main__':
    main()
