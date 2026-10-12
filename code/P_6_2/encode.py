#!/usr/bin/env python3
"""Unrestricted ordinary full polynomial multiplication over F2.

Independent input factors have n bits; outputs have 2n-1 bits. Zero and
repeated summands are permitted. Generated original CNFs belong in .work.
"""
import argparse
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True


class CNF:
    def __init__(self):
        self.variables = 0
        self.primary_variables = 0
        self.clauses = []

    def new(self):
        self.variables += 1
        return self.variables

    def add(self, *literals):
        self.clauses.append(list(literals))

    def conjunction(self, x, y):
        z = self.new()
        self.add(-z, x)
        self.add(-z, y)
        self.add(z, -x, -y)
        return z

    def xor(self, x, y):
        z = self.new()
        self.add(x, y, -z)
        self.add(x, -y, z)
        self.add(-x, y, z)
        self.add(-x, -y, -z)
        return z

    def parity(self, inputs, target, *, gates=None):
        if not inputs:
            if target:
                self.add()
            return
        if len(inputs) == 1:
            self.add(inputs[0] if target else -inputs[0])
            return
        previous = inputs[0]
        for value in inputs[1:-1]:
            output = self.xor(previous, value)
            if gates is not None:
                gates.append((previous, value, output, 'xor'))
            previous = output
        last = inputs[-1]
        if target:
            self.add(previous, last)
            self.add(-previous, -last)
        else:
            self.add(previous, -last)
            self.add(-previous, last)

    def dimacs(self):
        return (f'p cnf {self.variables} {len(self.clauses)}\n' +
                ''.join(' '.join(map(str, clause)) + ' 0\n'
                        for clause in self.clauses))


def tensor(n=6):
    return [[[int(i + j == k) for k in range(2*n-1)]
             for j in range(n)] for i in range(n)]


def encode(n=6, rank=16, *, retain_gates=False):
    if type(n) is not int or type(rank) is not int or n < 1 or rank < 1:
        raise ValueError('positive integer dimension and rank required')
    cnf = CNF()
    factors = [[[cnf.new() for _ in range(width)] for _ in range(rank)]
               for width in (n, n, 2*n-1)]
    cnf.primary_variables = cnf.variables
    first, second, output = factors
    gates = []

    def conjunction(a, b):
        c = cnf.conjunction(a, b)
        if retain_gates:
            gates.append((a, b, c, 'and'))
        return c

    pairs = [[[conjunction(first[s][i], second[s][j])
               for j in range(n)] for i in range(n)] for s in range(rank)]
    for i in range(n):
        for j in range(n):
            for k in range(2*n-1):
                terms = [conjunction(pairs[s][i][j], output[s][k])
                         for s in range(rank)]
                cnf.parity(terms, int(i+j == k),
                           gates=gates if retain_gates else None)
    return (cnf, factors, gates) if retain_gates else (cnf, factors)


def check_decomposition(terms, n=6, *, exhaustive_products=True):
    for term in terms:
        if len(term) != 3 or any(type(value) is not int or
                not 0 <= value < 1 << width
                for value, width in zip(term, (n, n, 2*n-1))):
            raise ValueError('invalid binary full-product factor triple')
    for i in range(n):
        for j in range(n):
            for k in range(2*n-1):
                value = sum(((a >> i) & 1) * ((b >> j) & 1) *
                            ((c >> k) & 1) for a, b, c in terms) % 2
                if value != int(i+j == k):
                    raise ValueError(f'wrong full tensor coefficient {(i,j,k)}')
    pairs_checked = 0
    if exhaustive_products:
        for a in range(1 << n):
            for b in range(1 << n):
                expected = 0
                for i in range(n):
                    for j in range(n):
                        if ((a >> i) & 1) and ((b >> j) & 1):
                            expected ^= 1 << (i+j)
                actual = 0
                for u, v, w in terms:
                    if (u & a).bit_count() % 2 and (v & b).bit_count() % 2:
                        actual ^= w
                if actual != expected:
                    raise ValueError(f'wrong full product at {(a,b)}')
                pairs_checked += 1
    return {'field': 2, 'tensor': 'full_polynomial', 'terms': len(terms),
            'coefficient_checks': n*n*(2*n-1),
            'ordered_input_pair_checks': pairs_checked}


def check_model(cnf, factors, model):
    values = {}
    for literal in model:
        if type(literal) is not int or not 0 < abs(literal) <= cnf.variables:
            raise ValueError('invalid model literal')
        variable = abs(literal)
        if variable in values:
            raise ValueError('duplicate model variable')
        values[variable] = literal > 0
    if len(values) != cnf.variables:
        raise ValueError('incomplete model')
    if any(not any(values[abs(lit)] == (lit > 0) for lit in clause)
           for clause in cnf.clauses):
        raise ValueError('model falsifies an original clause')
    rank, n = len(factors[0]), len(factors[0][0])
    terms = [[sum(int(values[var]) << i for i, var in enumerate(factors[f][s]))
              for f in range(3)] for s in range(rank)]
    verification = check_decomposition(terms, n)
    verification['cnf_clauses'] = len(cnf.clauses)
    return {'algebra': f'P_{n}_2', 'field': 2, 'tensor': 'full_polynomial',
            'summands': terms, 'verification': verification}


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--dimension', type=int, default=6)
    p.add_argument('--rank', type=int, default=16)
    p.add_argument('--output', type=Path, required=True)
    args = p.parse_args()
    if '.work' not in args.output.resolve().parts:
        p.error('generated original CNFs belong under .work')
    cnf, _ = encode(args.dimension, args.rank)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    contents = cnf.dimacs()
    args.output.write_text(contents)
    print(json.dumps({'variables': cnf.variables, 'clauses': len(cnf.clauses),
        'primary_variables': cnf.primary_variables,
        'cnf_sha256': hashlib.sha256(contents.encode()).hexdigest()}))
