#!/usr/bin/env python3
"""Exact ordinary full-polynomial tensor encoding over F3.

Each coefficient has three Boolean indicators, in the order0,1,2. Field
addition and multiplication use their actual tables modulo3. Zero and
repeated terms are permitted; the input factors are independent.
"""
import argparse
from itertools import product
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

    def trit(self):
        indicators = [self.new() for _ in range(3)]
        self.add(*indicators)
        for i in range(3):
            for j in range(i + 1, 3):
                self.add(-indicators[i], -indicators[j])
        return indicators

    def operation(self, left, right, operation):
        if operation not in ("add", "multiply"):
            raise ValueError("unknown F3 operation")
        output = self.trit()
        for i in range(3):
            for j in range(3):
                value = (i + j if operation == "add" else i * j) % 3
                self.add(-left[i], -right[j], output[value])
        return output

    def dimacs(self):
        return (f"p cnf {self.variables} {len(self.clauses)}\n" +
                "".join(" ".join(map(str, clause)) + " 0\n"
                        for clause in self.clauses))


def tensor(n=6):
    return [[[int(i + j == k) for k in range(2 * n - 1)]
             for j in range(n)] for i in range(n)]


def encode(n=6, rank=14, *, retain_gates=False):
    if n < 1 or rank < 1:
        raise ValueError("positive dimension and rank required")
    cnf = CNF()
    factors = [[[cnf.trit() for _ in range(width)] for _ in range(rank)]
               for width in (n, n, 2 * n - 1)]
    cnf.primary_variables = cnf.variables
    first, second, output = factors
    gates = []

    def gate(left, right, operation):
        result = cnf.operation(left, right, operation)
        if retain_gates:
            gates.append((left, right, result, operation))
        return result

    pairs = [[[gate(first[s][i], second[s][j], "multiply")
               for j in range(n)] for i in range(n)] for s in range(rank)]
    target = tensor(n)
    for i in range(n):
        for j in range(n):
            for k in range(2 * n - 1):
                terms = [gate(pairs[s][i][j], output[s][k], "multiply")
                         for s in range(rank)]
                total = terms[0]
                for term in terms[1:]:
                    total = gate(total, term, "add")
                cnf.add(total[target[i][j][k]])
    if retain_gates:
        return cnf, factors, gates
    return cnf, factors


def check_decomposition(terms, n=6, *, exhaustive_products=True):
    if not terms or any(len(term) != 3 for term in terms):
        raise ValueError("nonempty ordinary triple list required")
    for term in terms:
        for word, width in zip(term, (n, n, 2 * n - 1)):
            if len(word) != width or any(type(v) is not int or v not in (0, 1, 2)
                                         for v in word):
                raise ValueError("invalid ternary coefficient vector")
    for i in range(n):
        for j in range(n):
            for k in range(2 * n - 1):
                actual = sum(a[i] * b[j] * c[k] for a, b, c in terms) % 3
                if actual != int(i + j == k):
                    raise ValueError(f"incorrect tensor coefficient at {(i,j,k)}")
    inputs_checked = 0
    if exhaustive_products:
        inputs = list(product(range(3), repeat=n))
        first_evals = [[sum(x * y for x, y in zip(a, p)) % 3
                        for a, _, _ in terms] for p in inputs]
        second_evals = [[sum(x * y for x, y in zip(b, p)) % 3
                         for _, b, _ in terms] for p in inputs]
        for ai, a in enumerate(inputs):
            for bi, b in enumerate(inputs):
                expected = [0] * (2 * n - 1)
                for i in range(n):
                    for j in range(n):
                        expected[i + j] += a[i] * b[j]
                values = [(x * y) % 3 for x, y in
                          zip(first_evals[ai], second_evals[bi])]
                for k in range(2 * n - 1):
                    actual = sum(q * term[2][k] for q, term in zip(values, terms)) % 3
                    if actual != expected[k] % 3:
                        raise ValueError("incorrect full polynomial product")
                inputs_checked += 1
    return {"tensor_coefficients": n * n * (2 * n - 1),
            "ordered_input_pairs": inputs_checked,
            "ordinary_terms": len(terms), "field": 3,
            "tensor": "full_polynomial"}


def check_model(cnf, factors, model):
    values = {}
    for literal in model:
        if type(literal) is not int or not 0 < abs(literal) <= cnf.variables:
            raise ValueError("invalid model literal")
        variable, value = abs(literal), literal > 0
        if variable in values:
            raise ValueError("duplicate model variable")
        values[variable] = value
    if len(values) != cnf.variables:
        raise ValueError("model omits a variable")
    for clause in cnf.clauses:
        if not any(values[abs(literal)] == (literal > 0) for literal in clause):
            raise ValueError("model falsifies an original clause")
    families = []
    for family in factors:
        rows = []
        for word in family:
            digits = []
            for trit in word:
                chosen = [i for i, variable in enumerate(trit) if values[variable]]
                if len(chosen) != 1:
                    raise ValueError("model has a non-one-hot coefficient")
                digits.append(chosen[0])
            rows.append(digits)
        families.append(rows)
    terms = list(zip(*families))
    verification = check_decomposition(terms, len(families[0][0]))
    verification["cnf_clauses"] = len(cnf.clauses)
    return {"algebra": f"P_{len(families[0][0])}_3", "field": 3,
            "tensor": "full_polynomial", "terms": terms,
            "verification": verification}


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--dimension", type=int, default=6)
    parser.add_argument("--rank", type=int, default=14)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    if ".work" not in args.output.resolve().parts:
        parser.error("generated CNF belongs in an ignored .work directory")
    cnf, _ = encode(args.dimension, args.rank)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(cnf.dimacs())
    print(json.dumps({"variables": cnf.variables, "clauses": len(cnf.clauses),
                      "primary_variables": cnf.primary_variables}))
