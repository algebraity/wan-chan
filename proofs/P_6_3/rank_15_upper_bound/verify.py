#!/usr/bin/env python3
"""Read-only exact verifier for a 15-product full polynomial witness over F3."""
import argparse
import itertools
import json
from pathlib import Path


def verify(path):
    d = json.loads(path.read_text())
    assert d["field"] == 3 and d["format"] == [6, 6, 11]
    terms = d["terms"]
    assert d["rank_upper_bound"] == len(terms) == 15
    for a, b, c in terms:
        assert len(a) == len(b) == 6 and len(c) == 11
        assert all(type(x) is int and 0 <= x < 3 for v in (a, b, c) for x in v)
    for i, j, k in itertools.product(range(6), range(6), range(11)):
        got = sum(a[i] * b[j] * c[k] for a, b, c in terms) % 3
        assert got == int(i + j == k), (i, j, k, got)
    # Check the advertised interpolation data independently in both directions.
    e, inv = d["output_evaluation_rows"], d["output_inverse_rows"]
    assert len(e) == len(inv) == 11 and all(len(r) == 11 for r in e + inv)
    assert all(type(x) is int and 0 <= x < 3 for r in e + inv for x in r)
    for a, b in ((e, inv), (inv, e)):
        for i, j in itertools.product(range(11), repeat=2):
            assert sum(a[i][k] * b[k][j] for k in range(11)) % 3 == int(i == j)
    return terms


def exhaustive(terms):
    vectors = list(itertools.product(range(3), repeat=6))
    aval = [[sum(a[i] * x[i] for i in range(6)) % 3 for a, _, _ in terms] for x in vectors]
    bval = [[sum(b[i] * x[i] for i in range(6)) % 3 for _, b, _ in terms] for x in vectors]
    columns = [[c[k] for _, _, c in terms] for k in range(11)]
    for ix, x in enumerate(vectors):
        for iy, y in enumerate(vectors):
            products = [aval[ix][s] * bval[iy][s] % 3 for s in range(15)]
            for k, c in enumerate(columns):
                got = sum(c[s] * products[s] for s in range(15)) % 3
                want = sum(x[i] * y[k-i] for i in range(6) if 0 <= k-i < 6) % 3
                assert got == want, (x, y, k, got, want)
    return len(vectors) ** 2


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--witness", type=Path, default=Path(__file__).with_name("witness.json"))
    p.add_argument("--exhaustive", action="store_true")
    args = p.parse_args()
    terms = verify(args.witness)
    report = {"status": "VERIFIED", "field": 3, "format": [6,6,11],
              "terms": len(terms), "coefficient_identities": 396,
              "interpolation_matrix_identities": 242}
    if args.exhaustive:
        report["input_pairs"] = exhaustive(terms)
    print(json.dumps(report, sort_keys=True))

if __name__ == "__main__":
    main()
