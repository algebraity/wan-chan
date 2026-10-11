#!/usr/bin/env python3
"""Exact, unrestricted ordinary rank <= r encoding over F_2.

All generated DIMACS, builds, and temporary files belong in .work.
The primary variables are a[t,i], b[t,j], c[t,k], in that order.
Zero summands are allowed; no symmetric-rank assumption is imposed.
"""
import argparse
import hashlib
import json
from pathlib import Path


class CNF:
    def __init__(self):
        self.variables = 0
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

    def parity(self, inputs, target):
        if not inputs:
            if target:
                self.add()
            return
        if len(inputs) == 1:
            self.add(inputs[0] if target else -inputs[0])
            return
        previous = inputs[0]
        for value in inputs[1:-1]:
            previous = self.xor(previous, value)
        last = inputs[-1]
        if target:
            self.add(previous, last)
            self.add(-previous, -last)
        else:
            self.add(previous, -last)
            self.add(-previous, last)

    def dimacs(self):
        return (f"p cnf {self.variables} {len(self.clauses)}\n" +
                "".join(" ".join(map(str, c)) + " 0\n" for c in self.clauses))


def encode(n=6, rank=11, tensor=None):
    cnf = CNF()
    factors = [[[cnf.new() for _ in range(n)] for _ in range(rank)]
               for _ in range(3)]
    a, b, c = factors
    ab = [[[cnf.conjunction(a[t][i], b[t][j]) for j in range(n)]
           for i in range(n)] for t in range(rank)]
    for i in range(n):
        for j in range(n):
            for k in range(n):
                terms = [cnf.conjunction(ab[t][i][j], c[t][k])
                         for t in range(rank)]
                target = int((i + j) % n == k) if tensor is None else tensor[i][j][k]
                cnf.parity(terms, target)
    return cnf, factors


def check_decomposition(terms, n=6, tensor=None):
    """Check all coefficients and all 2^(2n) input pairs, independently."""
    if any(len(term) != 3 or any(v < 0 or v >= 1 << n for v in term)
           for term in terms):
        raise ValueError("bad summand")
    for i in range(n):
        for j in range(n):
            for k in range(n):
                actual = sum(((a >> i) & 1) * ((b >> j) & 1) *
                             ((c >> k) & 1) for a, b, c in terms) % 2
                target = int((i + j) % n == k) if tensor is None else tensor[i][j][k]
                if actual != target:
                    raise ValueError(f"coefficient mismatch at {(i, j, k)}")
    for x in range(1 << n):
        for y in range(1 << n):
            expected = 0
            for i in range(n):
                for j in range(n):
                    if ((x >> i) & 1) and ((y >> j) & 1):
                        if tensor is None:
                            expected ^= 1 << ((i + j) % n)
                        else:
                            for k in range(n):
                                if tensor[i][j][k]:
                                    expected ^= 1 << k
            actual = 0
            for a, b, c in terms:
                if (a & x).bit_count() % 2 and (b & y).bit_count() % 2:
                    actual ^= c
            if actual != expected:
                raise ValueError(f"input mismatch at {(x, y)}")
    return {"coefficient_checks": n ** 3, "input_pair_checks": 1 << (2*n)}


def check_model(cnf, factors, model, tensor=None):
    values = {abs(lit): lit > 0 for lit in model}
    if len(values) != cnf.variables:
        raise ValueError("incomplete model")
    if any(not any(values[abs(lit)] == (lit > 0) for lit in clause)
           for clause in cnf.clauses):
        raise ValueError("CNF model rejected")
    rank, n = len(factors[0]), len(factors[0][0])
    terms = [[sum(int(values[factors[f][t][i]]) << i for i in range(n))
              for f in range(3)] for t in range(rank)]
    checked = check_decomposition(terms, n, tensor)
    return {"summands": terms, "verification": checked}


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("output", type=Path)
    parser.add_argument("--dimension", type=int, default=6)
    parser.add_argument("--rank", type=int, default=11)
    args = parser.parse_args()
    cnf, _ = encode(args.dimension, args.rank)
    contents = cnf.dimacs()
    args.output.write_text(contents)
    print(json.dumps({"variables": cnf.variables, "clauses": len(cnf.clauses),
                      "sha256": hashlib.sha256(contents.encode()).hexdigest()}))
